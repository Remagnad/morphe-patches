package bi;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.sdk.Honey;
import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class f implements View.OnLayoutChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3826e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3827h;

    public /* synthetic */ f(int i6, Object obj) {
        this.f3826e = i6;
        this.f3827h = obj;
    }

    @Override // android.view.View.OnLayoutChangeListener
    public final void onLayoutChange(View view, int i6, int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        View view2;
        int i17 = this.f3826e;
        Object obj = this.f3827h;
        switch (i17) {
            case 0:
                AppsEdgeSettings appsEdgeSettings = (AppsEdgeSettings) obj;
                int i18 = AppsEdgeSettings.f7693v;
                gi.k.m(appsEdgeSettings, "this$0");
                int i19 = i12 - i10;
                if (appsEdgeSettings.f7705u != i19) {
                    appsEdgeSettings.f7705u = i19;
                    pi.k kVar = appsEdgeSettings.settingUtils;
                    if (kVar == null) {
                        gi.k.Z("settingUtils");
                        throw null;
                    }
                    Context baseContext = appsEdgeSettings.getBaseContext();
                    gi.k.l(baseContext, "baseContext");
                    int iA = kVar.a(baseContext.getResources().getDimensionPixelSize(R.dimen.edge_panel_height), true);
                    boolean z2 = appsEdgeSettings.getResources().getConfiguration().orientation == 1;
                    if (iA >= appsEdgeSettings.f7705u || !z2) {
                        iA = -1;
                    }
                    Honey honey = appsEdgeSettings.f7697m;
                    if (honey == null || (view2 = honey.getView()) == null) {
                        return;
                    }
                    ViewGroup.LayoutParams layoutParams = view2.getLayoutParams();
                    layoutParams.width = -2;
                    layoutParams.height = iA;
                    view2.setLayoutParams(layoutParams);
                    return;
                }
                return;
            default:
                qk.n nVar = (qk.n) obj;
                gi.k.m(nVar, "this$0");
                int i20 = i11 - i6;
                if (nVar.f21023n != i20) {
                    nVar.f21023n = i20;
                    nVar.b().o(nVar.f21023n, nVar.a());
                    return;
                }
                return;
        }
    }
}
