package tn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends on.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f23418h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f23419i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f23420j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ u f23421k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(u uVar, boolean z2, int i6, int i10) {
        super("OkHttp %s ping %08x%08x", uVar.f23433j, Integer.valueOf(i6), Integer.valueOf(i10));
        this.f23421k = uVar;
        this.f23418h = z2;
        this.f23419i = i6;
        this.f23420j = i10;
    }

    @Override // on.a
    public final void a() {
        boolean z2;
        u uVar = this.f23421k;
        boolean z3 = this.f23418h;
        int i6 = this.f23419i;
        int i10 = this.f23420j;
        if (z3) {
            uVar.getClass();
        } else {
            synchronized (uVar) {
                z2 = uVar.f23440q;
                uVar.f23440q = true;
            }
            if (z2) {
                uVar.U();
                return;
            }
        }
        try {
            uVar.w.b0(i6, i10, z3);
        } catch (IOException unused) {
            uVar.U();
        }
    }
}
