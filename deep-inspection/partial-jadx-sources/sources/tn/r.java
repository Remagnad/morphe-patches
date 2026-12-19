package tn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends on.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f23422h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f23423i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f23424j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(u uVar, w wVar) {
        super("OkHttp %s", uVar.f23433j);
        this.f23424j = uVar;
        this.f23423i = wVar;
    }

    @Override // on.a
    public final void a() throws Throwable {
        Throwable th2;
        b bVar;
        b bVar2 = b.PROTOCOL_ERROR;
        int i6 = this.f23422h;
        Object obj = this.f23424j;
        Object obj2 = this.f23423i;
        switch (i6) {
            case 0:
                try {
                    ((u) ((r) obj).f23424j).f23431h.b((z) obj2);
                    return;
                } catch (IOException e3) {
                    un.h.f24158a.l(4, "Http2Connection.Listener failure for " + ((u) ((r) obj).f23424j).f23433j, e3);
                    try {
                        ((z) obj2).c(bVar2);
                        return;
                    } catch (IOException unused) {
                        return;
                    }
                }
            default:
                b bVar3 = b.INTERNAL_ERROR;
                try {
                    try {
                        try {
                            ((w) obj2).Y(this);
                            while (((w) obj2).U(false, this)) {
                            }
                            bVar = b.NO_ERROR;
                            try {
                                ((u) obj).N(bVar, b.CANCEL);
                            } catch (Throwable th3) {
                                th2 = th3;
                                try {
                                    ((u) obj).N(bVar, bVar3);
                                    break;
                                } catch (IOException unused2) {
                                }
                                on.c.d((w) obj2);
                                throw th2;
                            }
                        } catch (IOException unused3) {
                        }
                    } catch (Throwable th4) {
                        th2 = th4;
                        bVar = bVar3;
                    }
                } catch (IOException unused4) {
                    ((u) obj).N(bVar2, bVar2);
                }
                on.c.d((w) obj2);
                return;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(r rVar, Object[] objArr, z zVar) {
        super("OkHttp %s stream %d", objArr);
        this.f23424j = rVar;
        this.f23423i = zVar;
    }
}
