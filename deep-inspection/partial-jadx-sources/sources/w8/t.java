package w8;

import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class t implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24893a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f24894b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ x f24895c;

    public /* synthetic */ t(x xVar, String str, int i6) {
        this.f24893a = i6;
        this.f24895c = xVar;
        this.f24894b = str;
    }

    public final mm.n a() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24893a;
        String str = this.f24894b;
        x xVar = this.f24895c;
        switch (i6) {
            case 0:
                p pVar = xVar.f24907h;
                k3.j jVarC = pVar.c();
                if (str == null) {
                    jVarC.L(1);
                } else {
                    jVarC.i(1, str);
                }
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
                p pVar2 = xVar.f24909j;
                k3.j jVarC2 = pVar2.c();
                if (str == null) {
                    jVarC2.L(1);
                } else {
                    jVarC2.i(1, str);
                }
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
                p pVar3 = xVar.f24911l;
                k3.j jVarC3 = pVar3.c();
                if (str == null) {
                    jVarC3.L(1);
                } else {
                    jVarC3.i(1, str);
                }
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
        int i6 = this.f24893a;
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
