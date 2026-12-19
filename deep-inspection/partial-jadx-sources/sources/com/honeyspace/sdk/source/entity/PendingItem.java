package com.honeyspace.sdk.source.entity;

import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import android.view.View;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.parser.a;
import dn.n;
import gi.k;
import i4.e;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class PendingItem implements BaseItem {
    public static final Companion Companion = new Companion(null);
    private static final String DIVIDER = ";";
    private LauncherActivityInfo activityInfo;
    private int cellX;
    private int cellY;
    private final ComponentName componentName;
    private View folderTargetView;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6270id;
    private Intent intent;
    private final boolean isShortcut;
    private int pageId;
    private int rank;
    private final int spanX;
    private final int spanY;
    private final UserHandle user;
    private boolean widgetFromAddItemActivity;
    private int widgetId;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public static /* synthetic */ PendingItem getItem$default(Companion companion, String str, boolean z2, int i6, Object obj) {
            if ((i6 & 2) != 0) {
                z2 = false;
            }
            return companion.getItem(str, z2);
        }

        public final PendingItem copy(PendingItem pendingItem) {
            k.m(pendingItem, ParserConstants.TAG_ITEM);
            return new PendingItem(pendingItem.getId(), pendingItem.isShortcut(), pendingItem.getComponentName(), pendingItem.getSpanX(), pendingItem.getSpanY(), pendingItem.getUser(), pendingItem.getCellX(), pendingItem.getCellY(), pendingItem.getPageId(), pendingItem.getRank(), pendingItem.getWidgetId(), pendingItem.getIntent(), pendingItem.getActivityInfo(), pendingItem.getFolderTargetView(), pendingItem.getWidgetFromAddItemActivity());
        }

        public final PendingItem getItem(String str, boolean z2) {
            k.m(str, "data");
            List listD0 = n.D0(str, new String[]{";"});
            if (listD0.size() != 4) {
                return null;
            }
            try {
                ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString((String) listD0.get(0));
                int i6 = Integer.parseInt((String) listD0.get(1));
                int i10 = Integer.parseInt((String) listD0.get(2));
                UserHandle userHandle = UserHandleWrapper.INSTANCE.getUserHandle(Integer.parseInt((String) listD0.get(3)));
                if (componentNameUnflattenFromString != null) {
                    return new PendingItem(-1, z2, componentNameUnflattenFromString, i6, i10, userHandle, 0, 0, 0, 0, 0, null, null, null, false, 32704, null);
                }
                return null;
            } catch (NumberFormatException unused) {
                return null;
            }
        }
    }

    public PendingItem(int i6, boolean z2, ComponentName componentName, int i10, int i11, UserHandle userHandle, int i12, int i13, int i14, int i15, int i16, Intent intent, LauncherActivityInfo launcherActivityInfo, View view, boolean z3) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(userHandle, "user");
        k.m(intent, "intent");
        this.f6270id = i6;
        this.isShortcut = z2;
        this.componentName = componentName;
        this.spanX = i10;
        this.spanY = i11;
        this.user = userHandle;
        this.cellX = i12;
        this.cellY = i13;
        this.pageId = i14;
        this.rank = i15;
        this.widgetId = i16;
        this.intent = intent;
        this.activityInfo = launcherActivityInfo;
        this.folderTargetView = view;
        this.widgetFromAddItemActivity = z3;
    }

    public final int component1() {
        return getId();
    }

    public final int component10() {
        return this.rank;
    }

    public final int component11() {
        return this.widgetId;
    }

    public final Intent component12() {
        return this.intent;
    }

    public final LauncherActivityInfo component13() {
        return this.activityInfo;
    }

    public final View component14() {
        return this.folderTargetView;
    }

    public final boolean component15() {
        return this.widgetFromAddItemActivity;
    }

    public final boolean component2() {
        return this.isShortcut;
    }

    public final ComponentName component3() {
        return this.componentName;
    }

    public final int component4() {
        return this.spanX;
    }

    public final int component5() {
        return this.spanY;
    }

    public final UserHandle component6() {
        return this.user;
    }

    public final int component7() {
        return this.cellX;
    }

    public final int component8() {
        return this.cellY;
    }

    public final int component9() {
        return this.pageId;
    }

    public final PendingItem copy(int i6, boolean z2, ComponentName componentName, int i10, int i11, UserHandle userHandle, int i12, int i13, int i14, int i15, int i16, Intent intent, LauncherActivityInfo launcherActivityInfo, View view, boolean z3) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(userHandle, "user");
        k.m(intent, "intent");
        return new PendingItem(i6, z2, componentName, i10, i11, userHandle, i12, i13, i14, i15, i16, intent, launcherActivityInfo, view, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PendingItem)) {
            return false;
        }
        PendingItem pendingItem = (PendingItem) obj;
        return getId() == pendingItem.getId() && this.isShortcut == pendingItem.isShortcut && k.d(this.componentName, pendingItem.componentName) && this.spanX == pendingItem.spanX && this.spanY == pendingItem.spanY && k.d(this.user, pendingItem.user) && this.cellX == pendingItem.cellX && this.cellY == pendingItem.cellY && this.pageId == pendingItem.pageId && this.rank == pendingItem.rank && this.widgetId == pendingItem.widgetId && k.d(this.intent, pendingItem.intent) && k.d(this.activityInfo, pendingItem.activityInfo) && k.d(this.folderTargetView, pendingItem.folderTargetView) && this.widgetFromAddItemActivity == pendingItem.widgetFromAddItemActivity;
    }

    public final LauncherActivityInfo getActivityInfo() {
        return this.activityInfo;
    }

    public final int getCellX() {
        return this.cellX;
    }

    public final int getCellY() {
        return this.cellY;
    }

    public final ComponentName getComponentName() {
        return this.componentName;
    }

    public final View getFolderTargetView() {
        return this.folderTargetView;
    }

    @Override // com.honeyspace.sdk.source.entity.BaseItem
    public int getId() {
        return this.f6270id;
    }

    public final Intent getIntent() {
        return this.intent;
    }

    public final int getPageId() {
        return this.pageId;
    }

    public final int getRank() {
        return this.rank;
    }

    public final int getSpanX() {
        return this.spanX;
    }

    public final int getSpanY() {
        return this.spanY;
    }

    public final UserHandle getUser() {
        return this.user;
    }

    public final boolean getWidgetFromAddItemActivity() {
        return this.widgetFromAddItemActivity;
    }

    public final int getWidgetId() {
        return this.widgetId;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v23, types: [int] */
    /* JADX WARN: Type inference failed for: r1v24 */
    /* JADX WARN: Type inference failed for: r1v25 */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = Integer.hashCode(getId()) * 31;
        boolean z2 = this.isShortcut;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int iHashCode2 = (this.intent.hashCode() + e.e(this.widgetId, e.e(this.rank, e.e(this.pageId, e.e(this.cellY, e.e(this.cellX, (this.user.hashCode() + e.e(this.spanY, e.e(this.spanX, (this.componentName.hashCode() + ((iHashCode + r10) * 31)) * 31, 31), 31)) * 31, 31), 31), 31), 31), 31)) * 31;
        LauncherActivityInfo launcherActivityInfo = this.activityInfo;
        int iHashCode3 = (iHashCode2 + (launcherActivityInfo == null ? 0 : launcherActivityInfo.hashCode())) * 31;
        View view = this.folderTargetView;
        int iHashCode4 = (iHashCode3 + (view != null ? view.hashCode() : 0)) * 31;
        boolean z3 = this.widgetFromAddItemActivity;
        return iHashCode4 + (z3 ? 1 : z3);
    }

    public final boolean isShortcut() {
        return this.isShortcut;
    }

    public final void setActivityInfo(LauncherActivityInfo launcherActivityInfo) {
        this.activityInfo = launcherActivityInfo;
    }

    public final void setCellX(int i6) {
        this.cellX = i6;
    }

    public final void setCellY(int i6) {
        this.cellY = i6;
    }

    public final void setFolderTargetView(View view) {
        this.folderTargetView = view;
    }

    public final void setIntent(Intent intent) {
        k.m(intent, "<set-?>");
        this.intent = intent;
    }

    public final void setPageId(int i6) {
        this.pageId = i6;
    }

    public final void setRank(int i6) {
        this.rank = i6;
    }

    public final void setWidgetFromAddItemActivity(boolean z2) {
        this.widgetFromAddItemActivity = z2;
    }

    public final void setWidgetId(int i6) {
        this.widgetId = i6;
    }

    public String toString() {
        int id2 = getId();
        boolean z2 = this.isShortcut;
        ComponentName componentName = this.componentName;
        int i6 = this.spanX;
        int i10 = this.spanY;
        UserHandle userHandle = this.user;
        int i11 = this.cellX;
        int i12 = this.cellY;
        int i13 = this.pageId;
        int i14 = this.rank;
        int i15 = this.widgetId;
        Intent intent = this.intent;
        LauncherActivityInfo launcherActivityInfo = this.activityInfo;
        View view = this.folderTargetView;
        boolean z3 = this.widgetFromAddItemActivity;
        StringBuilder sb2 = new StringBuilder("PendingItem(id=");
        sb2.append(id2);
        sb2.append(", isShortcut=");
        sb2.append(z2);
        sb2.append(", componentName=");
        sb2.append(componentName);
        sb2.append(", spanX=");
        sb2.append(i6);
        sb2.append(", spanY=");
        sb2.append(i10);
        sb2.append(", user=");
        sb2.append(userHandle);
        sb2.append(", cellX=");
        e.u(sb2, i11, ", cellY=", i12, ", pageId=");
        e.u(sb2, i13, ", rank=", i14, ", widgetId=");
        sb2.append(i15);
        sb2.append(", intent=");
        sb2.append(intent);
        sb2.append(", activityInfo=");
        sb2.append(launcherActivityInfo);
        sb2.append(", folderTargetView=");
        sb2.append(view);
        sb2.append(", widgetFromAddItemActivity=");
        return a.n(sb2, z3, ")");
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ PendingItem(int i6, boolean z2, ComponentName componentName, int i10, int i11, UserHandle userHandle, int i12, int i13, int i14, int i15, int i16, Intent intent, LauncherActivityInfo launcherActivityInfo, View view, boolean z3, int i17, f fVar) {
        UserHandle userHandle2;
        if ((i17 & 32) != 0) {
            UserHandle userHandleSemOf = UserHandle.semOf(0);
            k.l(userHandleSemOf, "semOf(0)");
            userHandle2 = userHandleSemOf;
        } else {
            userHandle2 = userHandle;
        }
        this(i6, z2, componentName, i10, i11, userHandle2, (i17 & 64) != 0 ? -1 : i12, (i17 & 128) != 0 ? -1 : i13, (i17 & 256) != 0 ? -1 : i14, (i17 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? -1 : i15, (i17 & 1024) != 0 ? -1 : i16, (i17 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? new Intent() : intent, (i17 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? null : launcherActivityInfo, (i17 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? null : view, (i17 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? false : z3);
    }
}
