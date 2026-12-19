package com.honeyspace.ui.common.quickoption;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.hardware.display.DisplayManager;
import android.support.v4.media.e;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.ui.window.PanelWindow;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import gi.k;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import n0.g;

/* JADX INFO: loaded from: classes2.dex */
public final class DeleteFolder extends GlobalOption implements View.OnTouchListener {
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory DELETE_FOLDER = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.DeleteFolder$Companion$DELETE_FOLDER$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new DeleteFolder(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope, null);
        }

        /* JADX WARN: Code duplicated, block: B:10:0x0024  */
        /* JADX WARN: Code duplicated, block: B:15:? A[RETURN, SYNTHETIC] */
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            if (!popupAnchorInfo.isAppListItem()) {
                if (honeySpaceInfo != null && honeySpaceInfo.isHomeOnlySpace()) {
                    if (popupAnchorInfo.isFolderItem()) {
                        return true;
                    }
                }
            } else if (popupAnchorInfo.isFolderItem()) {
                return true;
            }
            return false;
        }
    };
    private static final float LAYOUT_DIM_AMOUNT = 0.18f;
    private static final String SA_LOGGING_DETAIL_VALUE = "6";
    private View deleteFolderPopUp;
    private final HoneySharedData honeySharedData;
    private final CoroutineScope scope;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getDELETE_FOLDER() {
            return DeleteFolder.DELETE_FOLDER;
        }
    }

    public /* synthetic */ DeleteFolder(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope, f fVar) {
        this(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope);
    }

    private final void deleteFolder() {
        boolean zIsHomeOnlySpace = getHoneyPot().getHoneySpaceInfo().isHomeOnlySpace();
        if (getItemInfo().isAppListItem() || zIsHomeOnlySpace) {
            String string = zIsHomeOnlySpace ? getContext().getString(R.string.quick_option_delete_folder_home_only_alert) : getContext().getString(R.string.quick_option_delete_folder_alert);
            DeleteFolderDialog.Companion companion = DeleteFolderDialog.Companion;
            Context context = getContext();
            k.k(context, "null cannot be cast to non-null type android.app.Activity");
            k.l(string, "message");
            companion.createAndShow((Activity) context, string, new androidx.activity.b(29, this));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void deleteFolder$lambda$2(DeleteFolder deleteFolder) {
        k.m(deleteFolder, "this$0");
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK() && deleteFolder.getItemInfo().isLocked()) {
            BaseItem itemInfo = deleteFolder.getItemInfo().getItemInfo();
            k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
            ((FolderItem) itemInfo).getFolderEvent().getRemoveLockedFolder().mo181invoke();
        } else {
            BuildersKt__Builders_commonKt.launch$default(deleteFolder.scope, null, null, new DeleteFolder$deleteFolder$1$1(deleteFolder, null), 3, null);
        }
        DeleteFolderDialog.Companion.setScreenId(QuickOptionLoggerHelper.INSTANCE.getScreenIdForQuickOptions(deleteFolder.getHoneyPot()));
    }

    private final void deleteFolderForTaskbar() {
        getClose().mo181invoke();
        setUpDialog();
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
        View view = this.deleteFolderPopUp;
        if (view != null) {
            if (view == null) {
                k.Z("deleteFolderPopUp");
                throw null;
            }
            if (view.getWindowToken() != null) {
                WindowManager windowManager = getWindowManager();
                View view2 = this.deleteFolderPopUp;
                if (view2 != null) {
                    windowManager.removeView(view2);
                } else {
                    k.Z("deleteFolderPopUp");
                    throw null;
                }
            }
        }
    }

    private final void setLayoutParams() {
        View view = this.deleteFolderPopUp;
        if (view == null) {
            k.Z("deleteFolderPopUp");
            throw null;
        }
        Resources resources = view.getResources();
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-2, -2, PanelWindow.DEFAULT_TYPE, 262186, -3);
        layoutParams.y = resources.getDimensionPixelSize(R.dimen.disable_dialog_bottom_margin);
        layoutParams.dimAmount = LAYOUT_DIM_AMOUNT;
        layoutParams.gravity = 80;
        layoutParams.windowAnimations = R.style.DeskPanelWindowAnimation;
        WindowManager windowManager = getWindowManager();
        View view2 = this.deleteFolderPopUp;
        if (view2 != null) {
            windowManager.addView(view2, layoutParams);
        } else {
            k.Z("deleteFolderPopUp");
            throw null;
        }
    }

    private final void setUpDialog() {
        View viewInflate = getHoneyPot().getLayoutInflater().inflate(R.layout.delete_folder_dialog_from_taskbar, (ViewGroup) null);
        viewInflate.setBackgroundColor(0);
        this.deleteFolderPopUp = viewInflate;
        Context context = getContext();
        PopupAnchorInfo itemInfo = getItemInfo();
        HoneyPot honeyPot = getHoneyPot();
        HoneySharedData honeySharedData = this.honeySharedData;
        CoroutineScope coroutineScope = this.scope;
        View view = this.deleteFolderPopUp;
        if (view == null) {
            k.Z("deleteFolderPopUp");
            throw null;
        }
        DeleteFolderDialogFromTaskbar deleteFolderDialogFromTaskbar = new DeleteFolderDialogFromTaskbar(context, itemInfo, honeyPot, honeySharedData, coroutineScope, view, getWindowManager());
        View view2 = this.deleteFolderPopUp;
        if (view2 == null) {
            k.Z("deleteFolderPopUp");
            throw null;
        }
        view2.setOnTouchListener(this);
        View view3 = this.deleteFolderPopUp;
        if (view3 == null) {
            k.Z("deleteFolderPopUp");
            throw null;
        }
        deleteFolderDialogFromTaskbar.setUpViews(view3);
        setLayoutParams();
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption
    public boolean isDisableOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        return !popupAnchorInfo.isAppListItem() && isEditLockMode();
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        setSaLoggingDetail("6");
        super.onClick(view);
        getClose().mo181invoke();
        if (isDisableOption(getItemInfo())) {
            showEditLockPopup();
        } else if (getItemInfo().isDockedTaskBarChild()) {
            deleteFolderForTaskbar();
        } else {
            deleteFolder();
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

    private DeleteFolder(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
        super(R.drawable.quick_option_ic_remove, R.string.quick_option_delete_folder, popupAnchorInfo, context, honeyPot);
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
    }
}
