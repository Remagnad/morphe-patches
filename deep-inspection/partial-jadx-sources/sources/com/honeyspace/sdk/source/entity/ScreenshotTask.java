package com.honeyspace.sdk.source.entity;

import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ScreenshotTask extends GestureEvent {
    private final boolean isPreloadData;
    private final List<Integer> taskIdList;
    private final List<ThumbnailData> thumbnailDataList;

    public /* synthetic */ ScreenshotTask(List list, List list2, boolean z2, int i6, f fVar) {
        this(list, list2, (i6 & 4) != 0 ? false : z2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ScreenshotTask copy$default(ScreenshotTask screenshotTask, List list, List list2, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            list = screenshotTask.thumbnailDataList;
        }
        if ((i6 & 2) != 0) {
            list2 = screenshotTask.taskIdList;
        }
        if ((i6 & 4) != 0) {
            z2 = screenshotTask.isPreloadData;
        }
        return screenshotTask.copy(list, list2, z2);
    }

    public final List<ThumbnailData> component1() {
        return this.thumbnailDataList;
    }

    public final List<Integer> component2() {
        return this.taskIdList;
    }

    public final boolean component3() {
        return this.isPreloadData;
    }

    public final ScreenshotTask copy(List<? extends ThumbnailData> list, List<Integer> list2, boolean z2) {
        k.m(list, "thumbnailDataList");
        k.m(list2, "taskIdList");
        return new ScreenshotTask(list, list2, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ScreenshotTask)) {
            return false;
        }
        ScreenshotTask screenshotTask = (ScreenshotTask) obj;
        return k.d(this.thumbnailDataList, screenshotTask.thumbnailDataList) && k.d(this.taskIdList, screenshotTask.taskIdList) && this.isPreloadData == screenshotTask.isPreloadData;
    }

    public final List<Integer> getTaskIdList() {
        return this.taskIdList;
    }

    public final List<ThumbnailData> getThumbnailDataList() {
        return this.thumbnailDataList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public int hashCode() {
        int iD = a.d(this.taskIdList, this.thumbnailDataList.hashCode() * 31, 31);
        boolean z2 = this.isPreloadData;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iD + r10;
    }

    public final boolean isPreloadData() {
        return this.isPreloadData;
    }

    public String toString() {
        List<ThumbnailData> list = this.thumbnailDataList;
        List<Integer> list2 = this.taskIdList;
        boolean z2 = this.isPreloadData;
        StringBuilder sb2 = new StringBuilder("ScreenshotTask(thumbnailDataList=");
        sb2.append(list);
        sb2.append(", taskIdList=");
        sb2.append(list2);
        sb2.append(", isPreloadData=");
        return a.n(sb2, z2, ")");
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public ScreenshotTask(List<? extends ThumbnailData> list, List<Integer> list2, boolean z2) {
        super(null);
        k.m(list, "thumbnailDataList");
        k.m(list2, "taskIdList");
        this.thumbnailDataList = list;
        this.taskIdList = list2;
        this.isPreloadData = z2;
    }
}
