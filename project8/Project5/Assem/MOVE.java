package Assem;

import java.util.LinkedList;
import Temp.Label;
import Temp.Temp;

public class MOVE extends Instr {
    public Temp dst;
    public Temp src;

    public MOVE(String a, Temp d, Temp s) {
        assem = a; dst = d; src = s;
    }

    public LinkedList<Temp> use() {
        LinkedList<Temp> l = new LinkedList<Temp>();
        l.add(src);
        return l;
    }

    public LinkedList<Temp> def() {
        LinkedList<Temp> l = new LinkedList<Temp>();
        l.add(dst);
        return l;
    }

    public LinkedList<Label> jumps() { return null; }
}