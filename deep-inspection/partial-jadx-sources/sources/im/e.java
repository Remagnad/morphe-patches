package im;

import com.honeyspace.common.constants.ParserConstants;
import java.io.Closeable;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements Closeable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final gm.c f14594e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final i f14595h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f14596i = false;

    public e(d dVar) {
        this.f14595h = dVar;
        Logger logger = gm.c.f12562c;
        gm.b bVar = gm.a.f12561a;
        ((gm.h) bVar).getClass();
        ThreadLocal threadLocal = gm.h.f12574b;
        gm.c cVar = (gm.c) threadLocal.get();
        gm.c cVar2 = gm.c.f12563d;
        cVar = cVar == null ? cVar2 : cVar;
        cVar = cVar == null ? cVar2 : cVar;
        zh.a aVar = lm.a.f17315a;
        uh.a.i(cVar, "context");
        gm.g gVar = (gm.g) cVar.f12564a.f21244h;
        zh.a aVar2 = lm.a.f17315a;
        int i6 = 13;
        gm.c cVar3 = new gm.c(cVar, gVar == null ? new r6.c(i6, new gm.f(aVar2, dVar)) : new r6.c(i6, gVar.b(aVar2, aVar2.hashCode(), dVar, 0)));
        ((gm.h) bVar).getClass();
        gm.c cVar4 = (gm.c) threadLocal.get();
        cVar4 = cVar4 == null ? cVar2 : cVar4;
        threadLocal.set(cVar3);
        this.f14594e = cVar4 != null ? cVar4 : cVar2;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        Logger logger = gm.c.f12562c;
        gm.b bVar = gm.a.f12561a;
        ((gm.h) bVar).getClass();
        ThreadLocal threadLocal = gm.h.f12574b;
        gm.c cVar = (gm.c) threadLocal.get();
        gm.c cVar2 = gm.c.f12563d;
        if (cVar == null) {
            cVar = cVar2;
        }
        if (cVar == null) {
            cVar = cVar2;
        }
        cVar.getClass();
        gm.c cVar3 = this.f14594e;
        if (cVar3 == null) {
            throw new NullPointerException("toAttach");
        }
        ((gm.h) bVar).getClass();
        gm.c cVar4 = (gm.c) threadLocal.get();
        if (cVar4 == null) {
            cVar4 = cVar2;
        }
        if (cVar4 != cVar) {
            gm.h.f12573a.log(Level.SEVERE, "Context was not attached when detaching", new Throwable().fillInStackTrace());
        }
        if (cVar3 != cVar2) {
            threadLocal.set(cVar3);
        } else {
            threadLocal.set(null);
        }
        if (this.f14596i) {
            this.f14595h.getClass();
            if (f.f14597a == null) {
                throw new NullPointerException(ParserConstants.ATTR_OPTIONS);
            }
        }
    }
}
