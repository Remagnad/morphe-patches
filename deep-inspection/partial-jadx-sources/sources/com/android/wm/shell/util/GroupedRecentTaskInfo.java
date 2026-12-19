package com.android.wm.shell.util;

import android.app.ActivityManager;
import android.app.WindowConfiguration;
import android.content.Intent;
import android.os.Parcel;
import android.os.Parcelable;
import com.android.systemui.shared.recents.model.Task;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class GroupedRecentTaskInfo implements Parcelable {
    public static final Parcelable.Creator<GroupedRecentTaskInfo> CREATOR = new Parcelable.Creator<GroupedRecentTaskInfo>() { // from class: com.android.wm.shell.util.GroupedRecentTaskInfo.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public GroupedRecentTaskInfo createFromParcel(Parcel parcel) {
            return new GroupedRecentTaskInfo(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public GroupedRecentTaskInfo[] newArray(int i6) {
            return new GroupedRecentTaskInfo[i6];
        }
    };
    public static final int TYPE_FREEFORM = 3;
    public static final int TYPE_SINGLE = 1;
    public static final int TYPE_SPLIT = 2;
    private final SplitBounds mSplitBounds;
    private final ActivityManager.RecentTaskInfo[] mTasks;
    private final int mType;

    public @interface GroupType {
    }

    private GroupedRecentTaskInfo(ActivityManager.RecentTaskInfo[] recentTaskInfoArr, SplitBounds splitBounds, int i6) {
        this.mTasks = recentTaskInfoArr;
        this.mSplitBounds = splitBounds;
        this.mType = i6;
    }

    public static GroupedRecentTaskInfo forFreeformTasks(ActivityManager.RecentTaskInfo... recentTaskInfoArr) {
        return new GroupedRecentTaskInfo(recentTaskInfoArr, null, 3);
    }

    public static GroupedRecentTaskInfo forSingleTask(ActivityManager.RecentTaskInfo recentTaskInfo) {
        return new GroupedRecentTaskInfo(new ActivityManager.RecentTaskInfo[]{recentTaskInfo}, null, 1);
    }

    public static GroupedRecentTaskInfo forSplitTasks(ActivityManager.RecentTaskInfo recentTaskInfo, ActivityManager.RecentTaskInfo recentTaskInfo2, SplitBounds splitBounds) {
        return new GroupedRecentTaskInfo(new ActivityManager.RecentTaskInfo[]{recentTaskInfo, recentTaskInfo2}, splitBounds, 2);
    }

    private String getTaskInfo(ActivityManager.RecentTaskInfo recentTaskInfo) {
        String str;
        if (recentTaskInfo == null) {
            return null;
        }
        WindowConfiguration windowConfiguration = recentTaskInfo.getConfiguration().windowConfiguration;
        StringBuilder sb2 = new StringBuilder("id=");
        sb2.append(recentTaskInfo.taskId);
        sb2.append(" baseIntent=");
        Intent intent = recentTaskInfo.baseIntent;
        sb2.append(intent != null ? intent.getComponent() : "null");
        sb2.append(" winMode=");
        sb2.append(WindowConfiguration.windowingModeToString(recentTaskInfo.getWindowingMode()));
        if (windowConfiguration.getStage() != 0) {
            str = " stage=" + WindowConfiguration.stageConfigToString(windowConfiguration.getStage());
        } else {
            str = "";
        }
        sb2.append(str);
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public SplitBounds getSplitBounds() {
        return this.mSplitBounds;
    }

    public ActivityManager.RecentTaskInfo getTaskInfo1() {
        return this.mTasks[0];
    }

    public ActivityManager.RecentTaskInfo getTaskInfo2() {
        ActivityManager.RecentTaskInfo[] recentTaskInfoArr = this.mTasks;
        if (recentTaskInfoArr.length > 1) {
            return recentTaskInfoArr[1];
        }
        return null;
    }

    public ActivityManager.RecentTaskInfo getTaskInfo3() {
        ActivityManager.RecentTaskInfo[] recentTaskInfoArr = this.mTasks;
        if (recentTaskInfoArr.length > 2) {
            return recentTaskInfoArr[2];
        }
        return null;
    }

    public List<ActivityManager.RecentTaskInfo> getTaskInfoList() {
        return Arrays.asList(this.mTasks);
    }

    public int getType() {
        return this.mType;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder();
        int i6 = 0;
        while (i6 < this.mTasks.length) {
            if (i6 == 0) {
                sb2.append(Task.TAG);
            } else {
                sb2.append(", Task");
            }
            int i10 = i6 + 1;
            sb2.append(i10);
            sb2.append(": ");
            sb2.append(getTaskInfo(this.mTasks[i6]));
            i6 = i10;
        }
        if (this.mSplitBounds != null) {
            sb2.append(", SplitBounds: ");
            sb2.append(this.mSplitBounds);
        }
        sb2.append(", Type=");
        int i11 = this.mType;
        if (i11 == 1) {
            sb2.append("TYPE_SINGLE");
        } else if (i11 == 2) {
            sb2.append("TYPE_SPLIT");
        } else if (i11 == 3) {
            sb2.append("TYPE_FREEFORM");
        }
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        parcel.writeTypedArray(this.mTasks, i6);
        parcel.writeTypedObject(this.mSplitBounds, i6);
        parcel.writeInt(this.mType);
    }

    public static GroupedRecentTaskInfo forSplitTasks(ActivityManager.RecentTaskInfo recentTaskInfo, ActivityManager.RecentTaskInfo recentTaskInfo2, ActivityManager.RecentTaskInfo recentTaskInfo3, SplitBounds splitBounds) {
        return new GroupedRecentTaskInfo(new ActivityManager.RecentTaskInfo[]{recentTaskInfo, recentTaskInfo2, recentTaskInfo3}, splitBounds, 2);
    }

    public GroupedRecentTaskInfo(Parcel parcel) {
        this.mTasks = (ActivityManager.RecentTaskInfo[]) parcel.createTypedArray(ActivityManager.RecentTaskInfo.CREATOR);
        this.mSplitBounds = (SplitBounds) parcel.readTypedObject(SplitBounds.CREATOR);
        this.mType = parcel.readInt();
    }
}
