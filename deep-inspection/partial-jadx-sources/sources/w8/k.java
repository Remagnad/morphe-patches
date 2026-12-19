package w8;

import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24869a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24870b;

    public /* synthetic */ k(int i6, Object obj) {
        this.f24869a = i6;
        this.f24870b = obj;
    }

    public final mm.n a() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24869a;
        Object obj = this.f24870b;
        switch (i6) {
            case 0:
                o oVar = (o) obj;
                n nVar2 = oVar.f24882f;
                n nVar3 = oVar.f24882f;
                k3.j jVarC = nVar2.c();
                f3.d0 d0Var = oVar.f24877a;
                d0Var.c();
                try {
                    jVarC.l();
                    ((o) obj).f24877a.p();
                    return nVar;
                } finally {
                    d0Var.l();
                    nVar3.h(jVarC);
                }
            default:
                ui.h hVar = (ui.h) obj;
                ui.f fVar = hVar.f24120d;
                ui.f fVar2 = hVar.f24120d;
                k3.j jVarC2 = fVar.c();
                f3.d0 d0Var2 = hVar.f24117a;
                d0Var2.c();
                try {
                    jVarC2.l();
                    ((ui.h) obj).f24117a.p();
                    return nVar;
                } finally {
                    d0Var2.l();
                    fVar2.h(jVarC2);
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f24869a;
        mm.n nVar = mm.n.f17980a;
        switch (i6) {
            case 0:
                a();
                break;
            default:
                a();
                break;
        }
        return nVar;
    }
}
