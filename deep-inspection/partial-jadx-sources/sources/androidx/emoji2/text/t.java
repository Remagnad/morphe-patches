package androidx.emoji2.text;

import android.util.SparseArray;

/* JADX INFO: loaded from: classes.dex */
public final class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SparseArray f2009a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public o f2010b;

    public t(int i6) {
        this.f2009a = new SparseArray(i6);
    }

    public final void a(o oVar, int i6, int i10) {
        int iA = oVar.a(i6);
        SparseArray sparseArray = this.f2009a;
        t tVar = sparseArray == null ? null : (t) sparseArray.get(iA);
        if (tVar == null) {
            tVar = new t(1);
            sparseArray.put(oVar.a(i6), tVar);
        }
        if (i10 > i6) {
            tVar.a(oVar, i6 + 1, i10);
        } else {
            tVar.f2010b = oVar;
        }
    }
}
