package com.honeyspace.sdk.database.entity;

import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class PostPositionAppsData {
    private final String componentName;
    private final String folderName;
    private final boolean isPreloadedFolder;
    private final int pageIndex;
    private boolean resultState;

    public PostPositionAppsData(String str, boolean z2, String str2, int i6, boolean z3) {
        k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        k.m(str2, "folderName");
        this.componentName = str;
        this.isPreloadedFolder = z2;
        this.folderName = str2;
        this.pageIndex = i6;
        this.resultState = z3;
    }

    public static /* synthetic */ PostPositionAppsData copy$default(PostPositionAppsData postPositionAppsData, String str, boolean z2, String str2, int i6, boolean z3, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = postPositionAppsData.componentName;
        }
        if ((i10 & 2) != 0) {
            z2 = postPositionAppsData.isPreloadedFolder;
        }
        boolean z9 = z2;
        if ((i10 & 4) != 0) {
            str2 = postPositionAppsData.folderName;
        }
        String str3 = str2;
        if ((i10 & 8) != 0) {
            i6 = postPositionAppsData.pageIndex;
        }
        int i11 = i6;
        if ((i10 & 16) != 0) {
            z3 = postPositionAppsData.resultState;
        }
        return postPositionAppsData.copy(str, z9, str3, i11, z3);
    }

    public final String component1() {
        return this.componentName;
    }

    public final boolean component2() {
        return this.isPreloadedFolder;
    }

    public final String component3() {
        return this.folderName;
    }

    public final int component4() {
        return this.pageIndex;
    }

    public final boolean component5() {
        return this.resultState;
    }

    public final PostPositionAppsData copy(String str, boolean z2, String str2, int i6, boolean z3) {
        k.m(str, ExternalMethodEvent.COMPONENT_NAME);
        k.m(str2, "folderName");
        return new PostPositionAppsData(str, z2, str2, i6, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PostPositionAppsData)) {
            return false;
        }
        PostPositionAppsData postPositionAppsData = (PostPositionAppsData) obj;
        return k.d(this.componentName, postPositionAppsData.componentName) && this.isPreloadedFolder == postPositionAppsData.isPreloadedFolder && k.d(this.folderName, postPositionAppsData.folderName) && this.pageIndex == postPositionAppsData.pageIndex && this.resultState == postPositionAppsData.resultState;
    }

    public final String getComponentName() {
        return this.componentName;
    }

    public final String getFolderName() {
        return this.folderName;
    }

    public final int getPageIndex() {
        return this.pageIndex;
    }

    public final boolean getResultState() {
        return this.resultState;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r0v7, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = this.componentName.hashCode() * 31;
        boolean z2 = this.isPreloadedFolder;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int iE = e.e(this.pageIndex, e.f(this.folderName, (iHashCode + r10) * 31, 31), 31);
        boolean z3 = this.resultState;
        return iE + (z3 ? 1 : z3);
    }

    public final boolean isPreloadedFolder() {
        return this.isPreloadedFolder;
    }

    public final void setResultState(boolean z2) {
        this.resultState = z2;
    }

    public String toString() {
        String str = this.componentName;
        boolean z2 = this.isPreloadedFolder;
        String str2 = this.folderName;
        int i6 = this.pageIndex;
        boolean z3 = this.resultState;
        StringBuilder sb2 = new StringBuilder("PostPositionAppsData(componentName=");
        sb2.append(str);
        sb2.append(", isPreloadedFolder=");
        sb2.append(z2);
        sb2.append(", folderName=");
        a.x(sb2, str2, ", pageIndex=", i6, ", resultState=");
        return a.n(sb2, z3, ")");
    }

    public /* synthetic */ PostPositionAppsData(String str, boolean z2, String str2, int i6, boolean z3, int i10, f fVar) {
        this(str, (i10 & 2) != 0 ? false : z2, str2, i6, (i10 & 16) != 0 ? false : z3);
    }
}
