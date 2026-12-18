package Riscv;

import java.util.LinkedList;
import Assem.Instr;
import Assem.OPER;
import Temp.Temp;
import Temp.Label;
import Tree.*;


public class Codegen implements CodeVisitor {
    private LinkedList<Instr> ilist = new LinkedList<Instr>();

    public LinkedList<Instr> codegen(LinkedList<Stm> stms) {
        for (Stm s : stms) s.accept(this);
        LinkedList<Instr> result = ilist;
        ilist = new LinkedList<Instr>();
        return result;
    }

    private static String tabs(String s) {
        if (s.startsWith("\t")) return s;
        return "\t" + s.replaceFirst(" ", "\t").replace(", ", ",\t");
    }

    private void emit(Instr i) {
        if (!(i instanceof Assem.LABEL)) i.assem = tabs(i.assem);
        ilist.add(i);
    }

    private static LinkedList<Temp> L(Temp... ts) {
        LinkedList<Temp> l = new LinkedList<Temp>();
        for (Temp t : ts) l.add(t);
        return l;
    }
    private static boolean fits12(int v) { return v >= -2048 && v <= 2047; }

    private static boolean isConst12(Exp e) {
        return e instanceof CONST && fits12(((CONST) e).value);
    }

    private static boolean isPow2(Exp e) {
        if (!(e instanceof CONST)) return false;
        int v = ((CONST) e).value;
        return v > 0 && (v & (v - 1)) == 0;
    }

    private static int constValue(Exp e) { return ((CONST) e).value; }
    private static int log2(Exp e) { return Integer.numberOfTrailingZeros(constValue(e)); }


    public void visit(LABEL n) {
        emit(new Assem.LABEL(n.label.toString(), n.label));
    }

    public void visit(EXP n) {
        n.exp.accept(this);
    }

    public void visit(SEQ n) { throw new Error("SEQ should not appear after Canon"); }
    public void visit(JUMP n) {
        if (n.exp instanceof NAME)
            emit(new OPER("j `j0", L(), L(), n.targets));
        else
            emit(new OPER("jalr `s0", L(), L(n.exp.accept(this)), n.targets));
    }
    public void visit(CJUMP n) {
        Temp l = n.left.accept(this);
        Temp r = n.right.accept(this);
        String op;
        switch (n.relop) {
            case CJUMP.EQ:  op = "beq";  break;
            case CJUMP.NE:  op = "bne";  break;
            case CJUMP.LT:  op = "blt";  break;
            case CJUMP.GT:  op = "bgt";  break;
            case CJUMP.LE:  op = "ble";  break;
            case CJUMP.GE:  op = "bge";  break;
            case CJUMP.ULT: op = "bltu"; break;
            case CJUMP.ULE: op = "bleu"; break;
            case CJUMP.UGT: op = "bgtu"; break;
            case CJUMP.UGE: op = "bgeu"; break;
            default: throw new Error("bad CJUMP");
        }
        LinkedList<Label> targets = new LinkedList<Label>();
        targets.add(n.iftrue);
        targets.add(n.iffalse);
        emit(new OPER(op + " `s0, `s1, `j0", L(), L(l, r), targets));
    }
    public void visit(MOVE n) {
        if (n.dst instanceof MEM) {
            Exp addr = ((MEM) n.dst).exp;
            if (addr instanceof BINOP && ((BINOP) addr).binop == BINOP.PLUS
                    && isConst12(((BINOP) addr).right)) {
                BINOP b = (BINOP) addr;
                Temp base = b.left.accept(this);
                Temp val = n.src.accept(this);
                emit(new OPER("sw `s0, " + constValue(b.right) + "(`s1)", L(), L(val, base)));
            } else if (addr instanceof BINOP && ((BINOP) addr).binop == BINOP.PLUS
                    && isConst12(((BINOP) addr).left)) {
                BINOP b = (BINOP) addr;
                Temp base = b.right.accept(this);
                Temp val = n.src.accept(this);
                emit(new OPER("sw `s0, " + constValue(b.left) + "(`s1)", L(), L(val, base)));
            } else {
                Temp base = addr.accept(this);
                Temp val = n.src.accept(this);
                emit(new OPER("sw `s0, 0(`s1)", L(), L(val, base)));
            }
        } else if (n.dst instanceof TEMP) {
            Temp src = n.src.accept(this);
            emit(new Assem.MOVE("mv `d0, `s0", ((TEMP) n.dst).temp, src));
        } else {
            throw new Error("bad MOVE destination");
        }
    }


    public Temp visit(TEMP n) { return n.temp; }
    public Temp visit(ESEQ n) { throw new Error("ESEQ should not appear after Canon"); }
    public Temp visit(CONST n) {
        if (n.value == 0) return RiscvFrame.ZERO;
        Temp r = new Temp();
        emit(new OPER("li `d0, " + n.value, L(r), L()));
        return r;
    }
    public Temp visit(NAME n) {
        Temp r = new Temp();
        emit(new OPER("la `d0, " + n.label, L(r), L()));
        return r;
    }
    public Temp visit(BINOP n) {
        Temp r = new Temp();
        switch (n.binop) {
        case BINOP.PLUS:
            return commutative("add", "addi", r, n.left, n.right);
        case BINOP.MINUS:
            if (isConst12(n.right) && fits12(-constValue(n.right)))
                return regImm("addi", r, n.left, -constValue(n.right));
            return reg3("sub", r, n.left, n.right);
        case BINOP.MUL:
            if (isPow2(n.right)) return regImm("sll", r, n.left, log2(n.right));
            if (isPow2(n.left)) return regImm("sll", r, n.right, log2(n.left));
            return reg3("mul", r, n.left, n.right);
        case BINOP.DIV:
            if (isPow2(n.right)) return regImm("sra", r, n.left, log2(n.right));
            return reg3("div", r, n.left, n.right);
        case BINOP.AND:
        case BINOP.BITAND:
            return commutative("and", "andi", r, n.left, n.right);
        case BINOP.OR:
        case BINOP.BITOR:
            return commutative("or", "ori", r, n.left, n.right);
        case BINOP.BITXOR:
            return commutative("xor", "xori", r, n.left, n.right);
        case BINOP.LSHIFT:
            return shift("sll", r, n.left, n.right);
        case BINOP.RSHIFT:
            return shift("srl", r, n.left, n.right);
        case BINOP.ARSHIFT:
            return shift("sra", r, n.left, n.right);
        default:
            throw new Error("bad BINOP");
        }
    }
    public Temp visit(MEM n) {
        Temp r = new Temp();
        if (n.exp instanceof BINOP && ((BINOP) n.exp).binop == BINOP.PLUS) {
            BINOP b = (BINOP) n.exp;
            if (isConst12(b.right)) {
                Temp base = b.left.accept(this);
                emit(new OPER("lw `d0, " + constValue(b.right) + "(`s0)", L(r), L(base)));
                return r;
            }
            if (isConst12(b.left)) {
                Temp base = b.right.accept(this);
                emit(new OPER("lw `d0, " + constValue(b.left) + "(`s0)", L(r), L(base)));
                return r;
            }
        }
        Temp base = n.exp.accept(this);
        emit(new OPER("lw `d0, 0(`s0)", L(r), L(base)));
        return r;
    }
    public Temp visit(CALL n) {
        LinkedList<Temp> used = new LinkedList<Temp>();
        int i = 0;
        for (Exp arg : n.args) {
            Temp t = arg.accept(this);
            if (i < RiscvFrame.argRegs.length) {
                emit(new Assem.MOVE("mv `d0, `s0", RiscvFrame.argRegs[i], t));
                used.add(RiscvFrame.argRegs[i]);
            } else {
                int off = (i - RiscvFrame.argRegs.length) * 4;
                emit(new OPER("sw `s0, " + off + "(`s1)", L(), L(t, RiscvFrame.SP)));
            }
            i++;
        }
        LinkedList<Temp> defs = L(RiscvFrame.calldefs);
        if (n.func instanceof NAME) {
            emit(new OPER("call " + ((NAME) n.func).label, defs, used));
        } else {
            Temp f = n.func.accept(this);
            used.addFirst(f);
            emit(new OPER("jalr `s0", defs, used));
        }
        emit(new OPER("\t// Call sink", L(), L(RiscvFrame.calldefs)));
        return RiscvFrame.A0;
    }


    private Temp reg3(String op, Temp d, Exp a, Exp b) {
        Temp x = a.accept(this);
        Temp y = b.accept(this);
        emit(new OPER(op + " `d0, `s0, `s1", L(d), L(x, y)));
        return d;
    }

    private Temp regImm(String op, Temp d, Exp a, int imm) {
        Temp x = a.accept(this);
        emit(new OPER(op + " `d0, `s0, " + imm, L(d), L(x)));
        return d;
    }

    private Temp commutative(String op, String opImm, Temp d, Exp a, Exp b) {
        if (isConst12(b)) return regImm(opImm, d, a, constValue(b));
        if (isConst12(a)) return regImm(opImm, d, b, constValue(a));
        return reg3(op, d, a, b);
    }

    private Temp shift(String op, Temp d, Exp a, Exp b) {
        if (isConst12(b)) return regImm(op, d, a, constValue(b));
        return reg3(op, d, a, b);
    }



    private static Temp[] calleeSaves() {
        return new Temp[] { RiscvFrame.RA, RiscvFrame.S1, RiscvFrame.S2, RiscvFrame.S3,
            RiscvFrame.S4, RiscvFrame.S5, RiscvFrame.S6, RiscvFrame.S7, RiscvFrame.S8,
            RiscvFrame.S9, RiscvFrame.S10, RiscvFrame.S11 };
    }

    public LinkedList<Instr> codegen(LinkedList<Stm> stms, Frame.Frame frame) {
        Temp[] regs = calleeSaves();
        Temp[] saved = new Temp[regs.length];
        for (int k = 0; k < regs.length; k++) {
            saved[k] = new Temp();
            emit(new Assem.MOVE("mv `d0, `s0", saved[k], regs[k]));
        }
        for (int k = 0; k < frame.formals.size(); k++) {
            Frame.Access f = frame.formals.get(k);
            Frame.Access a = frame.actuals.get(k);
            if (f instanceof InReg && a instanceof InReg)
                emit(new Assem.MOVE("mv `d0, `s0", ((InReg) f).temp, ((InReg) a).temp));
        }
        for (Stm s : stms) s.accept(this);
        for (int k = regs.length - 1; k >= 0; k--)
            emit(new Assem.MOVE("mv `d0, `s0", regs[k], saved[k]));
        LinkedList<Instr> result = ilist;
        ilist = new LinkedList<Instr>();
        return result;
    }

}