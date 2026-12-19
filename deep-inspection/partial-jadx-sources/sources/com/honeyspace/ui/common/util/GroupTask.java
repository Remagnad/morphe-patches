package com.honeyspace.ui.common.util;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import cn.n;
import com.android.systemui.shared.launcher.KeyguardManagerCompat;
import com.android.systemui.shared.recents.model.Task;
import com.android.wm.shell.util.GroupedRecentTaskInfo;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class GroupTask implements LogTag {
    public static final Companion Companion = new Companion(null);
    private final List<Boolean> isCoverLauncherTask;
    private final boolean isRunning;
    private final SplitBounds splitBounds;
    private final String tag;
    private final List<Task> tasks;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        private final SplitBounds convertSplitBounds(com.android.wm.shell.util.SplitBounds splitBounds, int i6) {
            return splitBounds == null ? new SplitBounds(i6) : new SplitBounds(splitBounds);
        }

        public final List<GroupTask> convertTaskList(List<? extends GroupedRecentTaskInfo> list, Context context) {
            k.m(list, "rawTasks");
            k.m(context, "context");
            GroupTask$Companion$convertTaskList$isDeviceLocked$1 groupTask$Companion$convertTaskList$isDeviceLocked$1 = new GroupTask$Companion$convertTaskList$isDeviceLocked$1(new LinkedHashMap(), new KeyguardManagerCompat(context));
            ArrayList arrayList = new ArrayList(n.u0(list, 10));
            for (GroupedRecentTaskInfo groupedRecentTaskInfo : list) {
                List<ActivityManager.RecentTaskInfo> taskInfoList = groupedRecentTaskInfo.getTaskInfoList();
                k.l(taskInfoList, "it.taskInfoList");
                ArrayList arrayList2 = new ArrayList(n.u0(taskInfoList, 10));
                for (ActivityManager.RecentTaskInfo recentTaskInfo : taskInfoList) {
                    Task.TaskKey taskKey = new Task.TaskKey(recentTaskInfo);
                    Task taskFrom = Task.from(taskKey, recentTaskInfo, ((Boolean) groupTask$Companion$convertTaskList$isDeviceLocked$1.invoke(Integer.valueOf(taskKey.userId))).booleanValue());
                    taskFrom.setLastSnapshotData(recentTaskInfo);
                    arrayList2.add(taskFrom);
                }
                SplitBounds splitBoundsConvertSplitBounds = GroupTask.Companion.convertSplitBounds(groupedRecentTaskInfo.getSplitBounds(), groupedRecentTaskInfo.getTaskInfoList().get(0).taskId);
                boolean z2 = groupedRecentTaskInfo.getTaskInfo1().isRunning;
                List<ActivityManager.RecentTaskInfo> taskInfoList2 = groupedRecentTaskInfo.getTaskInfoList();
                k.l(taskInfoList2, "it.taskInfoList");
                arrayList.add(new GroupTask(arrayList2, splitBoundsConvertSplitBounds, z2, GroupTaskKt.isCoverScreenTask(taskInfoList2)));
            }
            return arrayList;
        }
    }

    public GroupTask(List<? extends Task> list, SplitBounds splitBounds, boolean z2, List<Boolean> list2) {
        k.m(list, "tasks");
        k.m(splitBounds, "splitBounds");
        k.m(list2, "isCoverLauncherTask");
        this.splitBounds = splitBounds;
        this.isRunning = z2;
        this.isCoverLauncherTask = list2;
        this.tag = "GroupTask";
        this.tasks = m.R0(list, new Comparator() { // from class: com.honeyspace.ui.common.util.GroupTask$special$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t10, T t11) {
                int i6;
                int i10 = ((Task) t10).key.f4893id;
                int i11 = 2;
                if (i10 == this.this$0.getSplitBounds().getLeftTopTaskId()) {
                    i6 = 0;
                } else if (i10 == this.this$0.getSplitBounds().getRightBottomTaskId()) {
                    i6 = 1;
                } else {
                    i6 = i10 == this.this$0.getSplitBounds().getCellTaskId() ? 2 : Integer.MAX_VALUE;
                }
                Integer numValueOf = Integer.valueOf(i6);
                int i12 = ((Task) t11).key.f4893id;
                if (i12 == this.this$0.getSplitBounds().getLeftTopTaskId()) {
                    i11 = 0;
                } else if (i12 == this.this$0.getSplitBounds().getRightBottomTaskId()) {
                    i11 = 1;
                } else if (i12 != this.this$0.getSplitBounds().getCellTaskId()) {
                    i11 = Integer.MAX_VALUE;
                }
                return k.q(numValueOf, Integer.valueOf(i11));
            }
        });
    }

    public final boolean containsTask(String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        List<Task> list = this.tasks;
        if ((list instanceof Collection) && list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            ComponentName component = ((Task) it.next()).key.baseIntent.getComponent();
            if (k.d(component != null ? component.getPackageName() : null, str)) {
                return true;
            }
        }
        return false;
    }

    public final SplitBounds getSplitBounds() {
        return this.splitBounds;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Task getTask1() {
        return this.tasks.get(0);
    }

    public final Task getTask2() {
        return (Task) m.J0(1, this.tasks);
    }

    public final Task getTask3() {
        return (Task) m.J0(2, this.tasks);
    }

    public final List<Task> getTasks() {
        return this.tasks;
    }

    public final boolean hasMultipleTasks() {
        return this.tasks.size() > 1;
    }

    public final List<Boolean> isCoverLauncherTask() {
        return this.isCoverLauncherTask;
    }

    public final boolean isRunning() {
        return this.isRunning;
    }

    public final boolean isTaskEquals(List<? extends Task> list) {
        k.m(list, "taskList");
        if (this.tasks.size() != list.size()) {
            return false;
        }
        int size = this.tasks.size();
        for (int i6 = 0; i6 < size; i6++) {
            if (!this.tasks.get(i6).key.getPackageName().equals(list.get(i6).key.getPackageName())) {
                return false;
            }
        }
        return true;
    }

    public String toString() {
        List<Task> list = this.tasks;
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            Task task = (Task) obj;
            arrayList.add("\n Task" + i10 + " : " + task + ", isCoverLauncherTask = " + this.isCoverLauncherTask.get(i6) + ", isLocked = " + task.isLocked + " - " + task.key.getPackageName());
            i6 = i10;
        }
        return "GroupTask " + arrayList;
    }
}
