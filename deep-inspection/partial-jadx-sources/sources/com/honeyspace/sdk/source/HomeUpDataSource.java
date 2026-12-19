package com.honeyspace.sdk.source;

import android.graphics.Point;
import android.support.v4.media.e;
import androidx.appcompat.widget.b3;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public interface HomeUpDataSource {

    public static final class ApplistGrid implements HomeUpData {
        private final Point grid;

        public ApplistGrid(Point point) {
            k.m(point, "grid");
            this.grid = point;
        }

        public static /* synthetic */ ApplistGrid copy$default(ApplistGrid applistGrid, Point point, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                point = applistGrid.grid;
            }
            return applistGrid.copy(point);
        }

        public final Point component1() {
            return this.grid;
        }

        public final ApplistGrid copy(Point point) {
            k.m(point, "grid");
            return new ApplistGrid(point);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof ApplistGrid) && k.d(this.grid, ((ApplistGrid) obj).grid);
        }

        public final Point getGrid() {
            return this.grid;
        }

        public int hashCode() {
            return this.grid.hashCode();
        }

        public String toString() {
            return "ApplistGrid(grid=" + this.grid + ")";
        }
    }

    public static final class BackgroundBlurData implements HomeUpData {
        private final boolean enabled;
        private final boolean removeAllBlur;
        private final float scaleFactor;

        public BackgroundBlurData(boolean z2, float f10, boolean z3) {
            this.enabled = z2;
            this.scaleFactor = f10;
            this.removeAllBlur = z3;
        }

        public static /* synthetic */ BackgroundBlurData copy$default(BackgroundBlurData backgroundBlurData, boolean z2, float f10, boolean z3, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = backgroundBlurData.enabled;
            }
            if ((i6 & 2) != 0) {
                f10 = backgroundBlurData.scaleFactor;
            }
            if ((i6 & 4) != 0) {
                z3 = backgroundBlurData.removeAllBlur;
            }
            return backgroundBlurData.copy(z2, f10, z3);
        }

        public final boolean component1() {
            return this.enabled;
        }

        public final float component2() {
            return this.scaleFactor;
        }

        public final boolean component3() {
            return this.removeAllBlur;
        }

        public final BackgroundBlurData copy(boolean z2, float f10, boolean z3) {
            return new BackgroundBlurData(z2, f10, z3);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof BackgroundBlurData)) {
                return false;
            }
            BackgroundBlurData backgroundBlurData = (BackgroundBlurData) obj;
            return this.enabled == backgroundBlurData.enabled && Float.compare(this.scaleFactor, backgroundBlurData.scaleFactor) == 0 && this.removeAllBlur == backgroundBlurData.removeAllBlur;
        }

        public final boolean getEnabled() {
            return this.enabled;
        }

        public final boolean getRemoveAllBlur() {
            return this.removeAllBlur;
        }

        public final float getScaleFactor() {
            return this.scaleFactor;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [int] */
        /* JADX WARN: Type inference failed for: r0v4, types: [int] */
        /* JADX WARN: Type inference failed for: r0v5 */
        /* JADX WARN: Type inference failed for: r0v6 */
        /* JADX WARN: Type inference failed for: r1v0 */
        /* JADX WARN: Type inference failed for: r1v1, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2 */
        public int hashCode() {
            boolean z2 = this.enabled;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            int iG = e.g(this.scaleFactor, r10 * 31, 31);
            boolean z3 = this.removeAllBlur;
            return iG + (z3 ? 1 : z3);
        }

        public String toString() {
            boolean z2 = this.enabled;
            float f10 = this.scaleFactor;
            boolean z3 = this.removeAllBlur;
            StringBuilder sb2 = new StringBuilder("BackgroundBlurData(enabled=");
            sb2.append(z2);
            sb2.append(", scaleFactor=");
            sb2.append(f10);
            sb2.append(", removeAllBlur=");
            return a.n(sb2, z3, ")");
        }
    }

    public static final class BackgroundDimData implements HomeUpData {
        private final int color;
        private final boolean enabled;
        private final int transparency;

        public BackgroundDimData(boolean z2, int i6, int i10) {
            this.enabled = z2;
            this.color = i6;
            this.transparency = i10;
        }

        public static /* synthetic */ BackgroundDimData copy$default(BackgroundDimData backgroundDimData, boolean z2, int i6, int i10, int i11, Object obj) {
            if ((i11 & 1) != 0) {
                z2 = backgroundDimData.enabled;
            }
            if ((i11 & 2) != 0) {
                i6 = backgroundDimData.color;
            }
            if ((i11 & 4) != 0) {
                i10 = backgroundDimData.transparency;
            }
            return backgroundDimData.copy(z2, i6, i10);
        }

        public final boolean component1() {
            return this.enabled;
        }

        public final int component2() {
            return this.color;
        }

        public final int component3() {
            return this.transparency;
        }

        public final BackgroundDimData copy(boolean z2, int i6, int i10) {
            return new BackgroundDimData(z2, i6, i10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof BackgroundDimData)) {
                return false;
            }
            BackgroundDimData backgroundDimData = (BackgroundDimData) obj;
            return this.enabled == backgroundDimData.enabled && this.color == backgroundDimData.color && this.transparency == backgroundDimData.transparency;
        }

        public final int getColor() {
            return this.color;
        }

        public final boolean getEnabled() {
            return this.enabled;
        }

        public final int getTransparency() {
            return this.transparency;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [int] */
        /* JADX WARN: Type inference failed for: r0v4 */
        /* JADX WARN: Type inference failed for: r0v5 */
        public int hashCode() {
            boolean z2 = this.enabled;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return Integer.hashCode(this.transparency) + i4.e.e(this.color, r10 * 31, 31);
        }

        public String toString() {
            boolean z2 = this.enabled;
            int i6 = this.color;
            int i10 = this.transparency;
            StringBuilder sb2 = new StringBuilder("BackgroundDimData(enabled=");
            sb2.append(z2);
            sb2.append(", color=");
            sb2.append(i6);
            sb2.append(", transparency=");
            return a.l(sb2, i10, ")");
        }
    }

    public static final class BackupAndRestoreData implements HomeUpData {
        private final boolean enabled;

        public BackupAndRestoreData(boolean z2) {
            this.enabled = z2;
        }

        public static /* synthetic */ BackupAndRestoreData copy$default(BackupAndRestoreData backupAndRestoreData, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = backupAndRestoreData.enabled;
            }
            return backupAndRestoreData.copy(z2);
        }

        public final boolean component1() {
            return this.enabled;
        }

        public final BackupAndRestoreData copy(boolean z2) {
            return new BackupAndRestoreData(z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof BackupAndRestoreData) && this.enabled == ((BackupAndRestoreData) obj).enabled;
        }

        public final boolean getEnabled() {
            return this.enabled;
        }

        public int hashCode() {
            boolean z2 = this.enabled;
            if (z2) {
                return 1;
            }
            return z2 ? 1 : 0;
        }

        public String toString() {
            return "BackupAndRestoreData(enabled=" + this.enabled + ")";
        }
    }

    public static final class FinderAccessData implements HomeUpData {
        private final boolean inApps;
        private final boolean inHome;
        private final boolean showNotification;

        public FinderAccessData() {
            this(false, false, false, 7, null);
        }

        public static /* synthetic */ FinderAccessData copy$default(FinderAccessData finderAccessData, boolean z2, boolean z3, boolean z9, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = finderAccessData.inHome;
            }
            if ((i6 & 2) != 0) {
                z3 = finderAccessData.inApps;
            }
            if ((i6 & 4) != 0) {
                z9 = finderAccessData.showNotification;
            }
            return finderAccessData.copy(z2, z3, z9);
        }

        public final boolean component1() {
            return this.inHome;
        }

        public final boolean component2() {
            return this.inApps;
        }

        public final boolean component3() {
            return this.showNotification;
        }

        public final FinderAccessData copy(boolean z2, boolean z3, boolean z9) {
            return new FinderAccessData(z2, z3, z9);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof FinderAccessData)) {
                return false;
            }
            FinderAccessData finderAccessData = (FinderAccessData) obj;
            return this.inHome == finderAccessData.inHome && this.inApps == finderAccessData.inApps && this.showNotification == finderAccessData.showNotification;
        }

        public final boolean getInApps() {
            return this.inApps;
        }

        public final boolean getInHome() {
            return this.inHome;
        }

        public final boolean getShowNotification() {
            return this.showNotification;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [int] */
        /* JADX WARN: Type inference failed for: r0v3, types: [int] */
        /* JADX WARN: Type inference failed for: r0v5, types: [int] */
        /* JADX WARN: Type inference failed for: r0v6 */
        /* JADX WARN: Type inference failed for: r0v7 */
        /* JADX WARN: Type inference failed for: r1v0 */
        /* JADX WARN: Type inference failed for: r1v1, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2 */
        /* JADX WARN: Type inference failed for: r2v1, types: [int] */
        /* JADX WARN: Type inference failed for: r2v2 */
        /* JADX WARN: Type inference failed for: r2v3 */
        public int hashCode() {
            boolean z2 = this.inHome;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            int i6 = r10 * 31;
            boolean z3 = this.inApps;
            ?? r11 = z3;
            if (z3) {
                r11 = 1;
            }
            int i10 = (i6 + r11) * 31;
            boolean z9 = this.showNotification;
            return i10 + (z9 ? 1 : z9);
        }

        public String toString() {
            boolean z2 = this.inHome;
            boolean z3 = this.inApps;
            boolean z9 = this.showNotification;
            StringBuilder sb2 = new StringBuilder("FinderAccessData(inHome=");
            sb2.append(z2);
            sb2.append(", inApps=");
            sb2.append(z3);
            sb2.append(", showNotification=");
            return a.n(sb2, z9, ")");
        }

        public FinderAccessData(boolean z2, boolean z3, boolean z9) {
            this.inHome = z2;
            this.inApps = z3;
            this.showNotification = z9;
        }

        public /* synthetic */ FinderAccessData(boolean z2, boolean z3, boolean z9, int i6, f fVar) {
            this((i6 & 1) != 0 ? false : z2, (i6 & 2) != 0 ? false : z3, (i6 & 4) != 0 ? false : z9);
        }
    }

    public static final class FolderIconGrid implements HomeUpData {
        private final int gridX;

        public FolderIconGrid(int i6) {
            this.gridX = i6;
        }

        public static /* synthetic */ FolderIconGrid copy$default(FolderIconGrid folderIconGrid, int i6, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = folderIconGrid.gridX;
            }
            return folderIconGrid.copy(i6);
        }

        public final int component1() {
            return this.gridX;
        }

        public final FolderIconGrid copy(int i6) {
            return new FolderIconGrid(i6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof FolderIconGrid) && this.gridX == ((FolderIconGrid) obj).gridX;
        }

        public final int getGridX() {
            return this.gridX;
        }

        public int hashCode() {
            return Integer.hashCode(this.gridX);
        }

        public String toString() {
            return b3.d("FolderIconGrid(gridX=", this.gridX, ")");
        }
    }

    public static final class FolderSetting implements HomeUpData {
        private final boolean bgBlurEnabled;
        private final boolean bgColorEnabled;

        public FolderSetting(boolean z2, boolean z3) {
            this.bgColorEnabled = z2;
            this.bgBlurEnabled = z3;
        }

        public static /* synthetic */ FolderSetting copy$default(FolderSetting folderSetting, boolean z2, boolean z3, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = folderSetting.bgColorEnabled;
            }
            if ((i6 & 2) != 0) {
                z3 = folderSetting.bgBlurEnabled;
            }
            return folderSetting.copy(z2, z3);
        }

        public final boolean component1() {
            return this.bgColorEnabled;
        }

        public final boolean component2() {
            return this.bgBlurEnabled;
        }

        public final FolderSetting copy(boolean z2, boolean z3) {
            return new FolderSetting(z2, z3);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof FolderSetting)) {
                return false;
            }
            FolderSetting folderSetting = (FolderSetting) obj;
            return this.bgColorEnabled == folderSetting.bgColorEnabled && this.bgBlurEnabled == folderSetting.bgBlurEnabled;
        }

        public final boolean getBgBlurEnabled() {
            return this.bgBlurEnabled;
        }

        public final boolean getBgColorEnabled() {
            return this.bgColorEnabled;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [int] */
        /* JADX WARN: Type inference failed for: r0v3, types: [int] */
        /* JADX WARN: Type inference failed for: r0v4 */
        /* JADX WARN: Type inference failed for: r0v5 */
        /* JADX WARN: Type inference failed for: r1v0 */
        /* JADX WARN: Type inference failed for: r1v1, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2 */
        public int hashCode() {
            boolean z2 = this.bgColorEnabled;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            int i6 = r10 * 31;
            boolean z3 = this.bgBlurEnabled;
            return i6 + (z3 ? 1 : z3);
        }

        public String toString() {
            return "FolderSetting(bgColorEnabled=" + this.bgColorEnabled + ", bgBlurEnabled=" + this.bgBlurEnabled + ")";
        }
    }

    public interface HomeUpData {
    }

    public static final class HomeUpFeature implements HomeUpData {
        private final boolean enabled;

        public HomeUpFeature(boolean z2) {
            this.enabled = z2;
        }

        public static /* synthetic */ HomeUpFeature copy$default(HomeUpFeature homeUpFeature, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = homeUpFeature.enabled;
            }
            return homeUpFeature.copy(z2);
        }

        public final boolean component1() {
            return this.enabled;
        }

        public final HomeUpFeature copy(boolean z2) {
            return new HomeUpFeature(z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof HomeUpFeature) && this.enabled == ((HomeUpFeature) obj).enabled;
        }

        public final boolean getEnabled() {
            return this.enabled;
        }

        public int hashCode() {
            boolean z2 = this.enabled;
            if (z2) {
                return 1;
            }
            return z2 ? 1 : 0;
        }

        public String toString() {
            return "HomeUpFeature(enabled=" + this.enabled + ")";
        }
    }

    public static final class IconViewData implements HomeUpData {
        private final boolean hideLabel;
        private final boolean showAppsLabel;
        private final boolean showHomeLabel;
        private final float sizeScale;

        public IconViewData() {
            this(false, 0.0f, false, false, 15, null);
        }

        public static /* synthetic */ IconViewData copy$default(IconViewData iconViewData, boolean z2, float f10, boolean z3, boolean z9, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = iconViewData.hideLabel;
            }
            if ((i6 & 2) != 0) {
                f10 = iconViewData.sizeScale;
            }
            if ((i6 & 4) != 0) {
                z3 = iconViewData.showHomeLabel;
            }
            if ((i6 & 8) != 0) {
                z9 = iconViewData.showAppsLabel;
            }
            return iconViewData.copy(z2, f10, z3, z9);
        }

        public final boolean component1() {
            return this.hideLabel;
        }

        public final float component2() {
            return this.sizeScale;
        }

        public final boolean component3() {
            return this.showHomeLabel;
        }

        public final boolean component4() {
            return this.showAppsLabel;
        }

        public final IconViewData copy(boolean z2, float f10, boolean z3, boolean z9) {
            return new IconViewData(z2, f10, z3, z9);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof IconViewData)) {
                return false;
            }
            IconViewData iconViewData = (IconViewData) obj;
            return this.hideLabel == iconViewData.hideLabel && Float.compare(this.sizeScale, iconViewData.sizeScale) == 0 && this.showHomeLabel == iconViewData.showHomeLabel && this.showAppsLabel == iconViewData.showAppsLabel;
        }

        public final boolean getHideLabel() {
            return this.hideLabel;
        }

        public final boolean getShowAppsLabel() {
            return this.showAppsLabel;
        }

        public final boolean getShowHomeLabel() {
            return this.showHomeLabel;
        }

        public final float getSizeScale() {
            return this.sizeScale;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [int] */
        /* JADX WARN: Type inference failed for: r0v4, types: [int] */
        /* JADX WARN: Type inference failed for: r0v6, types: [int] */
        /* JADX WARN: Type inference failed for: r0v7 */
        /* JADX WARN: Type inference failed for: r0v8 */
        /* JADX WARN: Type inference failed for: r1v0 */
        /* JADX WARN: Type inference failed for: r1v1, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2 */
        /* JADX WARN: Type inference failed for: r2v2, types: [int] */
        /* JADX WARN: Type inference failed for: r2v3 */
        /* JADX WARN: Type inference failed for: r2v4 */
        public int hashCode() {
            boolean z2 = this.hideLabel;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            int iG = e.g(this.sizeScale, r10 * 31, 31);
            boolean z3 = this.showHomeLabel;
            ?? r11 = z3;
            if (z3) {
                r11 = 1;
            }
            int i6 = (iG + r11) * 31;
            boolean z9 = this.showAppsLabel;
            return i6 + (z9 ? 1 : z9);
        }

        public String toString() {
            return "IconViewData(hideLabel=" + this.hideLabel + ", sizeScale=" + this.sizeScale + ", showHomeLabel=" + this.showHomeLabel + ", showAppsLabel=" + this.showAppsLabel + ")";
        }

        public IconViewData(boolean z2, float f10, boolean z3, boolean z9) {
            this.hideLabel = z2;
            this.sizeScale = f10;
            this.showHomeLabel = z3;
            this.showAppsLabel = z9;
        }

        public /* synthetic */ IconViewData(boolean z2, float f10, boolean z3, boolean z9, int i6, f fVar) {
            this((i6 & 1) != 0 ? false : z2, (i6 & 2) != 0 ? 1.0f : f10, (i6 & 4) != 0 ? true : z3, (i6 & 8) != 0 ? true : z9);
        }
    }

    public static final class PageLoopingData implements HomeUpData {
        private final boolean enabled;

        public PageLoopingData(boolean z2) {
            this.enabled = z2;
        }

        public static /* synthetic */ PageLoopingData copy$default(PageLoopingData pageLoopingData, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = pageLoopingData.enabled;
            }
            return pageLoopingData.copy(z2);
        }

        public final boolean component1() {
            return this.enabled;
        }

        public final PageLoopingData copy(boolean z2) {
            return new PageLoopingData(z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof PageLoopingData) && this.enabled == ((PageLoopingData) obj).enabled;
        }

        public final boolean getEnabled() {
            return this.enabled;
        }

        public int hashCode() {
            boolean z2 = this.enabled;
            if (z2) {
                return 1;
            }
            return z2 ? 1 : 0;
        }

        public String toString() {
            return "PageLoopingData(enabled=" + this.enabled + ")";
        }
    }

    public static final class PopupFolderData implements HomeUpData {
        private final boolean enabled;

        public PopupFolderData(boolean z2) {
            this.enabled = z2;
        }

        public static /* synthetic */ PopupFolderData copy$default(PopupFolderData popupFolderData, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = popupFolderData.enabled;
            }
            return popupFolderData.copy(z2);
        }

        public final boolean component1() {
            return this.enabled;
        }

        public final PopupFolderData copy(boolean z2) {
            return new PopupFolderData(z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof PopupFolderData) && this.enabled == ((PopupFolderData) obj).enabled;
        }

        public final boolean getEnabled() {
            return this.enabled;
        }

        public int hashCode() {
            boolean z2 = this.enabled;
            if (z2) {
                return 1;
            }
            return z2 ? 1 : 0;
        }

        public String toString() {
            return "PopupFolderData(enabled=" + this.enabled + ")";
        }
    }

    public static final class WorkspaceGrid implements HomeUpData {
        private final boolean disableWidgetResize;
        private final Point grid;

        public WorkspaceGrid(Point point, boolean z2) {
            k.m(point, "grid");
            this.grid = point;
            this.disableWidgetResize = z2;
        }

        public static /* synthetic */ WorkspaceGrid copy$default(WorkspaceGrid workspaceGrid, Point point, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                point = workspaceGrid.grid;
            }
            if ((i6 & 2) != 0) {
                z2 = workspaceGrid.disableWidgetResize;
            }
            return workspaceGrid.copy(point, z2);
        }

        public final Point component1() {
            return this.grid;
        }

        public final boolean component2() {
            return this.disableWidgetResize;
        }

        public final WorkspaceGrid copy(Point point, boolean z2) {
            k.m(point, "grid");
            return new WorkspaceGrid(point, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof WorkspaceGrid)) {
                return false;
            }
            WorkspaceGrid workspaceGrid = (WorkspaceGrid) obj;
            return k.d(this.grid, workspaceGrid.grid) && this.disableWidgetResize == workspaceGrid.disableWidgetResize;
        }

        public final boolean getDisableWidgetResize() {
            return this.disableWidgetResize;
        }

        public final Point getGrid() {
            return this.grid;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v3, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2, types: [int] */
        /* JADX WARN: Type inference failed for: r1v3 */
        /* JADX WARN: Type inference failed for: r1v4 */
        public int hashCode() {
            int iHashCode = this.grid.hashCode() * 31;
            boolean z2 = this.disableWidgetResize;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iHashCode + r10;
        }

        public String toString() {
            return "WorkspaceGrid(grid=" + this.grid + ", disableWidgetResize=" + this.disableWidgetResize + ")";
        }
    }

    StateFlow<ApplistGrid> getApplistGrid();

    StateFlow<BackgroundBlurData> getBackgroundBlur();

    StateFlow<BackgroundDimData> getBackgroundDim();

    StateFlow<BackupAndRestoreData> getBackupAndRestore();

    int getDeviceDefaultHotseatCount();

    StateFlow<HomeUpFeature> getEnabled();

    StateFlow<FinderAccessData> getFinderAccess();

    StateFlow<FolderIconGrid> getFolderIconGrid();

    StateFlow<FolderSetting> getFolderSetting();

    StateFlow<IconViewData> getIconView();

    StateFlow<PageLoopingData> getPageLooping();

    StateFlow<PopupFolderData> getPopupFolder();

    StateFlow<WorkspaceGrid> getWorkspaceGrid();

    Object save(HomeUpData homeUpData, Continuation<? super n> continuation);

    void updateGridData(HomeUpData homeUpData);
}
