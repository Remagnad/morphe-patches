package tn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends on.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f23397h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f23398i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f23399j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ u f23400k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j(u uVar, String str, Object[] objArr, int i6, Object obj, int i10) {
        super(str, objArr);
        this.f23397h = i10;
        this.f23400k = uVar;
        this.f23398i = i6;
        this.f23399j = obj;
    }

    @Override // on.a
    public final void a() {
        switch (this.f23397h) {
            case 0:
                u uVar = this.f23400k;
                try {
                    uVar.w.c0(this.f23398i, (b) this.f23399j);
                    return;
                } catch (IOException unused) {
                    uVar.U();
                    return;
                }
            case 1:
                this.f23400k.f23439p.getClass();
                synchronized (this.f23400k) {
                    this.f23400k.f23447y.remove(Integer.valueOf(this.f23398i));
                    break;
                }
                return;
            default:
                this.f23400k.f23439p.getClass();
                try {
                    this.f23400k.w.c0(this.f23398i, b.CANCEL);
                    synchronized (this.f23400k) {
                        try {
                            this.f23400k.f23447y.remove(Integer.valueOf(this.f23398i));
                        } catch (Throwable th2) {
                            throw th2;
                        }
                        break;
                    }
                    return;
                } catch (IOException unused2) {
                    return;
                }
        }
    }
}
