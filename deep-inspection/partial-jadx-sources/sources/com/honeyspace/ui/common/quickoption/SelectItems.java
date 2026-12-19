package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.View;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import gi.k;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class SelectItems extends GlobalOption {
    private static final String SA_LOGGING_DETAIL_VALUE = "1";
    private final View iconView;
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory SELECT_ITEMS = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.SelectItems$Companion$SELECT_ITEMS$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new SelectItems(context, view, popupAnchorInfo, honeyPot, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            return (popupAnchorInfo.isDockedTaskBarChild() || popupAnchorInfo.isRunningTaskChild() || popupAnchorInfo.isWidgetItem() || popupAnchorInfo.isStackedWidgetItem() || popupAnchorInfo.isSearchAppItem() || popupAnchorInfo.isAppsButton()) ? false : true;
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getSELECT_ITEMS() {
            return SelectItems.SELECT_ITEMS;
        }
    }

    public /* synthetic */ SelectItems(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, f fVar) {
        this(context, view, popupAnchorInfo, honeyPot);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption
    public boolean isDisableOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        return isEditLockMode() && !popupAnchorInfo.isAppListItem();
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        setSaLoggingDetail("1");
        super.onClick(view);
        getClose().mo181invoke();
        if (isDisableOption(getItemInfo())) {
            showEditLockPopup();
            return;
        }
        if (getHoneyPot().getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS || getHoneyPot().getHoneyScreenManager().isDexAppsPanelOpen()) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyPot().getHoneyScreenManager(), AppScreen.Select.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        } else if (getHoneyPot().getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.HOME) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyPot().getHoneyScreenManager(), HomeScreen.Select.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        }
        View view2 = this.iconView;
        if (view2 != null) {
            view2.setSoundEffectsEnabled(false);
            view2.performClick();
            view2.setSoundEffectsEnabled(true);
        }
    }

    private SelectItems(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot) {
        super(R.drawable.quick_option_ic_select, R.string.quick_option_select, popupAnchorInfo, context, honeyPot);
        this.iconView = view;
    }
}
