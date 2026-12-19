package ui;

import f3.d0;
import java.util.concurrent.Callable;
import k3.j;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24114a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ i f24115b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h f24116c;

    public /* synthetic */ g(h hVar, i iVar, int i6) {
        this.f24114a = i6;
        this.f24116c = hVar;
        this.f24115b = iVar;
    }

    @Override // java.util.concurrent.Callable
    public final Object call() {
        int i6 = this.f24114a;
        i iVar = this.f24115b;
        h hVar = this.f24116c;
        switch (i6) {
            case 0:
                d0 d0Var = hVar.f24117a;
                d0Var.c();
                try {
                    w8.e eVar = hVar.f24118b;
                    j jVarC = eVar.c();
                    try {
                        eVar.i(jVarC, iVar);
                        long jV = jVarC.V();
                        eVar.h(jVarC);
                        d0Var.p();
                        Long lValueOf = Long.valueOf(jV);
                        d0Var.l();
                        return lValueOf;
                    } catch (Throwable th2) {
                        eVar.h(jVarC);
                        throw th2;
                    }
                } catch (Throwable th3) {
                    d0Var.l();
                    throw th3;
                }
            default:
                d0 d0Var2 = hVar.f24117a;
                d0Var2.c();
                try {
                    hVar.f24119c.j(iVar);
                    d0Var2.p();
                    return n.f17980a;
                } finally {
                    d0Var2.l();
                }
        }
    }
}
