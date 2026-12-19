package yc;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.graphics.drawable.Drawable;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements PopupAnchorInfo {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f26066e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f26067h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ComponentName f26068i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ActivityManager.TaskDescription f26069j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f26070k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Drawable f26071l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f26072m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public IconItem f26073n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f26074o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f26075p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f26076q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f26077r;

    public g(int i6, int i10, ComponentName componentName, ActivityManager.TaskDescription taskDescription, boolean z2, Drawable drawable, int i11, boolean z3, int i12) {
        i10 = (i12 & 2) != 0 ? 0 : i10;
        componentName = (i12 & 4) != 0 ? null : componentName;
        taskDescription = (i12 & 8) != 0 ? null : taskDescription;
        z2 = (i12 & 16) != 0 ? true : z2;
        drawable = (i12 & 32) != 0 ? null : drawable;
        i11 = (i12 & 64) != 0 ? -1 : i11;
        int i13 = (i12 & 256) == 0 ? 0 : -1;
        z3 = (i12 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? false : z3;
        this.f26066e = i6;
        this.f26067h = i10;
        this.f26068i = componentName;
        this.f26069j = taskDescription;
        this.f26070k = z2;
        this.f26071l = drawable;
        this.f26072m = i11;
        this.f26073n = null;
        this.f26074o = i13;
        this.f26075p = z3;
    }

    public final ComponentName a() {
        return this.f26068i;
    }

    public final ActivityManager.TaskDescription b() {
        return this.f26069j;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int badgeCounts() {
        return PopupAnchorInfo.DefaultImpls.badgeCounts(this);
    }

    public final int c() {
        return this.f26072m;
    }

    public final boolean d() {
        return this.f26075p;
    }

    public final int e() {
        return this.f26066e;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return this.f26066e == gVar.f26066e && this.f26067h == gVar.f26067h && k.d(this.f26068i, gVar.f26068i) && k.d(this.f26069j, gVar.f26069j) && this.f26070k == gVar.f26070k && k.d(this.f26071l, gVar.f26071l) && this.f26072m == gVar.f26072m && k.d(this.f26073n, gVar.f26073n) && this.f26074o == gVar.f26074o && this.f26075p == gVar.f26075p;
    }

    public final int f() {
        return this.f26067h;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getCellX() {
        return PopupAnchorInfo.DefaultImpls.getCellX(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getCellY() {
        return PopupAnchorInfo.DefaultImpls.getCellY(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final BaseItem getItemInfo() {
        IconItem iconItem = this.f26073n;
        if (iconItem == null) {
            iconItem = null;
        }
        k.k(iconItem, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.BaseItem");
        return iconItem;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getLabel() {
        return PopupAnchorInfo.DefaultImpls.getLabel(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final String getShortcutId() {
        return PopupAnchorInfo.DefaultImpls.getShortcutId(this);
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

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v16, types: [int] */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r2v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v9 */
    /* JADX WARN: Type inference failed for: r3v1, types: [int] */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v9 */
    public final int hashCode() {
        int iE = i4.e.e(this.f26067h, Integer.hashCode(this.f26066e) * 31, 31);
        ComponentName componentName = this.f26068i;
        int iHashCode = (iE + (componentName == null ? 0 : componentName.hashCode())) * 31;
        ActivityManager.TaskDescription taskDescription = this.f26069j;
        int iHashCode2 = (iHashCode + (taskDescription == null ? 0 : taskDescription.hashCode())) * 31;
        boolean z2 = this.f26070k;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode2 + r10) * 31;
        Drawable drawable = this.f26071l;
        int iE2 = i4.e.e(this.f26072m, (i6 + (drawable == null ? 0 : drawable.hashCode())) * 31, 31);
        IconItem iconItem = this.f26073n;
        int iE3 = i4.e.e(this.f26074o, (iE2 + (iconItem != null ? iconItem.hashCode() : 0)) * 31, 31);
        boolean z3 = this.f26075p;
        return iE3 + (z3 ? 1 : z3);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppListItem() {
        return PopupAnchorInfo.DefaultImpls.isAppListItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppOverlayWindow() {
        return this.f26076q;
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
        return true;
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
        IconItem iconItem = this.f26073n;
        AppItem appItem = iconItem instanceof AppItem ? (AppItem) iconItem : null;
        if (appItem != null) {
            return appItem.isMultiInstance();
        }
        return false;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isPairAppsItem() {
        return PopupAnchorInfo.DefaultImpls.isPairAppsItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isRunningTaskChild() {
        return this.f26077r;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isRunningTaskItem() {
        return this.f26077r;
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

    public final String toString() {
        IconItem iconItem = this.f26073n;
        int i6 = this.f26074o;
        StringBuilder sb2 = new StringBuilder("RunningTaskItem(taskId=");
        sb2.append(this.f26066e);
        sb2.append(", userId=");
        sb2.append(this.f26067h);
        sb2.append(", componentName=");
        sb2.append(this.f26068i);
        sb2.append(", description=");
        sb2.append(this.f26069j);
        sb2.append(", resizable=");
        sb2.append(this.f26070k);
        sb2.append(", icon=");
        sb2.append(this.f26071l);
        sb2.append(", displayId=");
        sb2.append(this.f26072m);
        sb2.append(", appItem=");
        sb2.append(iconItem);
        sb2.append(", rank=");
        sb2.append(i6);
        sb2.append(", exclude=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f26075p, ")");
    }
}
