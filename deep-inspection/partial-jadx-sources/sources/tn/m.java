package tn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends on.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f23407h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ xn.f f23408i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f23409j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ u f23410k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(u uVar, Object[] objArr, int i6, xn.f fVar, int i10, boolean z2) {
        super("OkHttp %s Push Data[%s]", objArr);
        this.f23410k = uVar;
        this.f23407h = i6;
        this.f23408i = fVar;
        this.f23409j = i10;
    }

    @Override // on.a
    public final void a() {
        try {
            qh.a aVar = this.f23410k.f23439p;
            xn.f fVar = this.f23408i;
            int i6 = this.f23409j;
            aVar.getClass();
            fVar.J(i6);
            this.f23410k.w.c0(this.f23407h, b.CANCEL);
            synchronized (this.f23410k) {
                this.f23410k.f23447y.remove(Integer.valueOf(this.f23407h));
            }
        } catch (IOException unused) {
        }
    }
}
