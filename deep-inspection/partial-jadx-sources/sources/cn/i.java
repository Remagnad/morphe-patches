package cn;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import y0.b1;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4712a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f4713b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f4714c;

    public i(j jVar, Comparator comparator) {
        this.f4713b = jVar;
        this.f4714c = comparator;
    }

    @Override // cn.j
    public final Iterator iterator() {
        switch (this.f4712a) {
            case 0:
                return new h(this, 0);
            case 1:
                ArrayList arrayListI0 = m.I0((j) this.f4713b);
                nm.k.w0(arrayListI0, (Comparator) this.f4714c);
                return arrayListI0.iterator();
            default:
                return new h(this);
        }
    }

    public i(b1 b1Var, n8.b bVar) {
        this.f4713b = b1Var;
        this.f4714c = bVar;
    }

    public i(um.c cVar, gf.a aVar) {
        this.f4713b = aVar;
        this.f4714c = cVar;
    }
}
