package com.honeyspace.ui.common;

import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import cn.n;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.MultiSelectModel;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.LayoutStyle;
import com.honeyspace.ui.common.util.DisableAppConfirmationDialog;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.PackageUtils;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.k;
import u4.o0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class MultiSelectPanel implements MultiSelectModel, LogTag {
    public static final Companion Companion = new Companion(null);
    public static final float DISABLED_BUTTON_ALPHA = 0.4f;
    public static final float ENABLED_BUTTON_ALPHA = 1.0f;
    public static final int INVALID_ID = -1;
    private final MutableLiveData<Boolean> _createFolderButtonEnabled;
    private final MutableLiveData<Float> _multiSelectPanelProgress;
    private final MutableLiveData<Boolean> _uninstallButtonEnabled;
    private final MutableLiveData<String> _uninstallButtonName;
    private boolean allOpenFolderItemSelected;
    private boolean canClickButton;
    private final ArrayList<IconItem> cannotDisableItems;
    private final Context context;
    private final LiveData<Boolean> createFolderButtonEnabled;
    private final DisableCandidateAppCache disableCandidateAppCache;
    private boolean isCannotDisableItems;
    private final boolean isDarkMode;
    private boolean isDexDockedFolder;
    private final boolean isTablet;
    private LayoutStyle layoutStyle;
    private final LiveData<Float> multiSelectPanelProgress;
    private int openFolderId;
    private final ArrayList<AppItem> pendingUninstallItems;
    private RemoveReason removeReason;
    private final mm.d saLogging$delegate;
    private final ArrayList<BaseItem> selectedItems;
    private final HashMap<Integer, DragType> selectedItemsFromType;
    private final ArrayList<IconView> selectedViews;
    private final String tag;
    private Toast toast;
    private final LiveData<Boolean> uninstallButtonEnabled;
    private final LiveData<String> uninstallButtonName;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    public enum RemoveReason {
        BACK_KEY("1"),
        HOME_KEY("2"),
        OTHERS("3");

        private final String logDetail;

        RemoveReason(String str) {
            this.logDetail = str;
        }

        public final String getLogDetail() {
            return this.logDetail;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.MultiSelectPanel$removeItem$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.c {
        final /* synthetic */ BaseItem $item;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(BaseItem baseItem) {
            super(1);
            this.$item = baseItem;
        }

        @Override // um.c
        public final Boolean invoke(BaseItem baseItem) {
            gi.k.m(baseItem, "it");
            return Boolean.valueOf(baseItem.getId() == this.$item.getId());
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.MultiSelectPanel$removeItem$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements um.c {
        final /* synthetic */ BaseItem $item;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(BaseItem baseItem) {
            super(1);
            this.$item = baseItem;
        }

        @Override // um.c
        public final Boolean invoke(IconView iconView) {
            gi.k.m(iconView, "it");
            return Boolean.valueOf(iconView.getItemId() == this.$item.getId());
        }
    }

    public MultiSelectPanel(Context context, DisableCandidateAppCache disableCandidateAppCache) {
        gi.k.m(context, "context");
        gi.k.m(disableCandidateAppCache, "disableCandidateAppCache");
        this.context = context;
        this.disableCandidateAppCache = disableCandidateAppCache;
        this.tag = "MultiSelectPanel";
        this.isTablet = ModelFeature.Companion.isTabletModel();
        this.selectedItems = new ArrayList<>();
        this.selectedItemsFromType = new HashMap<>();
        this.selectedViews = new ArrayList<>();
        MutableLiveData<Float> mutableLiveData = new MutableLiveData<>(Float.valueOf(0.0f));
        this._multiSelectPanelProgress = mutableLiveData;
        this.multiSelectPanelProgress = mutableLiveData;
        MutableLiveData<String> mutableLiveData2 = new MutableLiveData<>(context.getString(R.string.multi_select_disable));
        this._uninstallButtonName = mutableLiveData2;
        this.uninstallButtonName = mutableLiveData2;
        Boolean bool = Boolean.FALSE;
        MutableLiveData<Boolean> mutableLiveData3 = new MutableLiveData<>(bool);
        this._uninstallButtonEnabled = mutableLiveData3;
        this.uninstallButtonEnabled = mutableLiveData3;
        MutableLiveData<Boolean> mutableLiveData4 = new MutableLiveData<>(bool);
        this._createFolderButtonEnabled = mutableLiveData4;
        this.createFolderButtonEnabled = mutableLiveData4;
        this.pendingUninstallItems = new ArrayList<>();
        this.cannotDisableItems = new ArrayList<>();
        this.openFolderId = -1;
        this.isDarkMode = (context.getResources().getConfiguration().uiMode & 48) == 32;
        this.canClickButton = true;
        this.saLogging$delegate = gi.k.G(new MultiSelectPanel$saLogging$2(this));
        this.removeReason = RemoveReason.OTHERS;
        updateLayoutStyle();
    }

    public static /* synthetic */ void addItem$default(MultiSelectPanel multiSelectPanel, BaseItem baseItem, IconView iconView, DragType dragType, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: addItem");
        }
        if ((i6 & 2) != 0) {
            iconView = null;
        }
        if ((i6 & 4) != 0) {
            dragType = null;
        }
        multiSelectPanel.addItem(baseItem, iconView, dragType);
    }

    private final boolean canBeDisabled(BaseItem baseItem) {
        if (baseItem instanceof AppItem) {
            AppItem appItem = (AppItem) baseItem;
            if (this.disableCandidateAppCache.canDisable(this.context, appItem.getComponent().getPackageName(), appItem.getComponent().getUser())) {
                return true;
            }
        }
        return false;
    }

    private final boolean canUninstall(BaseItem baseItem) {
        if (baseItem instanceof AppItem) {
            AppItem appItem = (AppItem) baseItem;
            if (this.disableCandidateAppCache.canUninstall(this.context, appItem.getComponent().getPackageName(), appItem.getComponent().getUser())) {
                return true;
            }
        }
        return false;
    }

    private final String getCannotDisableItemsText(List<? extends IconItem> list) {
        if (list.isEmpty()) {
            return "";
        }
        CharSequence string = ((list.get(0) instanceof FolderItem) && gi.k.d(list.get(0).getLabel().getValue(), "")) ? this.context.getString(R.string.folder) : list.get(0).getLabel().getValue();
        if (list.size() == 1) {
            String string2 = this.context.getString(R.string.multi_select_disable_app_notice_one);
            gi.k.l(string2, "context.getString(R.stri…t_disable_app_notice_one)");
            String str = String.format(string2, Arrays.copyOf(new Object[]{string}, 1));
            gi.k.l(str, "format(format, *args)");
            return str;
        }
        String string3 = this.context.getString(R.string.multi_select_disable_app_notice_other);
        gi.k.l(string3, "context.getString(R.stri…disable_app_notice_other)");
        String str2 = String.format(string3, Arrays.copyOf(new Object[]{string, Integer.valueOf(list.size() - 1)}, 2));
        gi.k.l(str2, "format(format, *args)");
        return str2;
    }

    private final boolean getHasCanBeDisabledItem() {
        ArrayList<BaseItem> selectedItems = getSelectedItems();
        if ((selectedItems instanceof Collection) && selectedItems.isEmpty()) {
            return false;
        }
        Iterator<T> it = selectedItems.iterator();
        while (it.hasNext()) {
            if (canBeDisabled((BaseItem) it.next())) {
                return true;
            }
        }
        return false;
    }

    private final boolean getHasFolderItem() {
        ArrayList<BaseItem> selectedItems = getSelectedItems();
        if ((selectedItems instanceof Collection) && selectedItems.isEmpty()) {
            return false;
        }
        Iterator<T> it = selectedItems.iterator();
        while (it.hasNext()) {
            if (((BaseItem) it.next()) instanceof FolderItem) {
                return true;
            }
        }
        return false;
    }

    private final boolean getHasUninstallableItem() {
        ArrayList<BaseItem> selectedItems = getSelectedItems();
        if ((selectedItems instanceof Collection) && selectedItems.isEmpty()) {
            return false;
        }
        Iterator<T> it = selectedItems.iterator();
        while (it.hasNext()) {
            if (canUninstall((BaseItem) it.next())) {
                return true;
            }
        }
        return false;
    }

    private final Drawable getMultiSelectDrawable() {
        if (isDarkFont()) {
            return this.context.getDrawable(R.drawable.multi_select_panel_whitebg);
        }
        if (this.isDarkMode) {
            return this.context.getDrawable(R.drawable.multi_select_panel_darkmode_bg);
        }
        return isHomeStyle() ? this.context.getDrawable(R.drawable.multi_select_panel_home_bg) : this.context.getDrawable(R.drawable.multi_select_panel_bg);
    }

    private final Drawable getMultiSelectDrawableTablet() {
        if (isDarkFont()) {
            return this.context.getDrawable(R.drawable.multi_select_panel_whitebg_tablet);
        }
        if (this.isDarkMode) {
            return this.context.getDrawable(R.drawable.multi_select_panel_darkmode_bg_tablet);
        }
        return isHomeStyle() ? this.context.getDrawable(R.drawable.multi_select_panel_home_bg_tablet) : this.context.getDrawable(R.drawable.multi_select_panel_bg_tablet);
    }

    private final float hideWithProgress(float f10) {
        return 1.0f - showWithProgress(f10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeItem$lambda$5(um.c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeItem$lambda$6(um.c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void runPendingUninstall$lambda$12(MultiSelectPanel multiSelectPanel) {
        gi.k.m(multiSelectPanel, "this$0");
        multiSelectPanel.showToast(multiSelectPanel.getCannotDisableItemsText(multiSelectPanel.cannotDisableItems));
    }

    private final float showWithProgress(float f10) {
        return f10 * 1.0f;
    }

    private final void updateButtonStatus() {
        updateFolderButtonStatus();
        updateUninstallButtonStatus();
        updateRemoveButtonStatus();
    }

    private final void updateFolderButtonStatus() {
        this._createFolderButtonEnabled.setValue(Boolean.valueOf(getSelectedItems().size() >= 2 && !getHasFolderItem()));
    }

    private final void updateUninstallButtonStatus() {
        if (getHasUninstallableItem()) {
            this._uninstallButtonName.setValue(this.context.getString(R.string.multi_select_uninstall));
            this._uninstallButtonEnabled.setValue(Boolean.TRUE);
        } else if (getHasCanBeDisabledItem()) {
            this._uninstallButtonName.setValue(this.context.getString(R.string.multi_select_disable));
            this._uninstallButtonEnabled.setValue(Boolean.TRUE);
        } else {
            if (!getSelectedItems().isEmpty()) {
                this._uninstallButtonName.setValue(this.context.getString(R.string.multi_select_disable));
            }
            this._uninstallButtonEnabled.setValue(Boolean.FALSE);
        }
    }

    @Override // com.honeyspace.sdk.MultiSelectModel
    public void addItem(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        addItem(baseItem, null, null);
    }

    public final void addItemView(IconView iconView) {
        Object next;
        gi.k.m(iconView, "selectItemView");
        Iterator<T> it = this.selectedViews.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((IconView) next).getItemId() == iconView.getItemId()));
        if (next == null) {
            this.selectedViews.add(iconView);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0012  */
    public final void allOpenFolderItemSelected(boolean z2) {
        boolean z3;
        this.allOpenFolderItemSelected = z2;
        MutableLiveData<Boolean> mutableLiveData = this._createFolderButtonEnabled;
        if (!z2) {
            z3 = getSelectedItems().size() > 1;
        }
        mutableLiveData.setValue(Boolean.valueOf(z3));
    }

    public final void changeSelectStateProgress(HoneyState honeyState, HoneyState honeyState2, float f10) {
        gi.k.m(honeyState, "currentHoneyState");
        gi.k.m(honeyState2, "changedState");
        if (honeyState2 instanceof SelectMode) {
            this._multiSelectPanelProgress.setValue(Float.valueOf(showWithProgress(f10)));
        } else if (honeyState instanceof SelectMode) {
            this._multiSelectPanelProgress.setValue(Float.valueOf(hideWithProgress(f10)));
        }
    }

    public final void changeSelectStateStart() {
        this.openFolderId = -1;
        this.allOpenFolderItemSelected = false;
        this.canClickButton = true;
    }

    public final void clearItemView() {
        this.selectedViews.clear();
    }

    public abstract void createFolder();

    public final void destroy() {
        getSelectedItems().clear();
        this.selectedViews.clear();
        this.selectedItemsFromType.clear();
        SALogging.insertEventLog$default(getSaLogging(), this.context, getScreenIdForLogging(), SALogging.Constants.Event.MULTISELECT_CANCEL, 0L, this.removeReason.getLogDetail(), null, 40, null);
        this.removeReason = RemoveReason.OTHERS;
    }

    public final Drawable getBackgroundDrawable() {
        return this.isTablet ? getMultiSelectDrawableTablet() : getMultiSelectDrawable();
    }

    public final Drawable getBlurShape() {
        return this.isTablet ? this.context.getDrawable(R.drawable.multi_select_panel_blur_shape_tablet) : this.context.getDrawable(R.drawable.multi_select_panel_blur_shape);
    }

    public final boolean getCanClickButton() {
        return this.canClickButton;
    }

    public final LiveData<Boolean> getCreateFolderButtonEnabled() {
        return this.createFolderButtonEnabled;
    }

    public final IconView getItemView(BaseItem baseItem) {
        Object next;
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        Iterator<T> it = this.selectedViews.iterator();
        while (it.hasNext()) {
            next = it.next();
            if (((IconView) next).getItemId() == baseItem.getId()) {
                return (IconView) next;
            }
        }
        next = null;
        return (IconView) next;
    }

    public final LayoutStyle getLayoutStyle() {
        LayoutStyle layoutStyle = this.layoutStyle;
        if (layoutStyle != null) {
            return layoutStyle;
        }
        gi.k.Z("layoutStyle");
        throw null;
    }

    public final LiveData<Float> getMultiSelectPanelProgress() {
        return this.multiSelectPanelProgress;
    }

    public final int getOpenFolderId() {
        return this.openFolderId;
    }

    public abstract LiveData<Boolean> getRemoveButtonEnabled();

    public final RemoveReason getRemoveReason() {
        return this.removeReason;
    }

    public abstract Integer getRemoveShow();

    public final SALogging getSaLogging() {
        return (SALogging) this.saLogging$delegate.getValue();
    }

    public abstract String getScreenIdForLogging();

    public final int getSelectedItemCount() {
        return getSelectedItems().size();
    }

    public final HashMap<Integer, DragType> getSelectedItemsFromType() {
        return this.selectedItemsFromType;
    }

    public final ArrayList<IconView> getSelectedViews() {
        return this.selectedViews;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final LiveData<Boolean> getUninstallButtonEnabled() {
        return this.uninstallButtonEnabled;
    }

    public final LiveData<String> getUninstallButtonName() {
        return this.uninstallButtonName;
    }

    public abstract boolean isDarkFont();

    public final boolean isDarkMode() {
        return this.isDarkMode;
    }

    public final boolean isDexDockedFolder() {
        return this.isDexDockedFolder;
    }

    public abstract boolean isHomeStyle();

    public final boolean isTablet() {
        return this.isTablet;
    }

    public final void onCreateFolderButtonClick() {
        LogTagBuildersKt.info(this, "onCreateFolderButtonClick " + this.canClickButton);
        if (this.canClickButton) {
            SALogging.insertEventLog$default(getSaLogging(), this.context, getScreenIdForLogging(), SALogging.Constants.Event.MULTISELECT_CREATE_FOLDER, getSelectedItems().size(), null, null, 48, null);
            if (this.allOpenFolderItemSelected) {
                String string = this.context.getResources().getString(R.string.multi_select_create_folder_all_folder_items_notice);
                gi.k.l(string, "context.resources.getStr…_notice\n                )");
                showToast(string);
            } else if (getHasFolderItem()) {
                String string2 = this.context.getResources().getString(R.string.multi_select_create_folder_select_folder_notice);
                gi.k.l(string2, "context.resources.getStr…_notice\n                )");
                showToast(string2);
            } else if (getSelectedItems().size() >= 2) {
                this.canClickButton = false;
                createFolder();
            } else {
                String string3 = this.context.getResources().getString(R.string.multi_select_create_folder_one_item_notice);
                gi.k.l(string3, "context.resources.getStr…e_folder_one_item_notice)");
                showToast(string3);
            }
        }
    }

    public void onRemoveButtonClick() {
    }

    public final void onUninstallButtonClick() {
        SALogging.insertEventLog$default(getSaLogging(), this.context, getScreenIdForLogging(), getHasUninstallableItem() ? SALogging.Constants.Event.MULTISELECT_UNINSTALL : SALogging.Constants.Event.MULTISELECT_DISABLE, getSelectedItems().size(), null, null, 48, null);
        if (getSelectedItems().isEmpty()) {
            return;
        }
        ArrayList<AppItem> arrayList = this.pendingUninstallItems;
        ArrayList<BaseItem> selectedItems = getSelectedItems();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : selectedItems) {
            if (obj instanceof AppItem) {
                arrayList2.add(obj);
            }
        }
        ArrayList arrayList3 = new ArrayList();
        Iterator it = arrayList2.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            AppItem appItem = (AppItem) next;
            if (canUninstall(appItem) || canBeDisabled(appItem)) {
                arrayList3.add(next);
            }
        }
        arrayList.addAll(arrayList3);
        this.cannotDisableItems.clear();
        ArrayList<IconItem> arrayList4 = this.cannotDisableItems;
        ArrayList<BaseItem> selectedItems2 = getSelectedItems();
        ArrayList<BaseItem> arrayList5 = new ArrayList();
        for (Object obj2 : selectedItems2) {
            BaseItem baseItem = (BaseItem) obj2;
            boolean z2 = baseItem instanceof AppItem;
            if (!(!z2 || canUninstall(baseItem) || canBeDisabled(baseItem)) || (!z2 && (baseItem instanceof IconItem))) {
                arrayList5.add(obj2);
            }
        }
        ArrayList arrayList6 = new ArrayList(n.u0(arrayList5, 10));
        for (BaseItem baseItem2 : arrayList5) {
            gi.k.k(baseItem2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
            arrayList6.add((IconItem) baseItem2);
        }
        arrayList4.addAll(arrayList6);
        if (this.pendingUninstallItems.isEmpty() && (!this.cannotDisableItems.isEmpty())) {
            showToast(getCannotDisableItemsText(this.cannotDisableItems));
        } else {
            uninstall();
        }
    }

    @Override // com.honeyspace.sdk.MultiSelectModel
    public void removeItem(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        getSelectedItems().removeIf(new o0(23, new AnonymousClass1(baseItem)));
        this.selectedViews.removeIf(new o0(24, new AnonymousClass2(baseItem)));
        this.selectedItemsFromType.remove(Integer.valueOf(baseItem.getId()));
        updateButtonStatus();
    }

    public final void runPendingUninstall() {
        final int i6 = 0;
        final int i10 = 1;
        if (this.pendingUninstallItems.isEmpty()) {
            if (this.isCannotDisableItems && (!this.cannotDisableItems.isEmpty())) {
                new Handler(Looper.getMainLooper()).post(new Runnable(this) { // from class: com.honeyspace.ui.common.g

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ MultiSelectPanel f6522h;

                    {
                        this.f6522h = this;
                    }

                    @Override // java.lang.Runnable
                    public final void run() {
                        int i11 = i6;
                        MultiSelectPanel multiSelectPanel = this.f6522h;
                        switch (i11) {
                            case 0:
                                MultiSelectPanel.runPendingUninstall$lambda$12(multiSelectPanel);
                                break;
                            default:
                                multiSelectPanel.runPendingUninstall();
                                break;
                        }
                    }
                });
                this.isCannotDisableItems = false;
                return;
            }
            return;
        }
        AppItem appItemRemove = this.pendingUninstallItems.remove(0);
        if (this.pendingUninstallItems.isEmpty() && (!this.cannotDisableItems.isEmpty())) {
            this.isCannotDisableItems = true;
        }
        gi.k.l(appItemRemove, "it");
        if (canUninstall(appItemRemove)) {
            LogTagBuildersKt.info(this, "uninstall " + appItemRemove.getComponent().getPackageName());
            DualAppUtils dualAppUtils = DualAppUtils.INSTANCE;
            if (!dualAppUtils.supportDualApp(this.context) || (!dualAppUtils.isDualApp(appItemRemove.getComponent().getUser(), appItemRemove.getComponent().getPackageName()) && !dualAppUtils.hasDualApp(appItemRemove.getComponent().getUser(), appItemRemove.getComponent().getPackageName()))) {
                PackageUtils.INSTANCE.startUninstallActivity(this.context, appItemRemove.getComponent().getComponentName(), appItemRemove.getComponent().getUser());
                return;
            }
            dualAppUtils.uninstallOrDisableDualApp(this.context, appItemRemove.getComponent().getPackageName(), appItemRemove.getComponent().getUser());
        }
        if (canBeDisabled(appItemRemove)) {
            LogTagBuildersKt.info(this, "disable " + appItemRemove.getComponent().getPackageName());
            DisableAppConfirmationDialog.Companion companion = DisableAppConfirmationDialog.Companion;
            Context context = this.context;
            gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
            companion.createAndShow((Activity) context, appItemRemove.getComponent().getUser(), appItemRemove.getComponent().getPackageName(), String.valueOf(appItemRemove.getLabel().getValue()), ((Activity) this.context).getFragmentManager(), new Runnable(this) { // from class: com.honeyspace.ui.common.g

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ MultiSelectPanel f6522h;

                {
                    this.f6522h = this;
                }

                @Override // java.lang.Runnable
                public final void run() {
                    int i11 = i10;
                    MultiSelectPanel multiSelectPanel = this.f6522h;
                    switch (i11) {
                        case 0:
                            MultiSelectPanel.runPendingUninstall$lambda$12(multiSelectPanel);
                            break;
                        default:
                            multiSelectPanel.runPendingUninstall();
                            break;
                    }
                }
            });
        }
    }

    public final void setCanClickButton(boolean z2) {
        this.canClickButton = z2;
    }

    public final void setDexDockedFolder(boolean z2) {
        this.isDexDockedFolder = z2;
    }

    public final void setOpenFolderId(int i6) {
        this.openFolderId = i6;
    }

    public final void setRemoveReason(RemoveReason removeReason) {
        gi.k.m(removeReason, "<set-?>");
        this.removeReason = removeReason;
    }

    public final void showToast(String str) {
        gi.k.m(str, "text");
        Toast toast = this.toast;
        if (toast != null) {
            toast.cancel();
        }
        Toast toastMakeText = Toast.makeText(this.context, str, 0);
        toastMakeText.show();
        this.toast = toastMakeText;
    }

    public abstract void uninstall();

    public final void updateLayoutStyle() {
        this.layoutStyle = new LayoutStyle(this.context);
    }

    public void updateRemoveButtonStatus() {
    }

    public final void addItem(BaseItem baseItem, IconView iconView, DragType dragType) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        if (!getSelectedItems().contains(baseItem)) {
            getSelectedItems().add(baseItem);
            if (iconView != null) {
                this.selectedViews.add(iconView);
            }
            if (dragType != null) {
                this.selectedItemsFromType.put(Integer.valueOf(baseItem.getId()), dragType);
            }
        }
        updateButtonStatus();
    }

    @Override // com.honeyspace.sdk.MultiSelectModel
    public ArrayList<BaseItem> getSelectedItems() {
        return this.selectedItems;
    }
}
