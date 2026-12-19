package nm;

import java.util.AbstractList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends AbstractList implements List, vm.c {
    @Override // java.util.AbstractList, java.util.List
    public final Object remove(int i6) {
        om.b bVar = (om.b) this;
        bVar.u();
        int i10 = bVar.f19516i;
        if (i6 < 0 || i6 >= i10) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.m("index: ", i6, ", size: ", i10));
        }
        return bVar.w(bVar.f19515h + i6);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return ((om.b) this).f19516i;
    }
}
