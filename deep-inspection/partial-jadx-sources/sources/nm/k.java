package nm;

import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k extends cn.n {
    public static final void w0(List list, Comparator comparator) {
        gi.k.m(list, "<this>");
        gi.k.m(comparator, "comparator");
        if (list.size() > 1) {
            Collections.sort(list, comparator);
        }
    }
}
