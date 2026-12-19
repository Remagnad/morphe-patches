package n5;

import j5.i;
import j5.k;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b f18062c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h0 f18063d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f18064e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f18065f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f18066g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f18067h;

    public b(b bVar, h0 h0Var, int i6, int i10, int i11) {
        this.f18062c = bVar;
        this.f18063d = h0Var;
        this.f14837a = i6;
        this.f18066g = i10;
        this.f18067h = i11;
        this.f14838b = -1;
    }

    @Override // j5.k
    public final String a() {
        return this.f18065f;
    }

    public final b f(int i6, int i10) {
        b bVar = this.f18064e;
        if (bVar == null) {
            h0 h0Var = this.f18063d;
            bVar = new b(this, h0Var != null ? new h0(h0Var.f24860a) : null, 1, i6, i10);
            this.f18064e = bVar;
        } else {
            bVar.f14837a = 1;
            bVar.f14838b = -1;
            bVar.f18066g = i6;
            bVar.f18067h = i10;
            bVar.f18065f = null;
            h0 h0Var2 = bVar.f18063d;
            if (h0Var2 != null) {
                h0Var2.A();
            }
        }
        return bVar;
    }

    public final b g(int i6, int i10) {
        b bVar = this.f18064e;
        if (bVar == null) {
            h0 h0Var = this.f18063d;
            b bVar2 = new b(this, h0Var != null ? new h0(h0Var.f24860a) : null, 2, i6, i10);
            this.f18064e = bVar2;
            return bVar2;
        }
        bVar.f14837a = 2;
        bVar.f14838b = -1;
        bVar.f18066g = i6;
        bVar.f18067h = i10;
        bVar.f18065f = null;
        h0 h0Var2 = bVar.f18063d;
        if (h0Var2 != null) {
            h0Var2.A();
        }
        return bVar;
    }

    public final void h(String str) throws j5.g {
        this.f18065f = str;
        h0 h0Var = this.f18063d;
        if (h0Var == null || !h0Var.v(str)) {
            return;
        }
        Object obj = h0Var.f24860a;
        throw new j5.g(obj instanceof i ? (i) obj : null, android.support.v4.media.e.r("Duplicate field '", str, "'"));
    }
}
