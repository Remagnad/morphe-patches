package com.honeyspace.ui.common.taskScene;

import android.graphics.Bitmap;
import android.graphics.Rect;
import com.android.systemui.shared.recents.model.ThumbnailData;
import gi.k;
import i4.e;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskSceneData {
    private final boolean appLocked;
    private final int appearance;
    private final Rect insets;
    private final boolean isRealSnapshot;
    private final boolean isTranslucent;
    private final Rect letterboxInsets;
    private final int orientation;
    private final boolean reducedResolution;
    private final int rotation;
    private final float scale;
    private final long snapshotId;
    private final Bitmap thumbnail;
    private final int windowingMode;

    public TaskSceneData(Bitmap bitmap, int i6, int i10, Rect rect, Rect rect2, boolean z2, boolean z3, boolean z9, int i11, int i12, float f10, long j10, boolean z10) {
        k.m(rect, "insets");
        k.m(rect2, "letterboxInsets");
        this.thumbnail = bitmap;
        this.orientation = i6;
        this.rotation = i10;
        this.insets = rect;
        this.letterboxInsets = rect2;
        this.reducedResolution = z2;
        this.isRealSnapshot = z3;
        this.isTranslucent = z9;
        this.windowingMode = i11;
        this.appearance = i12;
        this.scale = f10;
        this.snapshotId = j10;
        this.appLocked = z10;
    }

    public final Bitmap component1() {
        return this.thumbnail;
    }

    public final int component10() {
        return this.appearance;
    }

    public final float component11() {
        return this.scale;
    }

    public final long component12() {
        return this.snapshotId;
    }

    public final boolean component13() {
        return this.appLocked;
    }

    public final int component2() {
        return this.orientation;
    }

    public final int component3() {
        return this.rotation;
    }

    public final Rect component4() {
        return this.insets;
    }

    public final Rect component5() {
        return this.letterboxInsets;
    }

    public final boolean component6() {
        return this.reducedResolution;
    }

    public final boolean component7() {
        return this.isRealSnapshot;
    }

    public final boolean component8() {
        return this.isTranslucent;
    }

    public final int component9() {
        return this.windowingMode;
    }

    public final TaskSceneData copy(Bitmap bitmap, int i6, int i10, Rect rect, Rect rect2, boolean z2, boolean z3, boolean z9, int i11, int i12, float f10, long j10, boolean z10) {
        k.m(rect, "insets");
        k.m(rect2, "letterboxInsets");
        return new TaskSceneData(bitmap, i6, i10, rect, rect2, z2, z3, z9, i11, i12, f10, j10, z10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof TaskSceneData)) {
            return false;
        }
        TaskSceneData taskSceneData = (TaskSceneData) obj;
        return k.d(this.thumbnail, taskSceneData.thumbnail) && this.orientation == taskSceneData.orientation && this.rotation == taskSceneData.rotation && k.d(this.insets, taskSceneData.insets) && k.d(this.letterboxInsets, taskSceneData.letterboxInsets) && this.reducedResolution == taskSceneData.reducedResolution && this.isRealSnapshot == taskSceneData.isRealSnapshot && this.isTranslucent == taskSceneData.isTranslucent && this.windowingMode == taskSceneData.windowingMode && this.appearance == taskSceneData.appearance && Float.compare(this.scale, taskSceneData.scale) == 0 && this.snapshotId == taskSceneData.snapshotId && this.appLocked == taskSceneData.appLocked;
    }

    public final boolean getAppLocked() {
        return this.appLocked;
    }

    public final int getAppearance() {
        return this.appearance;
    }

    public final Rect getInsets() {
        return this.insets;
    }

    public final Rect getLetterboxInsets() {
        return this.letterboxInsets;
    }

    public final int getOrientation() {
        return this.orientation;
    }

    public final boolean getReducedResolution() {
        return this.reducedResolution;
    }

    public final int getRotation() {
        return this.rotation;
    }

    public final float getScale() {
        return this.scale;
    }

    public final long getSnapshotId() {
        return this.snapshotId;
    }

    public final Bitmap getThumbnail() {
        return this.thumbnail;
    }

    public final int getWindowingMode() {
        return this.windowingMode;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r0v12, types: [int] */
    /* JADX WARN: Type inference failed for: r0v14, types: [int] */
    /* JADX WARN: Type inference failed for: r0v20, types: [int] */
    /* JADX WARN: Type inference failed for: r1v11, types: [int] */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v7, types: [int] */
    /* JADX WARN: Type inference failed for: r1v9, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public int hashCode() {
        Bitmap bitmap = this.thumbnail;
        int iHashCode = (this.letterboxInsets.hashCode() + ((this.insets.hashCode() + e.e(this.rotation, e.e(this.orientation, (bitmap == null ? 0 : bitmap.hashCode()) * 31, 31), 31)) * 31)) * 31;
        boolean z2 = this.reducedResolution;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean z3 = this.isRealSnapshot;
        ?? r11 = z3;
        if (z3) {
            r11 = 1;
        }
        int i10 = (i6 + r11) * 31;
        boolean z9 = this.isTranslucent;
        ?? r12 = z9;
        if (z9) {
            r12 = 1;
        }
        int iH = android.support.v4.media.e.h(this.snapshotId, android.support.v4.media.e.g(this.scale, e.e(this.appearance, e.e(this.windowingMode, (i10 + r12) * 31, 31), 31), 31), 31);
        boolean z10 = this.appLocked;
        return iH + (z10 ? 1 : z10);
    }

    public final boolean isRealSnapshot() {
        return this.isRealSnapshot;
    }

    public final boolean isTranslucent() {
        return this.isTranslucent;
    }

    public String toString() {
        Bitmap bitmap = this.thumbnail;
        int i6 = this.orientation;
        int i10 = this.rotation;
        Rect rect = this.insets;
        Rect rect2 = this.letterboxInsets;
        boolean z2 = this.reducedResolution;
        boolean z3 = this.isRealSnapshot;
        boolean z9 = this.isTranslucent;
        int i11 = this.windowingMode;
        int i12 = this.appearance;
        float f10 = this.scale;
        long j10 = this.snapshotId;
        boolean z10 = this.appLocked;
        StringBuilder sb2 = new StringBuilder("TaskSceneData(thumbnail=");
        sb2.append(bitmap);
        sb2.append(", orientation=");
        sb2.append(i6);
        sb2.append(", rotation=");
        sb2.append(i10);
        sb2.append(", insets=");
        sb2.append(rect);
        sb2.append(", letterboxInsets=");
        sb2.append(rect2);
        sb2.append(", reducedResolution=");
        sb2.append(z2);
        sb2.append(", isRealSnapshot=");
        e.v(sb2, z3, ", isTranslucent=", z9, ", windowingMode=");
        e.u(sb2, i11, ", appearance=", i12, ", scale=");
        sb2.append(f10);
        sb2.append(", snapshotId=");
        sb2.append(j10);
        sb2.append(", appLocked=");
        sb2.append(z10);
        sb2.append(")");
        return sb2.toString();
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public TaskSceneData(ThumbnailData thumbnailData) {
        k.m(thumbnailData, "thumbnailData");
        Bitmap bitmap = thumbnailData.thumbnail;
        int i6 = thumbnailData.orientation;
        int i10 = thumbnailData.rotation;
        Rect rect = thumbnailData.insets;
        k.l(rect, "thumbnailData.insets");
        Rect rect2 = thumbnailData.letterboxInsets;
        k.l(rect2, "thumbnailData.letterboxInsets");
        this(bitmap, i6, i10, rect, rect2, thumbnailData.reducedResolution, thumbnailData.isRealSnapshot, thumbnailData.isTranslucent, thumbnailData.windowingMode, thumbnailData.appearance, thumbnailData.scale, thumbnailData.snapshotId, false);
    }
}
