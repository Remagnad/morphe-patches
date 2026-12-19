package ui;

import f3.d0;
import java.util.concurrent.Callable;
import k3.j;
import mm.n;
import w8.o;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24107a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f24108b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24109c;

    public /* synthetic */ d(int i6, int i10, Object obj) {
        this.f24107a = i10;
        this.f24109c = obj;
        this.f24108b = i6;
    }

    public final n a() {
        n nVar = n.f17980a;
        int i6 = this.f24107a;
        int i10 = this.f24108b;
        Object obj = this.f24109c;
        switch (i6) {
            case 0:
                h hVar = (h) obj;
                f fVar = hVar.f24121e;
                f fVar2 = hVar.f24121e;
                j jVarC = fVar.c();
                jVarC.x(1, i10);
                d0 d0Var = hVar.f24117a;
                d0Var.c();
                try {
                    jVarC.l();
                    ((h) obj).f24117a.p();
                    return nVar;
                } finally {
                    d0Var.l();
                    fVar2.h(jVarC);
                }
            case 1:
                h hVar2 = (h) obj;
                f fVar3 = hVar2.f24122f;
                f fVar4 = hVar2.f24122f;
                j jVarC2 = fVar3.c();
                jVarC2.x(1, i10);
                d0 d0Var2 = hVar2.f24117a;
                d0Var2.c();
                try {
                    jVarC2.l();
                    ((h) obj).f24117a.p();
                    return nVar;
                } finally {
                    d0Var2.l();
                    fVar4.h(jVarC2);
                }
            default:
                o oVar = (o) obj;
                w8.n nVar2 = oVar.f24880d;
                w8.n nVar3 = oVar.f24880d;
                j jVarC3 = nVar2.c();
                jVarC3.x(1, i10);
                d0 d0Var3 = oVar.f24877a;
                d0Var3.c();
                try {
                    jVarC3.l();
                    ((o) obj).f24877a.p();
                    return nVar;
                } finally {
                    d0Var3.l();
                    nVar3.h(jVarC3);
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f24107a;
        n nVar = n.f17980a;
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
