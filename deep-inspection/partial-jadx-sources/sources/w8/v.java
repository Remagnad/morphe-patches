package w8;

import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class v implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24897a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ x f24898b;

    public /* synthetic */ v(x xVar, int i6) {
        this.f24897a = i6;
        this.f24898b = xVar;
    }

    public final mm.n a() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24897a;
        x xVar = this.f24898b;
        switch (i6) {
            case 0:
                p pVar = xVar.f24908i;
                k3.j jVarC = pVar.c();
                f3.d0 d0Var = xVar.f24900a;
                d0Var.c();
                try {
                    jVarC.l();
                    d0Var.p();
                    return nVar;
                } finally {
                    d0Var.l();
                    pVar.h(jVarC);
                }
            case 1:
                p pVar2 = xVar.f24910k;
                k3.j jVarC2 = pVar2.c();
                f3.d0 d0Var2 = xVar.f24900a;
                d0Var2.c();
                try {
                    jVarC2.l();
                    d0Var2.p();
                    return nVar;
                } finally {
                    d0Var2.l();
                    pVar2.h(jVarC2);
                }
            default:
                p pVar3 = xVar.f24912m;
                k3.j jVarC3 = pVar3.c();
                f3.d0 d0Var3 = xVar.f24900a;
                d0Var3.c();
                try {
                    jVarC3.l();
                    d0Var3.p();
                    return nVar;
                } finally {
                    d0Var3.l();
                    pVar3.h(jVarC3);
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f24897a;
        mm.n nVar = mm.n.f17980a;
        switch (i6) {
            case 0:
                a();
                break;
            case 1:
                a();
                break;
            default:
                a();
                break;
        }
        return nVar;
    }
}
