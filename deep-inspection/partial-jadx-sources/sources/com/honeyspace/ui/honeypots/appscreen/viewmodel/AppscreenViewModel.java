package com.honeyspace.ui.honeypots.appscreen.viewmodel;

import android.content.Context;
import android.graphics.Insets;
import android.graphics.Rect;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.WindowMetrics;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.j;
import pa.a;
import pa.d;
import ta.f;

/* JADX INFO: loaded from: classes2.dex */
public final class AppscreenViewModel extends ViewModel implements LogTag {
    public final MutableLiveData A;
    public final MutableLiveData B;
    public boolean C;
    public boolean D;
    public final MutableLiveData E;
    public final MutableLiveData F;
    public final MutableLiveData G;
    public final MutableLiveData H;
    public final WindowManager I;
    public d J;
    public int K;
    public final InterpolatorUtil.EnterTransitionInterpolator L;
    public final InterpolatorUtil.ExitTransitionInterpolator M;
    public DragInfo N;
    public boolean O;

    @Inject
    public ta.d appscreenSALogging;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6724e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyScreenManager f6725h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySharedData f6726i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f6727j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MutableLiveData f6728k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableLiveData f6729l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableLiveData f6730m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableLiveData f6731n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableLiveData f6732o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableLiveData f6733p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final MutableLiveData f6734q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableLiveData f6735r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableLiveData f6736s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableLiveData f6737t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableLiveData f6738u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableLiveData f6739v;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f6740x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f6741y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableLiveData f6742z;

    @Inject
    public AppscreenViewModel(@ApplicationContext Context context, HoneyScreenManager honeyScreenManager, HoneySharedData honeySharedData) {
        MutableSharedFlow event;
        Flow flowOnEach;
        k.m(context, "context");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(honeySharedData, "honeySharedData");
        this.f6724e = context;
        this.f6725h = honeyScreenManager;
        this.f6726i = honeySharedData;
        this.f6727j = "AppscreenViewModel";
        MutableLiveData mutableLiveData = new MutableLiveData(Boolean.FALSE);
        this.f6728k = mutableLiveData;
        this.f6729l = mutableLiveData;
        MutableLiveData mutableLiveData2 = new MutableLiveData(Boolean.TRUE);
        this.f6730m = mutableLiveData2;
        this.f6731n = mutableLiveData2;
        Float fValueOf = Float.valueOf(1.0f);
        MutableLiveData mutableLiveData3 = new MutableLiveData(fValueOf);
        this.f6732o = mutableLiveData3;
        this.f6733p = mutableLiveData3;
        MutableLiveData mutableLiveData4 = new MutableLiveData(fValueOf);
        this.f6734q = mutableLiveData4;
        this.f6735r = mutableLiveData4;
        MutableLiveData mutableLiveData5 = new MutableLiveData(fValueOf);
        this.f6736s = mutableLiveData5;
        this.f6737t = mutableLiveData5;
        MutableLiveData mutableLiveData6 = new MutableLiveData(fValueOf);
        this.f6738u = mutableLiveData6;
        this.f6739v = mutableLiveData6;
        MutableLiveData mutableLiveData7 = new MutableLiveData(fValueOf);
        this.w = mutableLiveData7;
        this.f6740x = mutableLiveData7;
        MutableLiveData mutableLiveData8 = new MutableLiveData(Insets.of(0, 0, 0, 0));
        this.f6741y = mutableLiveData8;
        this.f6742z = mutableLiveData8;
        MutableLiveData mutableLiveData9 = new MutableLiveData(new Rect());
        this.A = mutableLiveData9;
        this.B = mutableLiveData9;
        MutableLiveData mutableLiveData10 = new MutableLiveData(fValueOf);
        this.E = mutableLiveData10;
        this.F = mutableLiveData10;
        MutableLiveData mutableLiveData11 = new MutableLiveData(0);
        this.G = mutableLiveData11;
        this.H = mutableLiveData11;
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        this.I = (WindowManager) systemService;
        k.l(Insets.NONE, "NONE");
        this.L = new InterpolatorUtil.EnterTransitionInterpolator();
        this.M = new InterpolatorUtil.ExitTransitionInterpolator();
        this.O = true;
        k();
        if (!Rune.Companion.getAPPS_SUPPORT_DISCOVER_TAB() || (event = HoneySharedDataKt.getEvent(honeySharedData, "AppSearchBar")) == null || (flowOnEach = FlowKt.onEach(event, new f(this, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, ViewModelKt.getViewModelScope(this));
    }

    public static float f(float f10, boolean z2) {
        return 1.0f - j(f10, z2);
    }

    public static void h(AppscreenViewModel appscreenViewModel, boolean z2, int i6) {
        if ((i6 & 1) != 0) {
            z2 = true;
        }
        MutableLiveData mutableLiveData = appscreenViewModel.f6728k;
        if (k.d(mutableLiveData.getValue(), Boolean.FALSE)) {
            mutableLiveData.setValue(Boolean.TRUE);
            appscreenViewModel.O = false;
            if (z2) {
                LogTagBuildersKt.info(appscreenViewModel, "resetAnimatedValues");
                MutableLiveData mutableLiveData2 = appscreenViewModel.f6736s;
                Float fValueOf = Float.valueOf(1.0f);
                mutableLiveData2.setValue(fValueOf);
                appscreenViewModel.f6732o.setValue(fValueOf);
                appscreenViewModel.f6734q.setValue(fValueOf);
                appscreenViewModel.G.setValue(0);
            }
        }
    }

    public static float j(float f10, boolean z2) {
        return z2 ? InterpolatorUtil.Companion.getDEACCEL_2_INTERPOLATOR().getInterpolation(f10) : f10;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0053  */
    public final boolean a() {
        boolean z2;
        List<DragItem> dragItems;
        boolean z3;
        MutableLiveData<Boolean> mutableLiveDataIsLocked;
        if (!Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            return true;
        }
        DragInfo dragInfo = this.N;
        if (dragInfo == null || (dragItems = dragInfo.getDragItems()) == null) {
            z2 = false;
        } else {
            if (!dragItems.isEmpty()) {
                Iterator<T> it = dragItems.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        z3 = true;
                        break;
                    }
                    BaseItem item = ((DragItem) it.next()).getItem();
                    FolderItem folderItem = item instanceof FolderItem ? (FolderItem) item : null;
                    if ((folderItem == null || (mutableLiveDataIsLocked = folderItem.isLocked()) == null) ? false : k.d(mutableLiveDataIsLocked.getValue(), Boolean.TRUE)) {
                        z3 = false;
                        break;
                    }
                }
            } else {
                z3 = true;
                break;
            }
            if (z3) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        return z2;
    }

    public final LiveData b() {
        return this.f6729l;
    }

    public final int c() {
        return this.f6724e.getResources().getDimensionPixelSize(R.dimen.swipe_vertical_transition_y);
    }

    public final void d(a aVar, int i6) {
        k.m(aVar, "dragGuideType");
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f6725h, HomeScreen.Drag.INSTANCE, 0.0f, true, false, false, false, false, 150L, 0.0f, 378, null);
        ta.d dVar = this.appscreenSALogging;
        if (dVar == null) {
            k.Z("appscreenSALogging");
            throw null;
        }
        SALogging.insertEventLog$default(dVar.f22953b, dVar.f22952a, dVar.f22955d instanceof SelectMode ? SALogging.Constants.Screen.APPS_SELECT_MODE : SALogging.Constants.Screen.APPS_SELECTED, aVar.f19916e, i6, null, null, 48, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void e(float f10, boolean z2) {
        float interpolation = this.M.getInterpolation(f10);
        MutableLiveData mutableLiveData = this.f6736s;
        mutableLiveData.setValue(Float.valueOf(1.0f - interpolation));
        float f11 = 1.0f - (interpolation * 0.060000002f);
        this.f6732o.setValue(Float.valueOf(f11));
        this.f6734q.setValue(Float.valueOf(f11));
        MutableLiveData mutableLiveData2 = this.G;
        mutableLiveData2.setValue(z2 ? Integer.valueOf((int) ((-c()) * f10)) : Integer.valueOf((int) (c() * f10)));
        if (k.c((Float) mutableLiveData.getValue(), 0.0f)) {
            mutableLiveData2.setValue(Integer.valueOf(this.K));
        }
    }

    public final boolean g() {
        return this.C;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6727j;
    }

    public final void i(d dVar) {
        this.J = dVar;
        MutableLiveData mutableLiveData = this.f6741y;
        j jVar = dVar.f19931d;
        WindowBounds windowBounds = (WindowBounds) jVar.getValue();
        Rect cutout = null;
        mutableLiveData.setValue(windowBounds != null ? windowBounds.getInsets() : null);
        MutableLiveData mutableLiveData2 = this.A;
        if (dVar.f19929b == 2) {
            cutout = new Rect();
        } else {
            WindowBounds windowBounds2 = (WindowBounds) jVar.getValue();
            if (windowBounds2 != null) {
                cutout = windowBounds2.getCutout();
            }
        }
        mutableLiveData2.setValue(cutout);
    }

    public final void k() {
        WindowMetrics currentWindowMetrics = this.I.getCurrentWindowMetrics();
        k.l(currentWindowMetrics.getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars()), "it.windowInsets.getInset…Insets.Type.systemBars())");
        this.K = currentWindowMetrics.getBounds().height();
    }
}
