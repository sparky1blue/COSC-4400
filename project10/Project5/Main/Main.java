package Main;

import java.io.PrintWriter;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.Iterator;
import java.util.LinkedList;

import Parse.*;
import Translate.*;
import Tree.Stm;
import Canon.*;
import Riscv.Codegen;
import Assem.Instr;

public class Main
{
    public static void main(String args[])
    {
        InputStreamReader isr = new InputStreamReader(System.in);
        java.io.Reader reader = new BufferedReader(isr);

        Absyn.Program parse = null;
        try
        {
            parse = new Parse.MiniJavaParser(reader).Goal();
        }
        catch (ParseException p)
        {
            System.err.println(p.toString());
            System.exit(-1);
        }
        Semant.TypeChecker checker = new Semant.TypeChecker();
        checker.checkBodies = true;
        checker.visit(parse);
        if (checker.errors > 0) System.exit(1);

        Translate translate = new Translate(new Riscv.RiscvFrame());
        translate.notes = checker.notes;
        parse.accept(translate);

        PrintWriter writer = new PrintWriter(System.out);

        for (Iterator frags = translate.results().iterator(); frags.hasNext(); )
        {
            Frag f = (Frag)frags.next();
            if (f instanceof DataFrag)
            {
                writer.println("DataFrag(");
                writer.println(f);
                writer.println(")");
            }
            else
            {
                ProcFrag p = (ProcFrag)f;
                writer.println("ProcFrag(");
                p.frame.printFrame(writer);
                if (p.body != null)
                {
                    LinkedList<Stm> linear = Canon.linearize(p.body);
                    BasicBlocks bb = new BasicBlocks(linear);
                    TraceSchedule ts = new TraceSchedule(bb);

                    Codegen cg = new Codegen();
                    LinkedList<Instr> instrs = cg.codegen(ts.stms, p.frame);
                    for (Instr i : instrs)
                        writer.println("  " + i);
                }
                writer.println(")");
            }
        }
        writer.flush();
    }
}