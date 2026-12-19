package xn;

import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes2.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f25801a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25802b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f25803c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f25804d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f25805e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public r f25806f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public r f25807g;

    public r() {
        this.f25801a = new byte[AppTransitionParams.TransitionParams.FLAG_CROP];
        this.f25805e = true;
        this.f25804d = false;
    }

    public final r a() {
        r rVar = this.f25806f;
        r rVar2 = rVar != this ? rVar : null;
        r rVar3 = this.f25807g;
        rVar3.f25806f = rVar;
        this.f25806f.f25807g = rVar3;
        this.f25806f = null;
        this.f25807g = null;
        return rVar2;
    }

    public final void b(r rVar) {
        rVar.f25807g = this;
        rVar.f25806f = this.f25806f;
        this.f25806f.f25807g = rVar;
        this.f25806f = rVar;
    }

    public final r c() {
        this.f25804d = true;
        return new r(this.f25801a, this.f25802b, this.f25803c);
    }

    public final void d(r rVar, int i6) {
        if (!rVar.f25805e) {
            throw new IllegalArgumentException();
        }
        int i10 = rVar.f25803c;
        int i11 = i10 + i6;
        byte[] bArr = rVar.f25801a;
        if (i11 > 8192) {
            if (rVar.f25804d) {
                throw new IllegalArgumentException();
            }
            int i12 = rVar.f25802b;
            if ((i10 + i6) - i12 > 8192) {
                throw new IllegalArgumentException();
            }
            System.arraycopy(bArr, i12, bArr, 0, i10 - i12);
            rVar.f25803c -= rVar.f25802b;
            rVar.f25802b = 0;
        }
        System.arraycopy(this.f25801a, this.f25802b, bArr, rVar.f25803c, i6);
        rVar.f25803c += i6;
        this.f25802b += i6;
    }

    public r(byte[] bArr, int i6, int i10) {
        this.f25801a = bArr;
        this.f25802b = i6;
        this.f25803c = i10;
        this.f25804d = true;
        this.f25805e = false;
    }
}
