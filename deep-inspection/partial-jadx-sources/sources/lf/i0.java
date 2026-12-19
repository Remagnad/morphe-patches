package lf;

import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i0 implements ModelItemSupplier, PopupAnchorInfo {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f16963h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f16964i;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f16967l;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f16962e = gi.k.G(new gf.a(5, this));

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f16965j = 1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f16966k = 1;

    public final i0 a() {
        if (this instanceof b0) {
            return b0.i((b0) this);
        }
        if (this instanceof d0) {
            return d0.i((d0) this);
        }
        if (this instanceof f0) {
            return f0.i((f0) this);
        }
        if (this instanceof c0) {
            return c0.i((c0) this);
        }
        if (this instanceof e0) {
            return e0.i((e0) this);
        }
        if (this instanceof h0) {
            return h0.i((h0) this, 0, 0, 1023);
        }
        if (this instanceof g0) {
            return g0.i((g0) this, 0, 0, 1023);
        }
        throw new androidx.fragment.app.y();
    }

    public String b() {
        return toString();
    }

    public int badgeCounts() {
        return PopupAnchorInfo.DefaultImpls.badgeCounts(this);
    }

    public abstract int c();

    public abstract int d();

    public abstract int e();

    public abstract void f(int i6);

    public abstract void g(int i6);

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getCellX() {
        return PopupAnchorInfo.DefaultImpls.getCellX(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int getCellY() {
        return PopupAnchorInfo.DefaultImpls.getCellY(this);
    }

    public int getId() {
        return ((Number) this.f16962e.getValue()).intValue();
    }

    @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
    public abstract BaseItem getItem();

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final BaseItem getItemInfo() {
        return getItem();
    }

    public String getShortcutId() {
        return PopupAnchorInfo.DefaultImpls.getShortcutId(this);
    }

    public int getSpanX() {
        return this.f16965j;
    }

    public int getSpanY() {
        return this.f16966k;
    }

    public int getWidgetId() {
        return PopupAnchorInfo.DefaultImpls.getWidgetId(this);
    }

    public int getWidgetSpanX() {
        return PopupAnchorInfo.DefaultImpls.getWidgetSpanX(this);
    }

    public int getWidgetSpanY() {
        return PopupAnchorInfo.DefaultImpls.getWidgetSpanY(this);
    }

    public abstract void h(int i6);

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppListItem() {
        return PopupAnchorInfo.DefaultImpls.isAppListItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppOverlayWindow() {
        return PopupAnchorInfo.DefaultImpls.isAppOverlayWindow(this);
    }

    public boolean isApplicationItem() {
        return PopupAnchorInfo.DefaultImpls.isApplicationItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isAppsButton() {
        return PopupAnchorInfo.DefaultImpls.isAppsButton(this);
    }

    public boolean isDeepShortcutItem() {
        return PopupAnchorInfo.DefaultImpls.isDeepShortcutItem(this);
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isDockedTaskBarChild() {
        return PopupAnchorInfo.DefaultImpls.isDockedTaskBarChild(this);
    }

    public boolean isFolderItem() {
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

    public boolean isLocked() {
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

    public boolean isPairAppsItem() {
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

    public boolean isStackedWidgetItem() {
        return PopupAnchorInfo.DefaultImpls.isStackedWidgetItem(this);
    }

    public boolean isWidgetItem() {
        return PopupAnchorInfo.DefaultImpls.isWidgetItem(this);
    }

    public void setLabel(String str) {
        PopupAnchorInfo.DefaultImpls.setLabel(this, str);
    }

    public void setSpanX(int i6) {
        this.f16965j = i6;
    }

    public void setSpanY(int i6) {
        this.f16966k = i6;
    }
}
