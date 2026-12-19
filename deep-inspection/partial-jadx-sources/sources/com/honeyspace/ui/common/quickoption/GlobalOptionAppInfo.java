package com.honeyspace.ui.common.quickoption;

import android.app.ActivityOptions;
import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import gi.k;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class GlobalOptionAppInfo extends GlobalOption {
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory GLOBAL_OPTION_APP_INFO = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.GlobalOptionAppInfo$Companion$GLOBAL_OPTION_APP_INFO$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new GlobalOptionAppInfo(honeySharedData, context, popupAnchorInfo, honeyPot, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            MutableLiveData<IconState> iconState;
            IconState value;
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            BaseItem itemInfo = popupAnchorInfo.getItemInfo();
            IconItem iconItem = itemInfo instanceof IconItem ? (IconItem) itemInfo : null;
            if ((iconItem == null || (iconState = iconItem.getIconState()) == null || (value = iconState.getValue()) == null || !value.isGrayOrDimState()) ? false : true) {
                return false;
            }
            return (popupAnchorInfo.isFolderItem() || popupAnchorInfo.isAppsButton() || (popupAnchorInfo.getItemInfo() instanceof PairAppsItem)) ? false : true;
        }
    };
    private static final String SA_LOGGING_DETAIL_VALUE = "5";
    private final HoneySharedData honeySharedData;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getGLOBAL_OPTION_APP_INFO() {
            return GlobalOptionAppInfo.GLOBAL_OPTION_APP_INFO;
        }
    }

    public /* synthetic */ GlobalOptionAppInfo(HoneySharedData honeySharedData, Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, f fVar) {
        this(honeySharedData, context, popupAnchorInfo, honeyPot);
    }

    private final boolean needToGoToHomeScreen(HoneySharedData honeySharedData, HoneyPot honeyPot) {
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "IsNewDex");
        return (state != null && ((Boolean) state.getValue()).booleanValue()) && (honeyPot.getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS || honeyPot.getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.FINDER);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        setSaLoggingDetail("5");
        super.onClick(view);
        getClose().mo181invoke();
        if (needToGoToHomeScreen(this.honeySharedData, getHoneyPot())) {
            getHoneyPot().getHoneyScreenManager().gotoScreen(HomeScreen.Normal.INSTANCE);
        }
        new StartActivityHelper(ContextExtensionKt.getHomeAppContext(getContext())).startDetailsActivityForInfo(getItemInfo(), new Rect(), ActivityOptions.makeBasic().toBundle());
    }

    private GlobalOptionAppInfo(HoneySharedData honeySharedData, Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot) {
        super(R.drawable.quick_option_ic_app_info, R.string.app_info_drop_target_label, popupAnchorInfo, context, honeyPot);
        this.honeySharedData = honeySharedData;
    }
}
