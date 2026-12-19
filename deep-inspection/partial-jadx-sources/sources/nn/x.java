package nn;

import androidx.appcompat.widget.v4;
import com.samsung.android.gtscell.GtsCellProvider;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.ArrayList;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class x implements Cloneable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final t f18505e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final rn.h f18506h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final v f18507i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public qh.a f18508j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final y f18509k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f18510l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f18511m;

    public x(t tVar, y yVar, boolean z2) {
        this.f18505e = tVar;
        this.f18509k = yVar;
        this.f18510l = z2;
        this.f18506h = new rn.h(tVar);
        v vVar = new v(0, this);
        this.f18507i = vVar;
        vVar.g(tVar.A, TimeUnit.MILLISECONDS);
    }

    public static x e(t tVar, y yVar, boolean z2) {
        x xVar = new x(tVar, yVar, z2);
        xVar.f18508j = (qh.a) tVar.f18479l.f21244h;
        return xVar;
    }

    public final void a() {
        rn.d dVar;
        qn.b bVar;
        rn.h hVar = this.f18506h;
        hVar.f21844d = true;
        qn.e eVar = hVar.f21842b;
        if (eVar != null) {
            synchronized (eVar.f21060d) {
                eVar.f21069m = true;
                dVar = eVar.f21070n;
                bVar = eVar.f21066j;
            }
            if (dVar != null) {
                dVar.cancel();
            } else if (bVar != null) {
                on.c.e(bVar.f21042d);
            }
        }
    }

    public final void b(e eVar) {
        synchronized (this) {
            if (this.f18511m) {
                throw new IllegalStateException("Already Executed");
            }
            this.f18511m = true;
        }
        this.f18506h.f21843c = un.h.f24158a.j();
        this.f18508j.getClass();
        l lVar = this.f18505e.f18474e;
        w wVar = new w(this, eVar);
        synchronized (lVar) {
            lVar.f18429b.add(wVar);
        }
        lVar.c();
    }

    public final a0 c() {
        synchronized (this) {
            if (this.f18511m) {
                throw new IllegalStateException("Already Executed");
            }
            this.f18511m = true;
        }
        this.f18506h.f21843c = un.h.f24158a.j();
        this.f18507i.i();
        this.f18508j.getClass();
        try {
            try {
                l lVar = this.f18505e.f18474e;
                synchronized (lVar) {
                    lVar.f18431d.add(this);
                }
                a0 a0VarD = d();
                l lVar2 = this.f18505e.f18474e;
                lVar2.a(lVar2.f18431d, this);
                return a0VarD;
            } catch (IOException e3) {
                IOException iOExceptionG = g(e3);
                this.f18508j.getClass();
                throw iOExceptionG;
            }
        } catch (Throwable th2) {
            l lVar3 = this.f18505e.f18474e;
            lVar3.a(lVar3.f18431d, this);
            throw th2;
        }
    }

    public final Object clone() {
        return e(this.f18505e, this.f18509k, this.f18510l);
    }

    public final a0 d() throws IOException {
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.f18505e.f18477j);
        arrayList.add(this.f18506h);
        arrayList.add(new rn.a(this.f18505e.f18481n));
        this.f18505e.getClass();
        arrayList.add(new pn.a(0, null));
        arrayList.add(new pn.a(1, this.f18505e));
        if (!this.f18510l) {
            arrayList.addAll(this.f18505e.f18478k);
        }
        arrayList.add(new rn.c(this.f18510l));
        y yVar = this.f18509k;
        qh.a aVar = this.f18508j;
        t tVar = this.f18505e;
        a0 a0VarA = new rn.g(arrayList, null, null, null, 0, yVar, this, aVar, tVar.B, tVar.C, tVar.D).a(yVar, null, null, null);
        if (!this.f18506h.f21844d) {
            return a0VarA;
        }
        on.c.d(a0VarA);
        throw new IOException("Canceled");
    }

    public final String f() {
        v4 v4Var;
        p pVar = this.f18509k.f18512a;
        pVar.getClass();
        try {
            v4Var = new v4();
            v4Var.e(pVar, "/...");
        } catch (IllegalArgumentException unused) {
            v4Var = null;
        }
        v4Var.getClass();
        v4Var.f1339d = p.b("", " \"':;<=>@[]^`{}|/\\?#", false, false, false, true);
        v4Var.f1340e = p.b("", " \"':;<=>@[]^`{}|/\\?#", false, false, false, true);
        return v4Var.a().f18447i;
    }

    public final IOException g(IOException iOException) {
        if (!this.f18507i.l()) {
            return iOException;
        }
        InterruptedIOException interruptedIOException = new InterruptedIOException(GtsCellProvider.EXTRA_TIMEOUT);
        if (iOException != null) {
            interruptedIOException.initCause(iOException);
        }
        return interruptedIOException;
    }

    public final String h() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f18506h.f21844d ? "canceled " : "");
        sb2.append(this.f18510l ? "web socket" : "call");
        sb2.append(" to ");
        sb2.append(f());
        return sb2.toString();
    }
}
