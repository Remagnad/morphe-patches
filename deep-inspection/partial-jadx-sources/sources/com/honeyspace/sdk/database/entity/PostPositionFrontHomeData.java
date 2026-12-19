package com.honeyspace.sdk.database.entity;

import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;
import i4.e;
import java.util.Arrays;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class PostPositionFrontHomeData {
    public static final Companion Companion = new Companion(null);
    public static final int ITEM_TYPE_APP = 0;
    public static final int ITEM_TYPE_SHORTCUT = 2;
    public static final int ITEM_TYPE_WIDGET = 1;
    private int cellX;
    private int cellY;
    private final String componentName;
    private final String folderName;
    private boolean isNewPageNeeded;
    private final boolean isPreloadedFolder;
    private final boolean isReplaceable;
    private final int itemType;
    private int pageIndex;
    private boolean resultState;
    private byte[] shortcutIcon;
    private String shortcutTitle;
    private int spanX;
    private int spanY;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public PostPositionFrontHomeData(String str, int i6, boolean z2, String str2, boolean z3, boolean z9, int i10, int i11, int i12, int i13, int i14, String str3, byte[] bArr, boolean z10) {
        k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        this.componentName = str;
        this.itemType = i6;
        this.isPreloadedFolder = z2;
        this.folderName = str2;
        this.isNewPageNeeded = z3;
        this.isReplaceable = z9;
        this.pageIndex = i10;
        this.cellX = i11;
        this.cellY = i12;
        this.spanX = i13;
        this.spanY = i14;
        this.shortcutTitle = str3;
        this.shortcutIcon = bArr;
        this.resultState = z10;
    }

    public final String component1() {
        return this.componentName;
    }

    public final int component10() {
        return this.spanX;
    }

    public final int component11() {
        return this.spanY;
    }

    public final String component12() {
        return this.shortcutTitle;
    }

    public final byte[] component13() {
        return this.shortcutIcon;
    }

    public final boolean component14() {
        return this.resultState;
    }

    public final int component2() {
        return this.itemType;
    }

    public final boolean component3() {
        return this.isPreloadedFolder;
    }

    public final String component4() {
        return this.folderName;
    }

    public final boolean component5() {
        return this.isNewPageNeeded;
    }

    public final boolean component6() {
        return this.isReplaceable;
    }

    public final int component7() {
        return this.pageIndex;
    }

    public final int component8() {
        return this.cellX;
    }

    public final int component9() {
        return this.cellY;
    }

    public final PostPositionFrontHomeData copy(String str, int i6, boolean z2, String str2, boolean z3, boolean z9, int i10, int i11, int i12, int i13, int i14, String str3, byte[] bArr, boolean z10) {
        k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        return new PostPositionFrontHomeData(str, i6, z2, str2, z3, z9, i10, i11, i12, i13, i14, str3, bArr, z10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PostPositionFrontHomeData)) {
            return false;
        }
        PostPositionFrontHomeData postPositionFrontHomeData = (PostPositionFrontHomeData) obj;
        return k.d(this.componentName, postPositionFrontHomeData.componentName) && this.itemType == postPositionFrontHomeData.itemType && this.isPreloadedFolder == postPositionFrontHomeData.isPreloadedFolder && k.d(this.folderName, postPositionFrontHomeData.folderName) && this.isNewPageNeeded == postPositionFrontHomeData.isNewPageNeeded && this.isReplaceable == postPositionFrontHomeData.isReplaceable && this.pageIndex == postPositionFrontHomeData.pageIndex && this.cellX == postPositionFrontHomeData.cellX && this.cellY == postPositionFrontHomeData.cellY && this.spanX == postPositionFrontHomeData.spanX && this.spanY == postPositionFrontHomeData.spanY && k.d(this.shortcutTitle, postPositionFrontHomeData.shortcutTitle) && k.d(this.shortcutIcon, postPositionFrontHomeData.shortcutIcon) && this.resultState == postPositionFrontHomeData.resultState;
    }

    public final int getCellX() {
        return this.cellX;
    }

    public final int getCellY() {
        return this.cellY;
    }

    public final String getComponentName() {
        return this.componentName;
    }

    public final String getFolderName() {
        return this.folderName;
    }

    public final int getItemType() {
        return this.itemType;
    }

    public final int getPageIndex() {
        return this.pageIndex;
    }

    public final boolean getResultState() {
        return this.resultState;
    }

    public final byte[] getShortcutIcon() {
        return this.shortcutIcon;
    }

    public final String getShortcutTitle() {
        return this.shortcutTitle;
    }

    public final int getSpanX() {
        return this.spanX;
    }

    public final int getSpanY() {
        return this.spanY;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r0v21, types: [int] */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r1v2, types: [int] */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v24 */
    /* JADX WARN: Type inference failed for: r1v25 */
    /* JADX WARN: Type inference failed for: r1v26 */
    /* JADX WARN: Type inference failed for: r1v7, types: [int] */
    /* JADX WARN: Type inference failed for: r1v9, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public int hashCode() {
        int iE = e.e(this.itemType, this.componentName.hashCode() * 31, 31);
        boolean z2 = this.isPreloadedFolder;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iE + r10) * 31;
        String str = this.folderName;
        int iHashCode = (i6 + (str == null ? 0 : str.hashCode())) * 31;
        boolean z3 = this.isNewPageNeeded;
        ?? r11 = z3;
        if (z3) {
            r11 = 1;
        }
        int i10 = (iHashCode + r11) * 31;
        boolean z9 = this.isReplaceable;
        ?? r12 = z9;
        if (z9) {
            r12 = 1;
        }
        int iE2 = e.e(this.spanY, e.e(this.spanX, e.e(this.cellY, e.e(this.cellX, e.e(this.pageIndex, (i10 + r12) * 31, 31), 31), 31), 31), 31);
        String str2 = this.shortcutTitle;
        int iHashCode2 = (iE2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        byte[] bArr = this.shortcutIcon;
        int iHashCode3 = (iHashCode2 + (bArr != null ? Arrays.hashCode(bArr) : 0)) * 31;
        boolean z10 = this.resultState;
        return iHashCode3 + (z10 ? 1 : z10);
    }

    public final boolean isNewPageNeeded() {
        return this.isNewPageNeeded;
    }

    public final boolean isPreloadedFolder() {
        return this.isPreloadedFolder;
    }

    public final boolean isReplaceable() {
        return this.isReplaceable;
    }

    public final void setCellX(int i6) {
        this.cellX = i6;
    }

    public final void setCellY(int i6) {
        this.cellY = i6;
    }

    public final void setNewPageNeeded(boolean z2) {
        this.isNewPageNeeded = z2;
    }

    public final void setPageIndex(int i6) {
        this.pageIndex = i6;
    }

    public final void setResultState(boolean z2) {
        this.resultState = z2;
    }

    public final void setShortcutIcon(byte[] bArr) {
        this.shortcutIcon = bArr;
    }

    public final void setShortcutTitle(String str) {
        this.shortcutTitle = str;
    }

    public final void setSpanX(int i6) {
        this.spanX = i6;
    }

    public final void setSpanY(int i6) {
        this.spanY = i6;
    }

    public String toString() {
        String str = this.componentName;
        int i6 = this.itemType;
        boolean z2 = this.isPreloadedFolder;
        String str2 = this.folderName;
        boolean z3 = this.isNewPageNeeded;
        boolean z9 = this.isReplaceable;
        int i10 = this.pageIndex;
        int i11 = this.cellX;
        int i12 = this.cellY;
        int i13 = this.spanX;
        int i14 = this.spanY;
        String str3 = this.shortcutTitle;
        String string = Arrays.toString(this.shortcutIcon);
        boolean z10 = this.resultState;
        StringBuilder sbU = android.support.v4.media.e.u("PostPositionFrontHomeData(componentName=", str, ", itemType=", i6, ", isPreloadedFolder=");
        sbU.append(z2);
        sbU.append(", folderName=");
        sbU.append(str2);
        sbU.append(", isNewPageNeeded=");
        e.v(sbU, z3, ", isReplaceable=", z9, ", pageIndex=");
        e.u(sbU, i10, ", cellX=", i11, ", cellY=");
        e.u(sbU, i12, ", spanX=", i13, ", spanY=");
        sbU.append(i14);
        sbU.append(", shortcutTitle=");
        sbU.append(str3);
        sbU.append(", shortcutIcon=");
        sbU.append(string);
        sbU.append(", resultState=");
        sbU.append(z10);
        sbU.append(")");
        return sbU.toString();
    }

    public /* synthetic */ PostPositionFrontHomeData(String str, int i6, boolean z2, String str2, boolean z3, boolean z9, int i10, int i11, int i12, int i13, int i14, String str3, byte[] bArr, boolean z10, int i15, f fVar) {
        this(str, i6, (i15 & 4) != 0 ? false : z2, (i15 & 8) != 0 ? null : str2, (i15 & 16) != 0 ? false : z3, (i15 & 32) != 0 ? false : z9, i10, (i15 & 128) != 0 ? 0 : i11, (i15 & 256) != 0 ? 0 : i12, (i15 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? -1 : i13, (i15 & 1024) != 0 ? -1 : i14, (i15 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? null : str3, (i15 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? null : bArr, (i15 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? false : z10);
    }
}
