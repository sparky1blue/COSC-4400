package Assem;

import java.util.LinkedList;
import Temp.Label;
import Temp.Temp;

public class OPER extends Instr {
    public LinkedList<Temp> dst;
    public LinkedList<Temp> src;
    public LinkedList<Label> jump;

    public OPER(String a, LinkedList<Temp> d, LinkedList<Temp> s, LinkedList<Label> j) {
        assem = a; dst = d; src = s; jump = j;
    }

    public OPER(String a, LinkedList<Temp> d, LinkedList<Temp> s) {
        assem = a; dst = d; src = s; jump = null;
    }

    public LinkedList<Temp> use() { return src; }
    public LinkedList<Temp> def() { return dst; }
    public LinkedList<Label> jumps() { return jump; }
}