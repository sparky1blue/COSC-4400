package Assem;

import java.util.LinkedList;
import Temp.Label;
import Temp.Temp;

public class LABEL extends Instr {
    public Label label;

    public LABEL(String a, Label l) {
        assem = a; label = l;
    }

    public LinkedList<Temp> use() { return new LinkedList<Temp>(); }
    public LinkedList<Temp> def() { return new LinkedList<Temp>(); }
    public LinkedList<Label> jumps() { return null; }
}