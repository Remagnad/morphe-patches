package nn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends on.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e f18503h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ x f18504i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(x xVar, e eVar) {
        super("OkHttp %s", xVar.f());
        this.f18504i = xVar;
        this.f18503h = eVar;
    }

    @Override // on.a
    public final void a() {
        e eVar = this.f18503h;
        x xVar = this.f18504i;
        v vVar = xVar.f18507i;
        t tVar = xVar.f18505e;
        vVar.i();
        boolean z2 = false;
        try {
            try {
                try {
                    eVar.a(xVar, xVar.d());
                } catch (IOException e3) {
                    e = e3;
                    z2 = true;
                    IOException iOExceptionG = xVar.g(e);
                    if (z2) {
                        un.h.f24158a.l(4, "Callback failure for " + xVar.h(), iOExceptionG);
                    } else {
                        xVar.f18508j.getClass();
                        eVar.b(xVar, iOExceptionG);
                    }
                } catch (Throwable th2) {
                    th = th2;
                    z2 = true;
                    xVar.a();
                    if (!z2) {
                        eVar.b(xVar, new IOException("canceled due to " + th));
                    }
                    throw th;
                }
            } catch (Throwable th3) {
                tVar.f18474e.b(this);
                throw th3;
            }
        } catch (IOException e10) {
            e = e10;
        } catch (Throwable th4) {
            th = th4;
        }
        tVar.f18474e.b(this);
    }
}
