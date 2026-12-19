package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.CoroutineScope;
import u4.o0;

/* JADX INFO: loaded from: classes2.dex */
public final class GlobalOptionView {
    private final float ALPHA_GLOBAL_ICON_DIMMED;
    private final um.a close;
    private final Context context;
    private final DisableCandidateAppCache disableCandidateAppCache;
    private GlobalOption folderOption;
    private ViewGroup globalOptionContainer;
    private List<? extends GlobalOption> globalOptions;
    private final HoneyPot honeyPot;
    private final HoneySharedData honeySharedData;
    private final QuickOptionPopup popup;
    private final CoroutineScope scope;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.GlobalOptionView$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.c {
        public AnonymousClass1() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(GlobalOption.Factory factory) {
            return Boolean.valueOf(factory.isSupported(GlobalOptionView.this.context, GlobalOptionView.this.popup.getOriginalItemInfo(), GlobalOptionView.this.disableCandidateAppCache, GlobalOptionView.this.honeyPot.getHoneySpaceInfo()));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.GlobalOptionView$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements um.c {
        public AnonymousClass2() {
            super(1);
        }

        @Override // um.c
        public final GlobalOption invoke(GlobalOption.Factory factory) {
            GlobalOption option = factory.getOption(GlobalOptionView.this.context, GlobalOptionView.this.popup.getOriginalItemView(), GlobalOptionView.this.popup.getOriginalItemInfo(), GlobalOptionView.this.honeyPot, GlobalOptionView.this.honeySharedData, GlobalOptionView.this.scope);
            option.setClose(GlobalOptionView.this.close);
            return option;
        }
    }

    public GlobalOptionView(Context context, QuickOptionPopup quickOptionPopup, HoneyPot honeyPot, um.a aVar, DisableCandidateAppCache disableCandidateAppCache, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
        gi.k.m(context, "context");
        gi.k.m(quickOptionPopup, "popup");
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(aVar, "close");
        gi.k.m(disableCandidateAppCache, "disableCandidateAppCache");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(coroutineScope, "scope");
        this.context = context;
        this.popup = quickOptionPopup;
        this.honeyPot = honeyPot;
        this.close = aVar;
        this.disableCandidateAppCache = disableCandidateAppCache;
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
        this.ALPHA_GLOBAL_ICON_DIMMED = 0.45f;
        Object objCollect = getSupportedGlobalOptions().filter(new o0(29, new AnonymousClass1())).map(new c(0, new AnonymousClass2())).collect(Collectors.toList());
        gi.k.l(objCollect, "getSupportedGlobalOption…lect(Collectors.toList())");
        this.globalOptions = (List) objCollect;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean _init_$lambda$0(um.c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final GlobalOption _init_$lambda$1(um.c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return (GlobalOption) cVar.invoke(obj);
    }

    private final void addAppInfoButton(ViewGroup viewGroup, PopupAnchorInfo popupAnchorInfo) {
        ImageView imageViewInitSideButton = initSideButton(viewGroup);
        GlobalOption option = GlobalOptionAppInfo.Companion.getGLOBAL_OPTION_APP_INFO().getOption(this.context, null, popupAnchorInfo, this.honeyPot, this.honeySharedData, this.scope);
        option.setClose(this.close);
        option.setIconAndLabel(imageViewInitSideButton, null);
        imageViewInitSideButton.setContentDescription(viewGroup.getResources().getString(option.getLabelResId()));
        imageViewInitSideButton.setTooltipText(viewGroup.getResources().getString(option.getLabelResId()));
        imageViewInitSideButton.setOnClickListener(option);
    }

    private final void addEditFolderNameButton(ViewGroup viewGroup, PopupAnchorInfo popupAnchorInfo) {
        ImageView imageViewInitSideButton = initSideButton(viewGroup);
        this.folderOption = EditFolderName.Companion.getEDIT_FOLDER_NAME().getOption(this.context, null, popupAnchorInfo, this.honeyPot, this.honeySharedData, this.scope);
        getFolderOption().setIconAndLabel(imageViewInitSideButton, null);
        imageViewInitSideButton.setContentDescription(viewGroup.getResources().getString(getFolderOption().getLabelResId()));
        imageViewInitSideButton.setTooltipText(viewGroup.getResources().getString(getFolderOption().getLabelResId()));
        imageViewInitSideButton.setOnClickListener(getFolderOption());
    }

    private final Stream<GlobalOption.Factory> getSupportedGlobalOptions() {
        Stream<GlobalOption.Factory> streamOf = Stream.of((Object[]) new GlobalOption.Factory[]{SelectItems.Companion.getSELECT_ITEMS(), LocatedApp.Companion.getLOCATED_APP(), GameLauncherLocatedApp.Companion.getGAME_LAUNCHER_LOCATED_APP(), CreateStackedWidget.Companion.getCREATE_STACKED_WIDGET(), EditStackedWidget.Companion.getEDIT_STACKED_WIDGET(), RemoveFromHome.Companion.getREMOVE_FROM_HOME(), AddToHome.Companion.getADD_TO_HOME(), Uninstall.Companion.getUNINSTALL(), Disable.Companion.getDISABLE(), FolderLock.Companion.getFOLDER_LOCK(), FolderUnlock.Companion.getFOLDER_UNLOCK(), DeleteFolder.Companion.getDELETE_FOLDER(), RemoveFromApp.Companion.getREMOVE_FROM_APP(), WidgetSetting.Companion.getWIDGET_SETTING(), StackedWidgetSetting.Companion.getSTACKED_WIDGET_SETTING(), Widget.Companion.getWIDGET()});
        gi.k.l(streamOf, "of(\n            SELECT_I…         WIDGET\n        )");
        return streamOf;
    }

    private final ImageView initSideButton(ViewGroup viewGroup) {
        View viewFindViewById = viewGroup.findViewById(R.id.quickoption_side_button);
        gi.k.l(viewFindViewById, "titleView.findViewById(R….quickoption_side_button)");
        ImageView imageView = (ImageView) viewFindViewById;
        imageView.setVisibility(0);
        QuickOptionLayoutInfo companion = QuickOptionLayoutInfo.Companion.getInstance(this.context);
        ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
        gi.k.l(layoutParams, "sideButton.layoutParams");
        layoutParams.width = companion.getTitleInfo$uicommon_release().getAppInfoContainerWidth();
        layoutParams.height = companion.getTitleInfo$uicommon_release().getAppInfoContainerHeight();
        return imageView;
    }

    private final void initializeGlobalOption(ViewGroup viewGroup, GlobalOption globalOption, PopupAnchorInfo popupAnchorInfo) {
        View viewInflateAndAdd = this.popup.inflateAndAdd(R.layout.global_option_item, viewGroup);
        viewInflateAndAdd.setTag(globalOption);
        viewInflateAndAdd.setOnClickListener(globalOption);
        View viewFindViewById = viewInflateAndAdd.findViewById(R.id.global_option_icon);
        gi.k.l(viewFindViewById, "view.findViewById(R.id.global_option_icon)");
        ImageView imageView = (ImageView) viewFindViewById;
        updateIconLayout(imageView);
        View viewFindViewById2 = viewInflateAndAdd.findViewById(R.id.global_option_label);
        gi.k.l(viewFindViewById2, "view.findViewById(R.id.global_option_label)");
        TextView textView = (TextView) viewFindViewById2;
        viewInflateAndAdd.setContentDescription(viewGroup.getResources().getString(globalOption.getLabelResId()) + ", " + viewGroup.getResources().getString(R.string.accessibility_button));
        textView.setTextSize(0, QuickOptionLayoutInfo.Companion.getInstance(this.context).getGlobalOptionInfo$uicommon_release().getTextSize());
        globalOption.setIconAndLabel(imageView, textView);
        if (globalOption.isDisableOption(popupAnchorInfo)) {
            imageView.setAlpha(this.ALPHA_GLOBAL_ICON_DIMMED);
            textView.setAlpha(this.ALPHA_GLOBAL_ICON_DIMMED);
        }
    }

    private final boolean isAppInfoSupported(PopupAnchorInfo popupAnchorInfo) {
        return GlobalOption.Factory.DefaultImpls.isSupported$default(GlobalOptionAppInfo.Companion.getGLOBAL_OPTION_APP_INFO(), this.context, popupAnchorInfo, this.disableCandidateAppCache, null, 8, null);
    }

    private final boolean isFolderEditSupported(PopupAnchorInfo popupAnchorInfo) {
        return GlobalOption.Factory.DefaultImpls.isSupported$default(EditFolderName.Companion.getEDIT_FOLDER_NAME(), this.context, popupAnchorInfo, this.disableCandidateAppCache, null, 8, null);
    }

    private final void updateGlobalOptionLayoutSize() {
        if (ModelFeature.Companion.isTabletModel()) {
            return;
        }
        ViewGroup viewGroup = this.globalOptionContainer;
        if (viewGroup == null) {
            gi.k.Z("globalOptionContainer");
            throw null;
        }
        viewGroup.getLayoutParams().height = QuickOptionLayoutInfo.Companion.getInstance(this.context).getGlobalOptionInfo$uicommon_release().getHeight();
    }

    private final void updateIconLayout(ImageView imageView) {
        if (ModelFeature.Companion.isTabletModel()) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
        gi.k.l(layoutParams, "globalOptionIcon.layoutParams");
        int iconSize = QuickOptionLayoutInfo.Companion.getInstance(this.context).getGlobalOptionInfo$uicommon_release().getIconSize();
        layoutParams.width = iconSize;
        layoutParams.height = iconSize;
    }

    public final void addSideButton(ViewGroup viewGroup, PopupAnchorInfo popupAnchorInfo) {
        gi.k.m(viewGroup, "titleView");
        gi.k.m(popupAnchorInfo, "itemInfo");
        if (isAppInfoSupported(popupAnchorInfo)) {
            addAppInfoButton(viewGroup, popupAnchorInfo);
        } else if (isFolderEditSupported(popupAnchorInfo)) {
            addEditFolderNameButton(viewGroup, popupAnchorInfo);
        }
    }

    public final GlobalOption getFolderOption() {
        GlobalOption globalOption = this.folderOption;
        if (globalOption != null) {
            return globalOption;
        }
        gi.k.Z("folderOption");
        throw null;
    }

    public final int getGlobalOptionCount() {
        return this.globalOptions.size();
    }

    public final void setupGlobalOptionContainer(PopupAnchorInfo popupAnchorInfo) {
        gi.k.m(popupAnchorInfo, "originalItemInfo");
        View viewFindViewById = this.popup.findViewById(R.id.quickoption_container);
        gi.k.l(viewFindViewById, "popup.findViewById(R.id.quickoption_container)");
        ViewGroup viewGroup = (ViewGroup) viewFindViewById;
        if (!this.globalOptions.isEmpty()) {
            this.globalOptionContainer = (ViewGroup) this.popup.inflateAndAdd(R.layout.global_option_container, viewGroup);
            for (GlobalOption globalOption : this.globalOptions) {
                ViewGroup viewGroup2 = this.globalOptionContainer;
                if (viewGroup2 == null) {
                    gi.k.Z("globalOptionContainer");
                    throw null;
                }
                initializeGlobalOption(viewGroup2, globalOption, popupAnchorInfo);
            }
            ViewGroup viewGroup3 = this.globalOptionContainer;
            if (viewGroup3 == null) {
                gi.k.Z("globalOptionContainer");
                throw null;
            }
            if (viewGroup3.getChildAt(0) != null) {
                ViewGroup viewGroup4 = this.globalOptionContainer;
                if (viewGroup4 == null) {
                    gi.k.Z("globalOptionContainer");
                    throw null;
                }
                viewGroup4.getChildAt(0).requestFocus();
            }
            updateGlobalOptionLayoutSize();
        }
    }
}
