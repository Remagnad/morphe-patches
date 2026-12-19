package w8;

import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class r implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24887a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ PostPositionHomeData f24888b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ x f24889c;

    public /* synthetic */ r(x xVar, PostPositionHomeData postPositionHomeData, int i6) {
        this.f24887a = i6;
        this.f24889c = xVar;
        this.f24888b = postPositionHomeData;
    }

    public final mm.n a() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24887a;
        PostPositionHomeData postPositionHomeData = this.f24888b;
        x xVar = this.f24889c;
        switch (i6) {
            case 0:
                f3.d0 d0Var = xVar.f24900a;
                d0Var.c();
                try {
                    xVar.f24902c.k(postPositionHomeData);
                    d0Var.p();
                    return nVar;
                } finally {
                    d0Var.l();
                }
            default:
                f3.d0 d0Var2 = xVar.f24900a;
                d0Var2.c();
                try {
                    xVar.f24905f.j(postPositionHomeData);
                    d0Var2.p();
                    return nVar;
                } finally {
                    d0Var2.l();
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f24887a;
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
