package com.samsung.app.honeyspace.edge.fromrecent;

import android.content.res.Configuration;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.AndroidEntryPoint;
import gl.q;
import java.util.LinkedHashMap;
import javax.inject.Inject;
import kk.d;
import kk.e;
import li.c;
import mi.b;
import pi.k;
import t5.f;
import zh.a;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class FromRecentActivity extends e implements LogTag {

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public a f8011k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Honey f8012l;

    @Inject
    public mi.e reflectionContainer;

    @Inject
    public c runningTaskStateChecker;

    @Inject
    public k settingUtils;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f8010j = "FromRecent.Activity";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f8013m = -1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f8014n = -1;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f8015o = -1.0f;

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8010j;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0044  */
    /* JADX WARN: Code duplicated, block: B:29:0x0060  */
    @Override // androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        int i6;
        Honey honey;
        gi.k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        c cVar = this.runningTaskStateChecker;
        if (cVar == null) {
            gi.k.Z("runningTaskStateChecker");
            throw null;
        }
        if (!cVar.b()) {
            a aVar = this.f8011k;
            if (aVar == null) {
                gi.k.Z("binding");
                throw null;
            }
            ((FrameLayout) aVar.f26392i).removeAllViews();
            finishAndRemoveTask();
            return;
        }
        Object systemService = getSystemService("window");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        int rotation = ((WindowManager) systemService).getDefaultDisplay().getRotation();
        boolean z2 = true;
        if (rotation != 0) {
            i6 = rotation == 2 ? 1 : 2;
        }
        int i10 = configuration.screenWidthDp;
        float f10 = configuration.fontScale;
        if (this.f8013m == i6 && this.f8014n == i10) {
            if (this.f8015o == f10) {
                z2 = false;
            } else {
                this.f8013m = i6;
                this.f8014n = i10;
                this.f8015o = f10;
            }
        } else {
            this.f8013m = i6;
            this.f8014n = i10;
            this.f8015o = f10;
        }
        if (z2 && (honey = this.f8012l) != null) {
            honey.updateData(new HoneyData(0, uh.a.O("config_changed"), null, null, 13, null));
        }
        IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
        iconBaseInfo.updateHoneySpaceIconDensity(this);
        iconBaseInfo.updateHoneySpaceIconTextRatio(this);
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        LogTagBuildersKt.info(this, "onCreate()");
        super.onCreate(bundle);
        this.f8013m = getResources().getConfiguration().orientation;
        this.f8014n = getResources().getConfiguration().screenWidthDp;
        this.f8015o = getResources().getConfiguration().fontScale;
        if (getWindow() != null) {
            k kVar = this.settingUtils;
            if (kVar == null) {
                gi.k.Z("settingUtils");
                throw null;
            }
            GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
            Integer num = (Integer) kVar.f20389a.get(globalSettingKeys.getMINIMAL_BATTERY_USE()).getValue();
            if (num != null && num.intValue() == 1) {
                getWindow().clearFlags(AppTransitionParams.TransitionParams.FLAG_WIDTH);
            }
            getWindow().setSoftInputMode(48);
            getWindow().setStatusBarColor(0);
            getWindow().setNavigationBarColor(0);
            k kVar2 = this.settingUtils;
            if (kVar2 == null) {
                gi.k.Z("settingUtils");
                throw null;
            }
            Integer num2 = (Integer) kVar2.f20389a.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
            if (num2 != null && num2.intValue() == 1) {
                getWindow().setBackgroundDrawableResource(R.drawable.background);
            }
            View decorView = getWindow().getDecorView();
            gi.k.l(decorView, "window.decorView");
            decorView.setSystemUiVisibility(decorView.getSystemUiVisibility() | 1024 | 256);
            WindowManager.LayoutParams attributes = getWindow().getAttributes();
            gi.k.l(attributes, "wlp");
            hi.a.B0(attributes, 64);
            hi.a.B0(attributes, 16777216);
            mi.e eVar = this.reflectionContainer;
            if (eVar == null) {
                gi.k.Z("reflectionContainer");
                throw null;
            }
            if (eVar.f17889g == null) {
                eVar.f17889g = new b(3);
            }
            b bVar = eVar.f17889g;
            gi.k.j(bVar);
            try {
                WindowManager.LayoutParams.class.getField("multiwindowFlags").setInt(attributes, 4);
            } catch (IllegalAccessException e3) {
                LogTagBuildersKt.errorInfo(bVar, String.valueOf(e3.getMessage()));
            } catch (NoSuchFieldException e10) {
                LogTagBuildersKt.errorInfo(bVar, String.valueOf(e10.getMessage()));
            }
        }
        View viewInflate = getLayoutInflater().inflate(R.layout.from_recent_activity, (ViewGroup) null, false);
        FrameLayout frameLayout = (FrameLayout) f.k(R.id.from_recent_view, viewInflate);
        if (frameLayout == null) {
            throw new NullPointerException("Missing required view with ID: ".concat(viewInflate.getResources().getResourceName(R.id.from_recent_view)));
        }
        a aVar = new a((LinearLayout) viewInflate, frameLayout, 4);
        this.f8011k = aVar;
        setContentView((LinearLayout) aVar.f26391h);
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager == null) {
            gi.k.Z("generatedComponentManager");
            throw null;
        }
        Honey honeyCreate = ((q) ((d) EntryPoints.get(honeyGeneratedComponentManager.generatedComponent(0), d.class))).getHoneyFactory().create(new HoneyInfo(null, getPackageName(), HoneyType.FROMRECENT.getType()), new HoneyData(-1, uh.a.O(Integer.valueOf(getTaskId())), getIntent().getExtras(), null, 8, null), this);
        this.f8012l = honeyCreate;
        a aVar2 = this.f8011k;
        if (aVar2 == null) {
            gi.k.Z("binding");
            throw null;
        }
        ((FrameLayout) aVar2.f26392i).addView(honeyCreate != null ? honeyCreate.getView() : null);
        IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
        iconBaseInfo.updateHoneySpaceIconDensity(this);
        iconBaseInfo.updateHoneySpaceIconTextRatio(this);
        SALoggingUtils.INSTANCE.sendEvent("EG_206", (12 & 2) != 0 ? "" : null, (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
    }

    @Override // android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
        Honey honey = this.f8012l;
        if (honey != null) {
            honey.onDestroy();
        }
        this.f8012l = null;
    }
}
