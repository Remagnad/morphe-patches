package rn;

import java.util.List;
import nn.a0;
import nn.q;
import nn.x;
import nn.y;

/* JADX INFO: loaded from: classes2.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f21829a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final qn.e f21830b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d f21831c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final qn.b f21832d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f21833e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final y f21834f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final x f21835g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final qh.a f21836h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f21837i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f21838j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f21839k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f21840l;

    public g(List list, qn.e eVar, d dVar, qn.b bVar, int i6, y yVar, x xVar, qh.a aVar, int i10, int i11, int i12) {
        this.f21829a = list;
        this.f21832d = bVar;
        this.f21830b = eVar;
        this.f21831c = dVar;
        this.f21833e = i6;
        this.f21834f = yVar;
        this.f21835g = xVar;
        this.f21836h = aVar;
        this.f21837i = i10;
        this.f21838j = i11;
        this.f21839k = i12;
    }

    public final a0 a(y yVar, qn.e eVar, d dVar, qn.b bVar) {
        List list = this.f21829a;
        int size = list.size();
        int i6 = this.f21833e;
        if (i6 >= size) {
            throw new AssertionError();
        }
        this.f21840l++;
        d dVar2 = this.f21831c;
        if (dVar2 != null) {
            if (!this.f21832d.j(yVar.f18512a)) {
                throw new IllegalStateException("network interceptor " + list.get(i6 - 1) + " must retain the same host and port");
            }
        }
        if (dVar2 != null && this.f21840l > 1) {
            throw new IllegalStateException("network interceptor " + list.get(i6 - 1) + " must call proceed() exactly once");
        }
        List list2 = this.f21829a;
        g gVar = new g(list2, eVar, dVar, bVar, i6 + 1, yVar, this.f21835g, this.f21836h, this.f21837i, this.f21838j, this.f21839k);
        q qVar = (q) list2.get(i6);
        a0 a0VarA = qVar.a(gVar);
        if (dVar != null && i6 + 1 < list.size() && gVar.f21840l != 1) {
            throw new IllegalStateException("network interceptor " + qVar + " must call proceed() exactly once");
        }
        if (a0VarA == null) {
            throw new NullPointerException("interceptor " + qVar + " returned null");
        }
        if (a0VarA.f18340m != null) {
            return a0VarA;
        }
        throw new IllegalStateException("interceptor " + qVar + " returned a response with no body");
    }
}
