package Assem;

import java.util.LinkedList;
import java.util.Map;
import Temp.Label;
import Temp.Temp;


public abstract class Instr {
    public String assem;

    public abstract LinkedList<Temp> use();

    public abstract LinkedList<Temp> def();

    public abstract LinkedList<Label> jumps();

    public String format() {
        return format(null);
    }

    public String format(Map<Temp, String> names) {
        LinkedList<Temp> src = use();
        LinkedList<Temp> dst = def();
        LinkedList<Label> jump = jumps();
        StringBuilder out = new StringBuilder();
        int n = assem.length();
        for (int i = 0; i < n; i++) {
            char c = assem.charAt(i);
            if (c != '`') { out.append(c); continue; }
            i++;
            switch (assem.charAt(i)) {
            case 's': {
                int k = assem.charAt(++i) - '0';
                out.append(name(src.get(k), names));
                break;
            }
            case 'd': {
                int k = assem.charAt(++i) - '0';
                out.append(name(dst.get(k), names));
                break;
            }
            case 'j': {
                int k = assem.charAt(++i) - '0';
                out.append(jump.get(k));
                break;
            }
            case '`':
                out.append('`');
                break;
            default:
                throw new Error("bad Assem format");
            }
        }
        return out.toString();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(getClass().getSimpleName() + "(\"" + assem + "\"");
        part(sb, " defs(", def());
        part(sb, " uses(", use());
        part(sb, " jumps(", jumps());
        return sb.append(")").toString();
    }

    private static void part(StringBuilder sb, String head, java.util.List<?> items) {
        if (items == null || items.isEmpty()) return;
        sb.append(head);
        for (Object o : items) sb.append(o).append(" ");
        sb.append(")");
    }


    private static String name(Temp t, Map<Temp, String> names) {
        if (names != null && names.get(t) != null) return names.get(t);
        return t.toString();
    }
}