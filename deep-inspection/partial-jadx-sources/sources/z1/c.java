package z1;

import gi.k;
import java.text.Collator;
import java.util.Locale;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public final class c implements a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f26208e;

    public c(int i6) {
        this.f26208e = i6;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        String label;
        String label2;
        h hVar = (h) obj;
        h hVar2 = (h) obj2;
        k.m(hVar, "o1");
        k.m(hVar2, "o2");
        p2.c cVar = hVar instanceof p2.c ? (p2.c) hVar : null;
        String str = "";
        if (cVar == null || (label = cVar.getLabel()) == null) {
            label = "";
        }
        p2.c cVar2 = hVar2 instanceof p2.c ? (p2.c) hVar2 : null;
        if (cVar2 != null && (label2 = cVar2.getLabel()) != null) {
            str = label2;
        }
        Collator collator = Collator.getInstance(Locale.getDefault());
        collator.setStrength(this.f26208e);
        return collator.compare(label, str);
    }
}
