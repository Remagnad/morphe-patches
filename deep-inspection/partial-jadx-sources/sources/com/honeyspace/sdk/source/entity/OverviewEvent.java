package com.honeyspace.sdk.source.entity;

import androidx.appcompat.widget.b3;

/* JADX INFO: loaded from: classes.dex */
public interface OverviewEvent {

    public static final class AssistantAvailable implements OverviewEvent {
        private final boolean available;
        private final boolean longPressHomeEnabled;

        public AssistantAvailable(boolean z2, boolean z3) {
            this.available = z2;
            this.longPressHomeEnabled = z3;
        }

        public static /* synthetic */ AssistantAvailable copy$default(AssistantAvailable assistantAvailable, boolean z2, boolean z3, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = assistantAvailable.available;
            }
            if ((i6 & 2) != 0) {
                z3 = assistantAvailable.longPressHomeEnabled;
            }
            return assistantAvailable.copy(z2, z3);
        }

        public final boolean component1() {
            return this.available;
        }

        public final boolean component2() {
            return this.longPressHomeEnabled;
        }

        public final AssistantAvailable copy(boolean z2, boolean z3) {
            return new AssistantAvailable(z2, z3);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof AssistantAvailable)) {
                return false;
            }
            AssistantAvailable assistantAvailable = (AssistantAvailable) obj;
            return this.available == assistantAvailable.available && this.longPressHomeEnabled == assistantAvailable.longPressHomeEnabled;
        }

        public final boolean getAvailable() {
            return this.available;
        }

        public final boolean getLongPressHomeEnabled() {
            return this.longPressHomeEnabled;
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
            boolean z2 = this.available;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            int i6 = r10 * 31;
            boolean z3 = this.longPressHomeEnabled;
            return i6 + (z3 ? 1 : z3);
        }

        public String toString() {
            return "AssistantAvailable(available=" + this.available + ", longPressHomeEnabled=" + this.longPressHomeEnabled + ")";
        }
    }

    public static final class ExecuteSearcle implements OverviewEvent {
        public static final ExecuteSearcle INSTANCE = new ExecuteSearcle();

        private ExecuteSearcle() {
        }
    }

    public static final class FGSNumChanged implements OverviewEvent {
        private final int fgsNum;

        public FGSNumChanged(int i6) {
            this.fgsNum = i6;
        }

        public static /* synthetic */ FGSNumChanged copy$default(FGSNumChanged fGSNumChanged, int i6, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = fGSNumChanged.fgsNum;
            }
            return fGSNumChanged.copy(i6);
        }

        public final int component1() {
            return this.fgsNum;
        }

        public final FGSNumChanged copy(int i6) {
            return new FGSNumChanged(i6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof FGSNumChanged) && this.fgsNum == ((FGSNumChanged) obj).fgsNum;
        }

        public final int getFgsNum() {
            return this.fgsNum;
        }

        public int hashCode() {
            return Integer.hashCode(this.fgsNum);
        }

        public String toString() {
            return b3.d("FGSNumChanged(fgsNum=", this.fgsNum, ")");
        }
    }

    public static final class FinishOverview implements OverviewEvent {
        public static final FinishOverview INSTANCE = new FinishOverview();

        private FinishOverview() {
        }
    }

    public static final class FloatingTaskbarGestureProgressChanged implements OverviewEvent {
        private final float progress;

        public FloatingTaskbarGestureProgressChanged(float f10) {
            this.progress = f10;
        }

        public static /* synthetic */ FloatingTaskbarGestureProgressChanged copy$default(FloatingTaskbarGestureProgressChanged floatingTaskbarGestureProgressChanged, float f10, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                f10 = floatingTaskbarGestureProgressChanged.progress;
            }
            return floatingTaskbarGestureProgressChanged.copy(f10);
        }

        public final float component1() {
            return this.progress;
        }

        public final FloatingTaskbarGestureProgressChanged copy(float f10) {
            return new FloatingTaskbarGestureProgressChanged(f10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof FloatingTaskbarGestureProgressChanged) && Float.compare(this.progress, ((FloatingTaskbarGestureProgressChanged) obj).progress) == 0;
        }

        public final float getProgress() {
            return this.progress;
        }

        public int hashCode() {
            return Float.hashCode(this.progress);
        }

        public String toString() {
            return "FloatingTaskbarGestureProgressChanged(progress=" + this.progress + ")";
        }
    }

    public static final class Initialized implements OverviewEvent {
        public static final Initialized INSTANCE = new Initialized();

        private Initialized() {
        }
    }

    public static final class NotifyPayInfo implements OverviewEvent {
        private final boolean isShowing;
        private final int width;

        public NotifyPayInfo(boolean z2, int i6) {
            this.isShowing = z2;
            this.width = i6;
        }

        public static /* synthetic */ NotifyPayInfo copy$default(NotifyPayInfo notifyPayInfo, boolean z2, int i6, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                z2 = notifyPayInfo.isShowing;
            }
            if ((i10 & 2) != 0) {
                i6 = notifyPayInfo.width;
            }
            return notifyPayInfo.copy(z2, i6);
        }

        public final boolean component1() {
            return this.isShowing;
        }

        public final int component2() {
            return this.width;
        }

        public final NotifyPayInfo copy(boolean z2, int i6) {
            return new NotifyPayInfo(z2, i6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof NotifyPayInfo)) {
                return false;
            }
            NotifyPayInfo notifyPayInfo = (NotifyPayInfo) obj;
            return this.isShowing == notifyPayInfo.isShowing && this.width == notifyPayInfo.width;
        }

        public final int getWidth() {
            return this.width;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [int] */
        /* JADX WARN: Type inference failed for: r0v3 */
        /* JADX WARN: Type inference failed for: r0v4 */
        public int hashCode() {
            boolean z2 = this.isShowing;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return Integer.hashCode(this.width) + (r10 * 31);
        }

        public final boolean isShowing() {
            return this.isShowing;
        }

        public String toString() {
            return "NotifyPayInfo(isShowing=" + this.isShowing + ", width=" + this.width + ")";
        }
    }

    public static final class OverviewHidden implements OverviewEvent {
        private final boolean triggeredFromAltTab;
        private final boolean triggeredFromHomeKey;

        public OverviewHidden(boolean z2, boolean z3) {
            this.triggeredFromAltTab = z2;
            this.triggeredFromHomeKey = z3;
        }

        public static /* synthetic */ OverviewHidden copy$default(OverviewHidden overviewHidden, boolean z2, boolean z3, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = overviewHidden.triggeredFromAltTab;
            }
            if ((i6 & 2) != 0) {
                z3 = overviewHidden.triggeredFromHomeKey;
            }
            return overviewHidden.copy(z2, z3);
        }

        public final boolean component1() {
            return this.triggeredFromAltTab;
        }

        public final boolean component2() {
            return this.triggeredFromHomeKey;
        }

        public final OverviewHidden copy(boolean z2, boolean z3) {
            return new OverviewHidden(z2, z3);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof OverviewHidden)) {
                return false;
            }
            OverviewHidden overviewHidden = (OverviewHidden) obj;
            return this.triggeredFromAltTab == overviewHidden.triggeredFromAltTab && this.triggeredFromHomeKey == overviewHidden.triggeredFromHomeKey;
        }

        public final boolean getTriggeredFromAltTab() {
            return this.triggeredFromAltTab;
        }

        public final boolean getTriggeredFromHomeKey() {
            return this.triggeredFromHomeKey;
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
            boolean z2 = this.triggeredFromAltTab;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            int i6 = r10 * 31;
            boolean z3 = this.triggeredFromHomeKey;
            return i6 + (z3 ? 1 : z3);
        }

        public String toString() {
            return "OverviewHidden(triggeredFromAltTab=" + this.triggeredFromAltTab + ", triggeredFromHomeKey=" + this.triggeredFromHomeKey + ")";
        }
    }

    public static final class OverviewShown implements OverviewEvent {
        private final boolean triggeredFromAltTab;

        public OverviewShown(boolean z2) {
            this.triggeredFromAltTab = z2;
        }

        public static /* synthetic */ OverviewShown copy$default(OverviewShown overviewShown, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = overviewShown.triggeredFromAltTab;
            }
            return overviewShown.copy(z2);
        }

        public final boolean component1() {
            return this.triggeredFromAltTab;
        }

        public final OverviewShown copy(boolean z2) {
            return new OverviewShown(z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof OverviewShown) && this.triggeredFromAltTab == ((OverviewShown) obj).triggeredFromAltTab;
        }

        public final boolean getTriggeredFromAltTab() {
            return this.triggeredFromAltTab;
        }

        public int hashCode() {
            boolean z2 = this.triggeredFromAltTab;
            if (z2) {
                return 1;
            }
            return z2 ? 1 : 0;
        }

        public String toString() {
            return "OverviewShown(triggeredFromAltTab=" + this.triggeredFromAltTab + ")";
        }
    }

    public static final class OverviewToggleEvent implements OverviewEvent {
        public static final OverviewToggleEvent INSTANCE = new OverviewToggleEvent();

        private OverviewToggleEvent() {
        }
    }

    public static final class PipStart implements OverviewEvent {
        private final int taskId;

        public PipStart(int i6) {
            this.taskId = i6;
        }

        public static /* synthetic */ PipStart copy$default(PipStart pipStart, int i6, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = pipStart.taskId;
            }
            return pipStart.copy(i6);
        }

        public final int component1() {
            return this.taskId;
        }

        public final PipStart copy(int i6) {
            return new PipStart(i6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof PipStart) && this.taskId == ((PipStart) obj).taskId;
        }

        public final int getTaskId() {
            return this.taskId;
        }

        public int hashCode() {
            return Integer.hashCode(this.taskId);
        }

        public String toString() {
            return b3.d("PipStart(taskId=", this.taskId, ")");
        }
    }

    public static final class ScreenTurningOff implements OverviewEvent {
        public static final ScreenTurningOff INSTANCE = new ScreenTurningOff();

        private ScreenTurningOff() {
        }
    }

    public static final class SystemUiStateChanged implements OverviewEvent {
        private final long stateFlags;

        public SystemUiStateChanged(long j10) {
            this.stateFlags = j10;
        }

        public static /* synthetic */ SystemUiStateChanged copy$default(SystemUiStateChanged systemUiStateChanged, long j10, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                j10 = systemUiStateChanged.stateFlags;
            }
            return systemUiStateChanged.copy(j10);
        }

        public final long component1() {
            return this.stateFlags;
        }

        public final SystemUiStateChanged copy(long j10) {
            return new SystemUiStateChanged(j10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof SystemUiStateChanged) && this.stateFlags == ((SystemUiStateChanged) obj).stateFlags;
        }

        public final long getStateFlags() {
            return this.stateFlags;
        }

        public int hashCode() {
            return Long.hashCode(this.stateFlags);
        }

        public String toString() {
            return "SystemUiStateChanged(stateFlags=" + this.stateFlags + ")";
        }
    }

    public static final class TaskbarSizeChanged implements OverviewEvent {
        private final int size;

        public TaskbarSizeChanged(int i6) {
            this.size = i6;
        }

        public static /* synthetic */ TaskbarSizeChanged copy$default(TaskbarSizeChanged taskbarSizeChanged, int i6, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = taskbarSizeChanged.size;
            }
            return taskbarSizeChanged.copy(i6);
        }

        public final int component1() {
            return this.size;
        }

        public final TaskbarSizeChanged copy(int i6) {
            return new TaskbarSizeChanged(i6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof TaskbarSizeChanged) && this.size == ((TaskbarSizeChanged) obj).size;
        }

        public final int getSize() {
            return this.size;
        }

        public int hashCode() {
            return Integer.hashCode(this.size);
        }

        public String toString() {
            return b3.d("TaskbarSizeChanged(size=", this.size, ")");
        }
    }

    public static final class TouchpadSwipeWithThreeFinger implements OverviewEvent {
        private final boolean direction;

        public TouchpadSwipeWithThreeFinger(boolean z2) {
            this.direction = z2;
        }

        public static /* synthetic */ TouchpadSwipeWithThreeFinger copy$default(TouchpadSwipeWithThreeFinger touchpadSwipeWithThreeFinger, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = touchpadSwipeWithThreeFinger.direction;
            }
            return touchpadSwipeWithThreeFinger.copy(z2);
        }

        public final boolean component1() {
            return this.direction;
        }

        public final TouchpadSwipeWithThreeFinger copy(boolean z2) {
            return new TouchpadSwipeWithThreeFinger(z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof TouchpadSwipeWithThreeFinger) && this.direction == ((TouchpadSwipeWithThreeFinger) obj).direction;
        }

        public final boolean getDirection() {
            return this.direction;
        }

        public int hashCode() {
            boolean z2 = this.direction;
            if (z2) {
                return 1;
            }
            return z2 ? 1 : 0;
        }

        public String toString() {
            return "TouchpadSwipeWithThreeFinger(direction=" + this.direction + ")";
        }
    }

    public static final class UpdateTaskbarAvailable implements OverviewEvent {
        private final boolean available;

        public UpdateTaskbarAvailable(boolean z2) {
            this.available = z2;
        }

        public static /* synthetic */ UpdateTaskbarAvailable copy$default(UpdateTaskbarAvailable updateTaskbarAvailable, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = updateTaskbarAvailable.available;
            }
            return updateTaskbarAvailable.copy(z2);
        }

        public final boolean component1() {
            return this.available;
        }

        public final UpdateTaskbarAvailable copy(boolean z2) {
            return new UpdateTaskbarAvailable(z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof UpdateTaskbarAvailable) && this.available == ((UpdateTaskbarAvailable) obj).available;
        }

        public final boolean getAvailable() {
            return this.available;
        }

        public int hashCode() {
            boolean z2 = this.available;
            if (z2) {
                return 1;
            }
            return z2 ? 1 : 0;
        }

        public String toString() {
            return "UpdateTaskbarAvailable(available=" + this.available + ")";
        }
    }
}
