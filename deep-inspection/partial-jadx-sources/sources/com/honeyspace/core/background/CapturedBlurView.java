package com.honeyspace.core.background;

import android.content.Context;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.provider.Settings;
import android.util.AttributeSet;
import android.view.SemBlurInfo;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.BackgroundUtils;
import gi.k;
import i8.o;
import javax.inject.Inject;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class CapturedBlurView extends View implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f5831e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public o f5832h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public BackgroundUtils f5833i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public CapturedBlurView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f5831e = "CapturedBlurView";
    }

    public static final void a(CapturedBlurView capturedBlurView) {
        capturedBlurView.getClass();
        LogTagBuildersKt.info(capturedBlurView, "updateBlur()");
        if (capturedBlurView.getCapturedBlurViewModel().g()) {
            capturedBlurView.semSetBlurInfo(null);
        } else {
            SemBlurInfo.Builder builderB = capturedBlurView.getCapturedBlurViewModel().b();
            capturedBlurView.semSetBlurInfo(builderB != null ? builderB.build() : null);
        }
        capturedBlurView.invalidate();
    }

    public final BackgroundUtils getBackgroundUtils() {
        BackgroundUtils backgroundUtils = this.f5833i;
        if (backgroundUtils != null) {
            return backgroundUtils;
        }
        k.Z("backgroundUtils");
        throw null;
    }

    public final o getCapturedBlurViewModel() {
        o oVar = this.f5832h;
        if (oVar != null) {
            return oVar;
        }
        k.Z("capturedBlurViewModel");
        throw null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f5831e;
    }

    @Override // android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        o capturedBlurViewModel = getCapturedBlurViewModel();
        if (capturedBlurViewModel.F == 0) {
            LogTagBuildersKt.info(capturedBlurViewModel, "registerObserver");
            Context context = capturedBlurViewModel.f14159e;
            context.getContentResolver().registerContentObserver(Settings.System.getUriFor("wallpaper_finish_drawing"), true, capturedBlurViewModel.H);
            LogTagBuildersKt.info(capturedBlurViewModel, "registerWallpaperChangedReceiver");
            context.registerReceiver(capturedBlurViewModel.I, new IntentFilter("android.intent.action.WALLPAPER_CHANGED"), 2);
        }
        capturedBlurViewModel.F++;
        FlowKt.launchIn(FlowKt.onEach(getCapturedBlurViewModel().f14165m, new i8.k(this, null)), ViewExtensionKt.getViewScope(this));
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        o capturedBlurViewModel = getCapturedBlurViewModel();
        if (capturedBlurViewModel.f14176y && Math.abs(capturedBlurViewModel.c() - capturedBlurViewModel.w) == 180) {
            capturedBlurViewModel.w = capturedBlurViewModel.c();
        }
    }

    @Override // android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        o capturedBlurViewModel = getCapturedBlurViewModel();
        if (capturedBlurViewModel.F == 1) {
            LogTagBuildersKt.info(capturedBlurViewModel, "unregisterObserver");
            Context context = capturedBlurViewModel.f14159e;
            context.getContentResolver().unregisterContentObserver(capturedBlurViewModel.H);
            LogTagBuildersKt.info(capturedBlurViewModel, "unRegisterWallpaperChangedReceiver");
            context.unregisterReceiver(capturedBlurViewModel.I);
        }
        capturedBlurViewModel.F--;
    }

    public final void setBackgroundUtils(BackgroundUtils backgroundUtils) {
        k.m(backgroundUtils, "<set-?>");
        this.f5833i = backgroundUtils;
    }

    public final void setCapturedBlurViewModel(o oVar) {
        k.m(oVar, "<set-?>");
        this.f5832h = oVar;
    }
}
