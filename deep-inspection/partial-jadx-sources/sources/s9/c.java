package s9;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.common.wrapper.RoleManagerWrapper;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c implements PopupAnchorInfo {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f22109e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppItem f22110h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyDataSource f22111i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f22112j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f22113k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f22114l;

    /* JADX WARN: Code duplicated, block: B:20:0x005b  */
    /* JADX WARN: Code duplicated, block: B:39:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:60:0x011b  */
    public c(Context context, AppItem appItem, HoneyDataSource honeyDataSource) {
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        Object next;
        ActivityInfo activityInfo;
        gi.k.m(honeyDataSource, "honeyDataSource");
        this.f22109e = context;
        this.f22110h = appItem;
        this.f22111i = honeyDataSource;
        ComponentName componentName = appItem.getComponent().getComponentName();
        int userId = appItem.getComponent().getUserId();
        List<ItemData> hiddenAppList = honeyDataSource.getHiddenAppList();
        boolean z11 = true;
        if (!(hiddenAppList instanceof Collection) || !hiddenAppList.isEmpty()) {
            Iterator<T> it = hiddenAppList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z3 = false;
                    break;
                }
                ItemData itemData = (ItemData) it.next();
                String component = itemData.getComponent();
                if (component == null) {
                    z2 = false;
                } else {
                    ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(component);
                    if ((componentNameUnflattenFromString != null ? componentNameUnflattenFromString.equals(componentName) : false) && itemData.getProfileId() == userId) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                if (z2) {
                    z3 = true;
                    break;
                }
            }
        } else {
            z3 = false;
            break;
        }
        this.f22114l = z3;
        if (z3) {
            z9 = false;
        } else {
            Context context2 = this.f22109e;
            ComponentName componentName2 = this.f22110h.getComponent().getComponentName();
            int iSemGetIdentifier = this.f22110h.getComponent().getUser().semGetIdentifier();
            PackageManager packageManager = context2.getPackageManager();
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.addCategory("android.intent.category.LAUNCHER");
            List listSemQueryIntentActivitiesAsUser = packageManager.semQueryIntentActivitiesAsUser(intent, 0, iSemGetIdentifier);
            gi.k.l(listSemQueryIntentActivitiesAsUser, "packageManager\n         …esAsUser(main, 0, userId)");
            Iterator it2 = listSemQueryIntentActivitiesAsUser.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it2.next();
                    activityInfo = ((ResolveInfo) next).activityInfo;
                }
            } while (!gi.k.d(componentName2, new ComponentName(activityInfo.packageName, activityInfo.name)));
            if (((ResolveInfo) next) != null) {
                z9 = true;
            } else {
                z9 = false;
            }
        }
        this.f22112j = z9;
        ComponentName componentName3 = this.f22110h.getComponent().getComponentName();
        List<ItemData> hiddenAppList2 = this.f22111i.getHiddenAppList();
        if ((hiddenAppList2 instanceof Collection) && hiddenAppList2.isEmpty()) {
            z11 = false;
        } else {
            for (ItemData itemData2 : hiddenAppList2) {
                String component2 = itemData2.getComponent();
                if (component2 == null) {
                    z10 = false;
                } else {
                    ComponentName componentNameUnflattenFromString2 = ComponentName.unflattenFromString(component2);
                    if ((componentNameUnflattenFromString2 != null ? componentNameUnflattenFromString2.equals(componentName3) : false) && (itemData2.getHidden() == HiddenType.GAME || itemData2.getHidden() == HiddenType.USER_AND_GAME)) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                }
                if (z10) {
                }
            }
            z11 = false;
        }
        this.f22113k = z11;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final int badgeCounts() {
        return PopupAnchorInfo.DefaultImpls.badgeCounts(this);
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
        return this.f22110h;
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
        return true;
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
        return this.f22113k;
    }

    @Override // com.honeyspace.sdk.quickoption.PopupAnchorInfo
    public final boolean isHiddenApp() {
        return this.f22114l;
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
        return this.f22112j;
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
        return RoleManagerWrapper.INSTANCE.isDefaultHome(this.f22109e);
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
}
