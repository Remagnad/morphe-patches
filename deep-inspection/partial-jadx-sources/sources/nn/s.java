package nn;

import java.net.ProxySelector;
import java.util.ArrayList;
import java.util.List;
import javax.net.SocketFactory;

/* JADX INFO: loaded from: classes2.dex */
public final class s {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ProxySelector f18458g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final qh.a f18459h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SocketFactory f18460i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final wn.c f18461j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f f18462k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final qh.a f18463l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final qh.a f18464m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final h f18465n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final qh.a f18466o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f18467p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final boolean f18468q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f18469r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f18470s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f18471t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final int f18472u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f18473v;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f18455d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f18456e = new ArrayList();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l f18452a = new l();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List f18453b = t.E;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f18454c = t.F;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final r6.c f18457f = new r6.c(14, qh.a.f20940l);

    public s() {
        ProxySelector proxySelector = ProxySelector.getDefault();
        this.f18458g = proxySelector;
        if (proxySelector == null) {
            this.f18458g = new vn.a();
        }
        this.f18459h = k.f18427d;
        this.f18460i = SocketFactory.getDefault();
        this.f18461j = wn.c.f25123a;
        this.f18462k = f.f18377c;
        qh.a aVar = b.f18346c;
        this.f18463l = aVar;
        this.f18464m = aVar;
        this.f18465n = new h();
        this.f18466o = m.f18432f;
        this.f18467p = true;
        this.f18468q = true;
        this.f18469r = true;
        this.f18470s = 0;
        this.f18471t = 10000;
        this.f18472u = 10000;
        this.f18473v = 10000;
    }
}
