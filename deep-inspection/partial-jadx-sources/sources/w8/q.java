package w8;

import com.honeyspace.sdk.database.entity.PostPositionAppsData;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class q implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24884a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ PostPositionAppsData f24885b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ x f24886c;

    public /* synthetic */ q(x xVar, PostPositionAppsData postPositionAppsData, int i6) {
        this.f24884a = i6;
        this.f24886c = xVar;
        this.f24885b = postPositionAppsData;
    }

    public final mm.n a() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24884a;
        PostPositionAppsData postPositionAppsData = this.f24885b;
        x xVar = this.f24886c;
        switch (i6) {
            case 0:
                f3.d0 d0Var = xVar.f24900a;
                d0Var.c();
                try {
                    xVar.f24901b.k(postPositionAppsData);
                    d0Var.p();
                    return nVar;
                } finally {
                    d0Var.l();
                }
            default:
                f3.d0 d0Var2 = xVar.f24900a;
                d0Var2.c();
                try {
                    xVar.f24904e.j(postPositionAppsData);
                    d0Var2.p();
                    return nVar;
                } finally {
                    d0Var2.l();
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f24884a;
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
