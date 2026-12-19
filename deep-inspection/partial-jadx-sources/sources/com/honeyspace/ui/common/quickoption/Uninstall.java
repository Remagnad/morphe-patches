package com.honeyspace.ui.common.quickoption;

import android.content.ComponentName;
import android.content.Context;
import android.os.UserHandle;
import android.provider.Settings;
import android.view.View;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.common.DualAppUtils;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.util.PopupAnchorInfoUtils;
import gi.k;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class Uninstall extends GlobalOption {
    private static final String SA_LOGGING_DETAIL_VALUE = "3";
    private static final String SHOP_DEMO = "shopdemo";
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory UNINSTALL = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.Uninstall$Companion$UNINSTALL$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new Uninstall(context, popupAnchorInfo, honeyPot, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            if (Uninstall.Companion.isShopDemo(context) || !(popupAnchorInfo.getItemInfo() instanceof AppItem)) {
                return false;
            }
            if ((!popupAnchorInfo.isMainLauncherApp() && !popupAnchorInfo.isGameLauncherApp()) || popupAnchorInfo.isRunningTaskChild()) {
                return false;
            }
            PopupAnchorInfoUtils popupAnchorInfoUtils = PopupAnchorInfoUtils.INSTANCE;
            ComponentName componentName$default = PopupAnchorInfoUtils.getComponentName$default(popupAnchorInfoUtils, popupAnchorInfo, false, 2, null);
            UserHandle userHandle$default = PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils, popupAnchorInfo, false, 2, null);
            if (userHandle$default == null) {
                return false;
            }
            String packageName = componentName$default.getPackageName();
            k.l(packageName, "componentName.packageName");
            return disableCandidateAppCache.canUninstall(context, packageName, userHandle$default);
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getUNINSTALL() {
            return Uninstall.UNINSTALL;
        }

        public final boolean isShopDemo(Context context) {
            k.m(context, "context");
            return Settings.Secure.getInt(context.getContentResolver(), "shopdemo", 0) == 1;
        }
    }

    public /* synthetic */ Uninstall(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, f fVar) {
        this(context, popupAnchorInfo, honeyPot);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption
    public boolean isDisableOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        return isEditLockMode() && !popupAnchorInfo.isAppListItem();
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x005d, code lost:
    
        if (r5.hasDualApp(r4, r6) != false) goto L12;
     */
    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void onClick(View view) {
        k.m(view, "view");
        setSaLoggingDetail("3");
        super.onClick(view);
        getClose().mo181invoke();
        PopupAnchorInfoUtils popupAnchorInfoUtils = PopupAnchorInfoUtils.INSTANCE;
        ComponentName componentName$default = PopupAnchorInfoUtils.getComponentName$default(popupAnchorInfoUtils, getItemInfo(), false, 2, null);
        UserHandle userHandle$default = PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils, getItemInfo(), false, 2, null);
        if (isDisableOption(getItemInfo())) {
            showEditLockPopup();
            return;
        }
        DualAppUtils dualAppUtils = DualAppUtils.INSTANCE;
        if (dualAppUtils.supportDualApp(getContext())) {
            String packageName = componentName$default.getPackageName();
            k.l(packageName, "componentName.packageName");
            if (!dualAppUtils.isDualApp(userHandle$default, packageName)) {
                String packageName2 = componentName$default.getPackageName();
                k.l(packageName2, "componentName.packageName");
            }
            Context context = getContext();
            String packageName3 = componentName$default.getPackageName();
            k.l(packageName3, "componentName.packageName");
            dualAppUtils.uninstallOrDisableDualApp(context, packageName3, userHandle$default);
            return;
        }
        PackageUtils.INSTANCE.startUninstallActivity(getContext(), componentName$default, PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils, getItemInfo(), false, 2, null));
    }

    private Uninstall(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot) {
        super(R.drawable.quick_option_ic_uninstall, R.string.quick_option_uninstall, popupAnchorInfo, context, honeyPot);
    }
}
