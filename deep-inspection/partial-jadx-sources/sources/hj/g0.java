package hj;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends FrameLayout implements cl.g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyPot f13731e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f13732h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final z f13733i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(Context context, HoneySharedData honeySharedData, HoneySystemSource honeySystemSource, HoneyPot honeyPot, AppsEdgeViewModel appsEdgeViewModel, boolean z2) {
        super(context);
        gi.k.m(context, "context");
        gi.k.m(appsEdgeViewModel, "viewModel");
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(honeySharedData, "sharedData");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f13731e = honeyPot;
        this.f13732h = honeySharedData;
        this.f13733i = new z(context, honeySharedData, honeySystemSource, honeyPot, appsEdgeViewModel, z2);
        onCreate();
    }

    @Override // cl.g
    public final void a(Configuration configuration, Bundle bundle) {
        this.f13733i.onConfigurationChanged(configuration, bundle);
    }

    @Override // cl.g
    public final void b() {
        this.f13733i.onPause();
        BuildersKt__Builders_commonKt.launch$default(this.f13731e.getHoneyPotScope(), null, null, new f0(this, null), 3, null);
    }

    @Override // cl.g
    public final void c() {
        this.f13733i.onPostResume();
    }

    @Override // cl.g
    public Object getObject() {
        return this.f13733i;
    }

    @Override // cl.g
    public View getView() {
        return this;
    }

    @Override // cl.g
    public final void onCreate() {
        z zVar = this.f13733i;
        zVar.onCreate();
        addView(zVar.getView());
    }

    @Override // cl.g
    public final void onDestroy() {
        this.f13733i.onDestroy();
        this.f13731e.onDestroy();
    }

    @Override // cl.g
    public final void onResume() {
        this.f13733i.onResume();
    }

    @Override // cl.g
    public void setData(Bundle bundle) {
        if (bundle != null) {
            this.f13733i.onReceiveContentInfo(bundle);
        }
    }
}
