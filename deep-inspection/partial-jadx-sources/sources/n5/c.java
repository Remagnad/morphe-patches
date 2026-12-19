package n5;

import j5.k;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class c extends k {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f18068c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h0 f18069d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c f18070e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f18071f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f18072g;

    public c(int i6, c cVar, h0 h0Var) {
        this.f14837a = i6;
        this.f18068c = cVar;
        this.f18069d = h0Var;
        this.f14838b = -1;
    }

    @Override // j5.k
    public final String a() {
        return this.f18071f;
    }

    public final int f(String str) throws j5.c {
        if (this.f14837a != 2 || this.f18072g) {
            return 4;
        }
        this.f18072g = true;
        this.f18071f = str;
        h0 h0Var = this.f18069d;
        if (h0Var == null || !h0Var.v(str)) {
            return this.f14838b < 0 ? 0 : 1;
        }
        Object obj = h0Var.f24860a;
        String strR = android.support.v4.media.e.r("Duplicate field '", str, "'");
        if (obj instanceof j5.e) {
        }
        throw new j5.c(strR);
    }

    public final int g() {
        int i6 = this.f14837a;
        if (i6 == 2) {
            if (!this.f18072g) {
                return 5;
            }
            this.f18072g = false;
            this.f14838b++;
            return 2;
        }
        if (i6 == 1) {
            int i10 = this.f14838b;
            this.f14838b = i10 + 1;
            return i10 < 0 ? 0 : 1;
        }
        int i11 = this.f14838b + 1;
        this.f14838b = i11;
        return i11 == 0 ? 0 : 3;
    }
}
