package p5;

import j5.m;
import j5.n;
import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public final class e implements m, Serializable {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final m5.i f19706m = new m5.i();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public transient int f19710j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d f19707e = d.f19702j;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f19709i = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final n f19708h = f19706m;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public kotlin.jvm.internal.b f19711k = m.f14857b;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f19712l = " : ";

    public final void a(j5.e eVar, int i6) {
        d dVar = this.f19707e;
        dVar.getClass();
        int i10 = this.f19710j - 1;
        this.f19710j = i10;
        if (i6 > 0) {
            dVar.a(eVar, i10);
        } else {
            eVar.j0(' ');
        }
        eVar.j0('}');
    }
}
