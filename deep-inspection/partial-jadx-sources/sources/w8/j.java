package w8;

import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class j implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f24866a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f24867b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ o f24868c;

    public j(o oVar, String str, int i6) {
        this.f24868c = oVar;
        this.f24866a = str;
        this.f24867b = i6;
    }

    @Override // java.util.concurrent.Callable
    public final Object call() {
        o oVar = this.f24868c;
        n nVar = oVar.f24881e;
        k3.j jVarC = nVar.c();
        String str = this.f24866a;
        if (str == null) {
            jVarC.L(1);
        } else {
            jVarC.i(1, str);
        }
        jVarC.x(2, this.f24867b);
        f3.d0 d0Var = oVar.f24877a;
        d0Var.c();
        try {
            jVarC.l();
            d0Var.p();
            return mm.n.f17980a;
        } finally {
            d0Var.l();
            nVar.h(jVarC);
        }
    }
}
