package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f3250a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public i f3251b;

    public final void a(int i6) {
        if (i6 < 64) {
            this.f3250a &= ~(1 << i6);
            return;
        }
        i iVar = this.f3251b;
        if (iVar != null) {
            iVar.a(i6 - 64);
        }
    }

    public final int b(int i6) {
        i iVar = this.f3251b;
        if (iVar == null) {
            if (i6 >= 64) {
                return Long.bitCount(this.f3250a);
            }
            return Long.bitCount(((1 << i6) - 1) & this.f3250a);
        }
        if (i6 < 64) {
            return Long.bitCount(((1 << i6) - 1) & this.f3250a);
        }
        return Long.bitCount(this.f3250a) + iVar.b(i6 - 64);
    }

    public final void c() {
        if (this.f3251b == null) {
            this.f3251b = new i();
        }
    }

    public final boolean d(int i6) {
        if (i6 < 64) {
            return ((1 << i6) & this.f3250a) != 0;
        }
        c();
        return this.f3251b.d(i6 - 64);
    }

    public final void e(int i6, boolean z2) {
        if (i6 >= 64) {
            c();
            this.f3251b.e(i6 - 64, z2);
            return;
        }
        long j10 = this.f3250a;
        boolean z3 = (Long.MIN_VALUE & j10) != 0;
        long j11 = (1 << i6) - 1;
        this.f3250a = ((j10 & (~j11)) << 1) | (j10 & j11);
        if (z2) {
            h(i6);
        } else {
            a(i6);
        }
        if (z3 || this.f3251b != null) {
            c();
            this.f3251b.e(0, z3);
        }
    }

    public final boolean f(int i6) {
        if (i6 >= 64) {
            c();
            return this.f3251b.f(i6 - 64);
        }
        long j10 = 1 << i6;
        long j11 = this.f3250a;
        boolean z2 = (j11 & j10) != 0;
        long j12 = j11 & (~j10);
        this.f3250a = j12;
        long j13 = j10 - 1;
        this.f3250a = (j12 & j13) | Long.rotateRight((~j13) & j12, 1);
        i iVar = this.f3251b;
        if (iVar != null) {
            if (iVar.d(0)) {
                h(63);
            }
            this.f3251b.f(0);
        }
        return z2;
    }

    public final void g() {
        this.f3250a = 0L;
        i iVar = this.f3251b;
        if (iVar != null) {
            iVar.g();
        }
    }

    public final void h(int i6) {
        if (i6 < 64) {
            this.f3250a |= 1 << i6;
        } else {
            c();
            this.f3251b.h(i6 - 64);
        }
    }

    public final String toString() {
        if (this.f3251b == null) {
            return Long.toBinaryString(this.f3250a);
        }
        return this.f3251b.toString() + "xx" + Long.toBinaryString(this.f3250a);
    }
}
