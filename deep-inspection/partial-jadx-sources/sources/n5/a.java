package n5;

import j5.n;
import p5.i;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends k5.a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final int[] f18056p = m5.b.f17444h;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final m5.c f18057k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int[] f18058l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f18059m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public n f18060n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f18061o;

    public a(m5.c cVar, int i6) {
        super(i6);
        this.f18058l = f18056p;
        this.f18060n = p5.e.f19706m;
        this.f18057k = cVar;
        if (j5.d.ESCAPE_NON_ASCII.a(i6)) {
            this.f18059m = 127;
        }
        this.f18061o = !j5.d.QUOTE_FIELD_NAMES.a(i6);
    }

    public final void s0(String str) throws j5.c {
        j5.e.N(String.format("Can not %s, expecting field name (context: %s)", str, this.f16119j.e()));
        throw null;
    }

    public final void t0(int i6, String str) throws j5.c {
        if (i6 == 0) {
            if (this.f16119j.b()) {
                ((p5.e) this.f14813e).getClass();
                j0(' ');
                return;
            } else {
                if (this.f16119j.c()) {
                    p5.e eVar = (p5.e) this.f14813e;
                    eVar.f19707e.a(this, eVar.f19710j);
                    return;
                }
                return;
            }
        }
        if (i6 == 1) {
            ((p5.e) this.f14813e).f19711k.getClass();
            j0(',');
            j0(' ');
            return;
        }
        if (i6 == 2) {
            p5.e eVar2 = (p5.e) this.f14813e;
            if (eVar2.f19709i) {
                l0(eVar2.f19712l);
                return;
            } else {
                eVar2.f19711k.getClass();
                j0(':');
                return;
            }
        }
        if (i6 != 3) {
            if (i6 != 5) {
                i.a();
                throw null;
            }
            s0(str);
            throw null;
        }
        n nVar = ((p5.e) this.f14813e).f19708h;
        if (nVar != null) {
            k0(nVar);
        }
    }
}
