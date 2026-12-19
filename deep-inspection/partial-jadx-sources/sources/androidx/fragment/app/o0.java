package androidx.fragment.app;

import android.os.Handler;
import android.os.Looper;
import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings;

/* JADX INFO: loaded from: classes.dex */
public final class o0 extends androidx.activity.k {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f2178d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f2179e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(AppsEdgeSettings appsEdgeSettings) {
        super(true);
        this.f2179e = appsEdgeSettings;
    }

    @Override // androidx.activity.k
    public final void a() {
        int i6 = this.f2178d;
        int i10 = 1;
        Object obj = this.f2179e;
        switch (i6) {
            case 0:
                x0 x0Var = (x0) obj;
                x0Var.y(true);
                if (!x0Var.f2256h.f653a) {
                    x0Var.f2255g.b();
                } else {
                    x0Var.P();
                }
                break;
            default:
                AppsEdgeSettings appsEdgeSettings = (AppsEdgeSettings) obj;
                appsEdgeSettings.finish();
                if (appsEdgeSettings.f7699o) {
                    new Handler(Looper.getMainLooper()).postDelayed(new bi.g(appsEdgeSettings, i10), 300L);
                }
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(x0 x0Var) {
        super(false);
        this.f2179e = x0Var;
    }
}
