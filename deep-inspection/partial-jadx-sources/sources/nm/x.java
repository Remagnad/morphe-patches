package nm;

import java.util.LinkedHashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public abstract class x extends tm.a {
    public static final LinkedHashSet x0(Set set, Set set2) {
        int size;
        gi.k.m(set, "<this>");
        gi.k.m(set2, "elements");
        Integer numValueOf = Integer.valueOf(set2.size());
        if (numValueOf != null) {
            size = set.size() + numValueOf.intValue();
        } else {
            size = set.size() * 2;
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet(zn.a.Q(size));
        linkedHashSet.addAll(set);
        l.x0(set2, linkedHashSet);
        return linkedHashSet;
    }
}
