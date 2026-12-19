package com.honeyspace.ui.common.quickoption;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.res.Resources;
import android.hardware.display.DisplayManager;
import android.os.UserHandle;
import android.support.v4.media.e;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.ui.window.PanelWindow;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableAppConfirmationDialog;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.util.PopupAnchorInfoUtils;
import gi.k;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.CoroutineScope;
import n0.g;

/* JADX INFO: loaded from: classes2.dex */
public final class Disable extends GlobalOption implements View.OnTouchListener {
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory DISABLE = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.Disable$Companion$DISABLE$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new Disable(context, popupAnchorInfo, honeyPot, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            UserHandle userHandle$default;
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            if (!(popupAnchorInfo.getItemInfo() instanceof AppItem) || !popupAnchorInfo.isMainLauncherApp() || popupAnchorInfo.isRunningTaskChild()) {
                return false;
            }
            PopupAnchorInfoUtils popupAnchorInfoUtils = PopupAnchorInfoUtils.INSTANCE;
            ComponentName componentName$default = PopupAnchorInfoUtils.getComponentName$default(popupAnchorInfoUtils, popupAnchorInfo, false, 2, null);
            String string = componentName$default.toString();
            k.l(string, "componentName.toString()");
            if (string.length() == 0) {
                return false;
            }
            String packageName = componentName$default.getPackageName();
            PackageUtils packageUtils = PackageUtils.INSTANCE;
            k.l(packageName, ParserConstants.ATTR_PACKAGE_NAME);
            return packageUtils.isPackageExist(context, packageName) && (userHandle$default = PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils, popupAnchorInfo, false, 2, null)) != null && !disableCandidateAppCache.canUninstall(context, packageName, userHandle$default) && disableCandidateAppCache.canDisable(context, packageName, userHandle$default);
        }
    };
    private static final float LAYOUT_DIM_AMOUNT = 0.18f;
    private static final String SA_LOGGING_DETAIL_VALUE = "4";
    private View disablePopup;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getDISABLE() {
            return Disable.DISABLE;
        }
    }

    public /* synthetic */ Disable(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, f fVar) {
        this(context, popupAnchorInfo, honeyPot);
    }

    private final void disableApp() {
        PopupAnchorInfoUtils popupAnchorInfoUtils = PopupAnchorInfoUtils.INSTANCE;
        ComponentName componentName$default = PopupAnchorInfoUtils.getComponentName$default(popupAnchorInfoUtils, getItemInfo(), false, 2, null);
        UserHandle userHandle$default = PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils, getItemInfo(), false, 2, null);
        DisableAppConfirmationDialog.Companion companion = DisableAppConfirmationDialog.Companion;
        Context context = getContext();
        k.k(context, "null cannot be cast to non-null type android.app.Activity");
        String packageName = componentName$default.getPackageName();
        BaseItem itemInfo = getItemInfo().getItemInfo();
        k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
        companion.createAndShow((Activity) context, userHandle$default, packageName, String.valueOf(((IconItem) itemInfo).getLabel().getValue()), ((Activity) getContext()).getFragmentManager(), null);
        companion.setScreenId(QuickOptionLoggerHelper.INSTANCE.getScreenIdForQuickOptions(getHoneyPot()));
    }

    private final void disableAppFromTaskBar() {
        getClose().mo181invoke();
        setUpDialogForDex();
    }

    private final WindowManager getWindowManager() {
        Context context = getContext();
        Object obj = g.f17990a;
        Object objB = o0.c.b(context, DisplayManager.class);
        if (objB == null) {
            throw new IllegalStateException(e.r("Cannot find system service ", a0.a(DisplayManager.class).b(), ".").toString());
        }
        Object systemService = getContext().createDisplayContext(((DisplayManager) objB).getDisplay(0)).getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        return (WindowManager) systemService;
    }

    private final void removePopupFromWindowManager() {
        View view = this.disablePopup;
        if (view != null) {
            if (view == null) {
                k.Z("disablePopup");
                throw null;
            }
            if (view.getWindowToken() != null) {
                WindowManager windowManager = getWindowManager();
                View view2 = this.disablePopup;
                if (view2 != null) {
                    windowManager.removeView(view2);
                } else {
                    k.Z("disablePopup");
                    throw null;
                }
            }
        }
    }

    private final void setLayoutParams() {
        View view = this.disablePopup;
        if (view == null) {
            k.Z("disablePopup");
            throw null;
        }
        Resources resources = view.getResources();
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, PanelWindow.DEFAULT_TYPE, 262186, -3);
        layoutParams.y = resources.getDimensionPixelSize(R.dimen.disable_dialog_bottom_margin);
        layoutParams.dimAmount = LAYOUT_DIM_AMOUNT;
        layoutParams.gravity = 80;
        layoutParams.windowAnimations = R.style.DeskPanelWindowAnimation;
        WindowManager windowManager = getWindowManager();
        View view2 = this.disablePopup;
        if (view2 != null) {
            windowManager.addView(view2, layoutParams);
        } else {
            k.Z("disablePopup");
            throw null;
        }
    }

    private final void setUpDialogForDex() {
        View viewInflate = getHoneyPot().getLayoutInflater().inflate(R.layout.disable_app_confirm_dialog, (ViewGroup) null);
        viewInflate.setBackgroundColor(0);
        this.disablePopup = viewInflate;
        Context context = getContext();
        PopupAnchorInfo itemInfo = getItemInfo();
        View view = this.disablePopup;
        if (view == null) {
            k.Z("disablePopup");
            throw null;
        }
        DisableAppConfirmDialogForDex disableAppConfirmDialogForDex = new DisableAppConfirmDialogForDex(context, itemInfo, view, getWindowManager());
        View view2 = this.disablePopup;
        if (view2 == null) {
            k.Z("disablePopup");
            throw null;
        }
        view2.setOnTouchListener(this);
        View view3 = this.disablePopup;
        if (view3 == null) {
            k.Z("disablePopup");
            throw null;
        }
        disableAppConfirmDialogForDex.setUpViews(view3);
        setLayoutParams();
    }

    private final void showCannotDisableToast() {
        if (isEditLockMode()) {
            showEditLockPopup();
            return;
        }
        Context context = getContext();
        int i6 = R.string.quick_option_cant_disable;
        BaseItem itemInfo = getItemInfo().getItemInfo();
        k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
        showToastMessage(context, i6, String.valueOf(((IconItem) itemInfo).getLabel().getValue()));
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption
    public boolean isDisableOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        return !popupAnchorInfo.isAppListItem() && isEditLockMode();
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        setSaLoggingDetail("4");
        super.onClick(view);
        getClose().mo181invoke();
        if (isDisableOption(getItemInfo())) {
            showCannotDisableToast();
        } else if (getItemInfo().isDockedTaskBarChild()) {
            disableAppFromTaskBar();
        } else {
            disableApp();
        }
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        if (numValueOf == null || numValueOf.intValue() != 4) {
            return false;
        }
        removePopupFromWindowManager();
        return true;
    }

    private Disable(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot) {
        super(R.drawable.quick_option_ic_disable, R.string.quick_option_disable, popupAnchorInfo, context, honeyPot);
    }
}
