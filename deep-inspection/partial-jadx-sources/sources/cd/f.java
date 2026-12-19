package cd;

import android.os.UserHandle;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.WidgetItem;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements ModelItemSupplier, PopupAnchorInfo, WidgetItem {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f4535e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f4536h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f4537i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f4538j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f4539k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final UserHandle f4540l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f4541m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f4542n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f4543o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final f f4544p;

    public f(int i6, int i10, String str, int i11, int i12, UserHandle userHandle, int i13, int i14, boolean z2, int i15) {
        i14 = (i15 & 128) != 0 ? IconState.NONE.getState() : i14;
        z2 = (i15 & 256) != 0 ? false : z2;
        k.m(str, "component");
        k.m(userHandle, "user");
        this.f4535e = i6;
        this.f4536h = i10;
        this.f4537i = str;
        this.f4538j = i11;
        this.f4539k = i12;
        this.f4540l = userHandle;
        this.f4541m = i13;
        this.f4542n = i14;
        this.f4543o = z2;
        this.f4544p = this;
    }

    public final int a() {
        return this.f4541m;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int badgeCounts() {
        return PopupAnchorInfo.DefaultImpls.badgeCounts(this);
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final boolean equals(String str, UserHandle userHandle) {
        return WidgetItem.DefaultImpls.equals(this, str, userHandle);
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final int getAppWidgetId() {
        return this.f4536h;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getCellX() {
        return PopupAnchorInfo.DefaultImpls.getCellX(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getCellY() {
        return PopupAnchorInfo.DefaultImpls.getCellY(this);
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final String getComponent() {
        return this.f4537i;
    }

    @Override // com.honeyspace.sdk.source.entity.BaseItem
    public final int getId() {
        return this.f4535e;
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public final BaseItem getItem() {
        return this.f4544p;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final BaseItem getItemInfo() {
        return this.f4544p;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return PopupAnchorInfo.DefaultImpls.getLabel(this);
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final int getRestored() {
        return this.f4542n;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getShortcutId() {
        return PopupAnchorInfo.DefaultImpls.getShortcutId(this);
    }

    @Override // com.honeyspace.sdk.source.entity.SpannableItem
    public final int getSpanX() {
        return this.f4538j;
    }

    @Override // com.honeyspace.sdk.source.entity.SpannableItem
    public final int getSpanY() {
        return this.f4539k;
    }

    @Override // com.honeyspace.sdk.source.entity.WidgetItem
    public final UserHandle getUser() {
        return this.f4540l;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetId() {
        return PopupAnchorInfo.DefaultImpls.getWidgetId(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetSpanX() {
        return PopupAnchorInfo.DefaultImpls.getWidgetSpanX(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getWidgetSpanY() {
        return PopupAnchorInfo.DefaultImpls.getWidgetSpanY(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppListItem() {
        return PopupAnchorInfo.DefaultImpls.isAppListItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppOverlayWindow() {
        return PopupAnchorInfo.DefaultImpls.isAppOverlayWindow(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isApplicationItem() {
        return PopupAnchorInfo.DefaultImpls.isApplicationItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppsButton() {
        return PopupAnchorInfo.DefaultImpls.isAppsButton(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isDeepShortcutItem() {
        return PopupAnchorInfo.DefaultImpls.isDeepShortcutItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isDockedTaskBarChild() {
        return PopupAnchorInfo.DefaultImpls.isDockedTaskBarChild(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isFolderItem() {
        return PopupAnchorInfo.DefaultImpls.isFolderItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isGameLauncherApp() {
        return PopupAnchorInfo.DefaultImpls.isGameLauncherApp(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isHiddenApp() {
        return PopupAnchorInfo.DefaultImpls.isHiddenApp(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isHotseatItem() {
        return PopupAnchorInfo.DefaultImpls.isHotseatItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isItemInFolder() {
        return PopupAnchorInfo.DefaultImpls.isItemInFolder(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isLocked() {
        return PopupAnchorInfo.DefaultImpls.isLocked(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isMainLauncherApp() {
        return PopupAnchorInfo.DefaultImpls.isMainLauncherApp(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isMultiInstanceSupported() {
        return PopupAnchorInfo.DefaultImpls.isMultiInstanceSupported(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isPairAppsItem() {
        return PopupAnchorInfo.DefaultImpls.isPairAppsItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isRunningTaskChild() {
        return PopupAnchorInfo.DefaultImpls.isRunningTaskChild(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isRunningTaskItem() {
        return PopupAnchorInfo.DefaultImpls.isRunningTaskItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isSearchAppItem() {
        return PopupAnchorInfo.DefaultImpls.isSearchAppItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isStackedWidgetItem() {
        return PopupAnchorInfo.DefaultImpls.isStackedWidgetItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isWidgetItem() {
        return PopupAnchorInfo.DefaultImpls.isWidgetItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final void setLabel(String str) {
        PopupAnchorInfo.DefaultImpls.setLabel(this, str);
    }

    @Override // com.honeyspace.sdk.source.entity.SpannableItem
    public final void setSpanX(int i6) {
        this.f4538j = i6;
    }

    @Override // com.honeyspace.sdk.source.entity.SpannableItem
    public final void setSpanY(int i6) {
        this.f4539k = i6;
    }
}
