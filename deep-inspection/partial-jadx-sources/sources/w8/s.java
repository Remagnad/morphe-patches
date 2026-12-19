package w8;

import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class s implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24890a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ PostPositionFrontHomeData f24891b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ x f24892c;

    public /* synthetic */ s(x xVar, PostPositionFrontHomeData postPositionFrontHomeData, int i6) {
        this.f24890a = i6;
        this.f24892c = xVar;
        this.f24891b = postPositionFrontHomeData;
    }

    public final mm.n a() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24890a;
        PostPositionFrontHomeData postPositionFrontHomeData = this.f24891b;
        x xVar = this.f24892c;
        switch (i6) {
            case 0:
                f3.d0 d0Var = xVar.f24900a;
                d0Var.c();
                try {
                    xVar.f24903d.k(postPositionFrontHomeData);
                    d0Var.p();
                    return nVar;
                } finally {
                    d0Var.l();
                }
            default:
                f3.d0 d0Var2 = xVar.f24900a;
                d0Var2.c();
                try {
                    xVar.f24906g.j(postPositionFrontHomeData);
                    d0Var2.p();
                    return nVar;
                } finally {
                    d0Var2.l();
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f24890a;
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
