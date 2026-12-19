package com.honeyspace.ui.common.iconview;

import android.graphics.Point;
import com.honeyspace.common.log.SALoggingUtils;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderIconInfo {
    private final Object icon;
    private final boolean needToShowGrayIcon;
    private final boolean needToShowRestoredIcon;
    private final Point position;

    public FolderIconInfo(Object obj, Point point, boolean z2, boolean z3) {
        k.m(point, SALoggingUtils.SA_POSITION);
        this.icon = obj;
        this.position = point;
        this.needToShowGrayIcon = z2;
        this.needToShowRestoredIcon = z3;
    }

    public static /* synthetic */ FolderIconInfo copy$default(FolderIconInfo folderIconInfo, Object obj, Point point, boolean z2, boolean z3, int i6, Object obj2) {
        if ((i6 & 1) != 0) {
            obj = folderIconInfo.icon;
        }
        if ((i6 & 2) != 0) {
            point = folderIconInfo.position;
        }
        if ((i6 & 4) != 0) {
            z2 = folderIconInfo.needToShowGrayIcon;
        }
        if ((i6 & 8) != 0) {
            z3 = folderIconInfo.needToShowRestoredIcon;
        }
        return folderIconInfo.copy(obj, point, z2, z3);
    }

    public final Object component1() {
        return this.icon;
    }

    public final Point component2() {
        return this.position;
    }

    public final boolean component3() {
        return this.needToShowGrayIcon;
    }

    public final boolean component4() {
        return this.needToShowRestoredIcon;
    }

    public final FolderIconInfo copy(Object obj, Point point, boolean z2, boolean z3) {
        k.m(point, SALoggingUtils.SA_POSITION);
        return new FolderIconInfo(obj, point, z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof FolderIconInfo)) {
            return false;
        }
        FolderIconInfo folderIconInfo = (FolderIconInfo) obj;
        return k.d(this.icon, folderIconInfo.icon) && k.d(this.position, folderIconInfo.position) && this.needToShowGrayIcon == folderIconInfo.needToShowGrayIcon && this.needToShowRestoredIcon == folderIconInfo.needToShowRestoredIcon;
    }

    public final Object getIcon() {
        return this.icon;
    }

    public final boolean getNeedToShowGrayIcon() {
        return this.needToShowGrayIcon;
    }

    public final boolean getNeedToShowRestoredIcon() {
        return this.needToShowRestoredIcon;
    }

    public final Point getPosition() {
        return this.position;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v8 */
    /* JADX WARN: Type inference failed for: r1v4, types: [int] */
    /* JADX WARN: Type inference failed for: r1v6, types: [int] */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        Object obj = this.icon;
        int iHashCode = (this.position.hashCode() + ((obj == null ? 0 : obj.hashCode()) * 31)) * 31;
        boolean z2 = this.needToShowGrayIcon;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean z3 = this.needToShowRestoredIcon;
        return i6 + (z3 ? 1 : z3);
    }

    public String toString() {
        return "FolderIconInfo(icon=" + this.icon + ", position=" + this.position + ", needToShowGrayIcon=" + this.needToShowGrayIcon + ", needToShowRestoredIcon=" + this.needToShowRestoredIcon + ")";
    }
}
