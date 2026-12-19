package tn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends on.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f23401h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ long f23402i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ u f23403j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(u uVar, Object[] objArr, int i6, long j10) {
        super("OkHttp Window Update %s stream %d", objArr);
        this.f23403j = uVar;
        this.f23401h = i6;
        this.f23402i = j10;
    }

    @Override // on.a
    public final void a() {
        u uVar = this.f23403j;
        try {
            uVar.w.d0(this.f23401h, this.f23402i);
        } catch (IOException unused) {
            uVar.U();
        }
    }
}
