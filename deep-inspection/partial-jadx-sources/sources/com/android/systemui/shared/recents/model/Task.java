package com.android.systemui.shared.recents.model;

import android.app.ActivityManager;
import android.app.TaskInfo;
import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.view.ViewDebug;
import com.android.internal.util.ArrayUtils;
import java.io.PrintWriter;
import java.util.Objects;
import zl.b;

/* JADX INFO: loaded from: classes.dex */
public class Task {
    public static final String TAG = "Task";
    public Rect appBounds;

    @ViewDebug.ExportedProperty(category = "recents")
    public int colorBackground;

    @ViewDebug.ExportedProperty(category = "recents")
    public int colorPrimary;
    public Drawable icon;

    @ViewDebug.ExportedProperty(category = "recents")
    public boolean isDockable;

    @ViewDebug.ExportedProperty(category = "recents")
    public boolean isLocked;

    @ViewDebug.ExportedProperty(deepExport = true, prefix = "key_")
    public TaskKey key;
    public ActivityManager.RecentTaskInfo.PersistedTaskSnapshotData lastSnapshotData;
    public Point positionInParent;
    public ActivityManager.TaskDescription taskDescription;
    public ThumbnailData thumbnail;

    @ViewDebug.ExportedProperty(category = "recents")
    @Deprecated
    public String title;

    @ViewDebug.ExportedProperty(category = "recents")
    public String titleDescription;

    @ViewDebug.ExportedProperty(category = "recents")
    public ComponentName topActivity;

    public Task() {
        this.lastSnapshotData = new ActivityManager.RecentTaskInfo.PersistedTaskSnapshotData();
    }

    public static Task from(TaskKey taskKey, TaskInfo taskInfo, boolean z2) {
        ActivityManager.TaskDescription taskDescription = taskInfo.taskDescription;
        return new Task(taskKey, taskDescription != null ? taskDescription.getPrimaryColor() : 0, taskDescription != null ? taskDescription.getBackgroundColor() : 0, taskInfo.supportsMultiWindow && ArrayUtils.contains(b.f26453g, taskInfo.getWindowingMode()) && (taskInfo.getActivityType() == 0 || ArrayUtils.contains(b.f26452f, taskInfo.getActivityType())), z2, taskDescription, taskInfo.topActivity);
    }

    public void dump(String str, PrintWriter printWriter) {
        printWriter.print(str);
        printWriter.print(this.key);
        if (!this.isDockable) {
            printWriter.print(" dockable=N");
        }
        if (this.isLocked) {
            printWriter.print(" locked=Y");
        }
        printWriter.print(" ");
        printWriter.print(this.title);
        printWriter.println();
    }

    public boolean equals(Object obj) {
        return this.key.equals(((Task) obj).key);
    }

    public TaskKey getKey() {
        return this.key;
    }

    public ComponentName getTopComponent() {
        ComponentName componentName = this.topActivity;
        return componentName != null ? componentName : this.key.baseIntent.getComponent();
    }

    public float getVisibleThumbnailRatio(boolean z2) {
        if (this.lastSnapshotData.taskSize == null || this.lastSnapshotData.contentInsets == null) {
            return 0.0f;
        }
        float f10 = this.lastSnapshotData.taskSize.x;
        float f11 = this.lastSnapshotData.taskSize.y;
        if (z2) {
            f10 -= this.lastSnapshotData.contentInsets.left + this.lastSnapshotData.contentInsets.right;
            f11 -= this.lastSnapshotData.contentInsets.top + this.lastSnapshotData.contentInsets.bottom;
        }
        return f10 / f11;
    }

    public void setLastSnapshotData(ActivityManager.RecentTaskInfo recentTaskInfo) {
        this.lastSnapshotData.set(recentTaskInfo.lastSnapshotData);
    }

    public String toString() {
        return "[" + this.key.toString() + "] " + this.title;
    }

    public Task(TaskKey taskKey) {
        this.lastSnapshotData = new ActivityManager.RecentTaskInfo.PersistedTaskSnapshotData();
        this.key = taskKey;
        this.taskDescription = new ActivityManager.TaskDescription();
    }

    public Task(Task task) {
        this(task.key, task.colorPrimary, task.colorBackground, task.isDockable, task.isLocked, task.taskDescription, task.topActivity);
        this.lastSnapshotData.set(task.lastSnapshotData);
        this.positionInParent = task.positionInParent;
        this.appBounds = task.appBounds;
    }

    @Deprecated
    public Task(TaskKey taskKey, int i6, int i10, boolean z2, boolean z3, ActivityManager.TaskDescription taskDescription, ComponentName componentName) {
        this.lastSnapshotData = new ActivityManager.RecentTaskInfo.PersistedTaskSnapshotData();
        this.key = taskKey;
        this.colorPrimary = i6;
        this.colorBackground = i10;
        this.taskDescription = taskDescription;
        this.isDockable = z2;
        this.isLocked = z3;
        this.topActivity = componentName;
    }

    public static class TaskKey implements Parcelable {
        public static final Parcelable.Creator<TaskKey> CREATOR = new Parcelable.Creator<TaskKey>() { // from class: com.android.systemui.shared.recents.model.Task.TaskKey.1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.Parcelable.Creator
            public TaskKey createFromParcel(Parcel parcel) {
                return TaskKey.readFromParcel(parcel);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.Parcelable.Creator
            public TaskKey[] newArray(int i6) {
                return new TaskKey[i6];
            }
        };
        public ComponentName baseActivity;

        @ViewDebug.ExportedProperty(category = "recents")
        public final Intent baseIntent;

        @ViewDebug.ExportedProperty(category = "recents")
        public final int displayId;

        /* JADX INFO: renamed from: id, reason: collision with root package name */
        @ViewDebug.ExportedProperty(category = "recents")
        public final int f4893id;

        @ViewDebug.ExportedProperty(category = "recents")
        public long lastActiveTime;
        private int mHashCode;
        public boolean originallySupportedSplitScreen;
        public final ComponentName sourceComponent;

        @ViewDebug.ExportedProperty(category = "recents")
        public final int userId;

        @ViewDebug.ExportedProperty(category = "recents")
        public int windowingMode;

        public TaskKey(TaskInfo taskInfo) {
            ComponentName componentName = taskInfo.origActivity;
            componentName = componentName == null ? taskInfo.realActivity : componentName;
            this.f4893id = taskInfo.taskId;
            this.windowingMode = taskInfo.configuration.windowConfiguration.getWindowingMode();
            this.baseIntent = taskInfo.baseIntent;
            this.sourceComponent = componentName;
            this.userId = taskInfo.userId;
            this.lastActiveTime = taskInfo.lastActiveTime;
            this.displayId = taskInfo.displayId;
            updateHashCode();
            this.originallySupportedSplitScreen = taskInfo.originallySupportedMultiWindow;
            this.baseActivity = taskInfo.baseActivity;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static TaskKey readFromParcel(Parcel parcel) {
            return new TaskKey(parcel.readInt(), parcel.readInt(), (Intent) parcel.readTypedObject(Intent.CREATOR), (ComponentName) parcel.readTypedObject(ComponentName.CREATOR), parcel.readInt(), parcel.readLong(), parcel.readInt(), parcel.readBoolean());
        }

        private void updateHashCode() {
            this.mHashCode = Objects.hash(Integer.valueOf(this.f4893id), Integer.valueOf(this.windowingMode), Integer.valueOf(this.userId));
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof TaskKey)) {
                return false;
            }
            TaskKey taskKey = (TaskKey) obj;
            return this.f4893id == taskKey.f4893id && this.windowingMode == taskKey.windowingMode && this.userId == taskKey.userId;
        }

        public ComponentName getComponent() {
            return this.baseIntent.getComponent();
        }

        public int getId() {
            return this.f4893id;
        }

        public String getPackageName() {
            return this.baseIntent.getComponent() != null ? this.baseIntent.getComponent().getPackageName() : this.baseIntent.getPackage();
        }

        public int hashCode() {
            return this.mHashCode;
        }

        public void setWindowingMode(int i6) {
            this.windowingMode = i6;
            updateHashCode();
        }

        public String toString() {
            return "id=" + this.f4893id + " windowingMode=" + this.windowingMode + " user=" + this.userId + " lastActiveTime=" + this.lastActiveTime;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i6) {
            parcel.writeInt(this.f4893id);
            parcel.writeInt(this.windowingMode);
            parcel.writeTypedObject(this.baseIntent, i6);
            parcel.writeInt(this.userId);
            parcel.writeLong(this.lastActiveTime);
            parcel.writeInt(this.displayId);
            parcel.writeTypedObject(this.sourceComponent, i6);
            parcel.writeBoolean(this.originallySupportedSplitScreen);
        }

        public TaskKey(int i6, int i10, Intent intent, ComponentName componentName, int i11, long j10) {
            this.f4893id = i6;
            this.windowingMode = i10;
            this.baseIntent = intent;
            this.sourceComponent = componentName;
            this.userId = i11;
            this.lastActiveTime = j10;
            this.displayId = 0;
            updateHashCode();
        }

        public TaskKey(int i6, int i10, Intent intent, ComponentName componentName, int i11, long j10, int i12) {
            this.f4893id = i6;
            this.windowingMode = i10;
            this.baseIntent = intent;
            this.sourceComponent = componentName;
            this.userId = i11;
            this.lastActiveTime = j10;
            this.displayId = i12;
            updateHashCode();
        }

        public TaskKey(int i6, int i10, Intent intent, ComponentName componentName, int i11, long j10, int i12, boolean z2) {
            this(i6, i10, intent, componentName, i11, j10, i12);
            this.originallySupportedSplitScreen = z2;
        }
    }
}
