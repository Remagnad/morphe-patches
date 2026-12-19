package com.android.wm.shell.util;

import android.app.ActivityManager;
import android.app.WindowConfiguration;
import android.graphics.Point;
import android.graphics.Rect;
import android.util.ArrayMap;
import android.util.SparseBooleanArray;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.window.TransitionInfo;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.launcher.WindowManagerLayoutParamsCompat;
import com.honeyspace.common.ui.window.WindowType;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.rune.CoreRune;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.function.Predicate;
import java.util.function.ToIntFunction;

/* JADX INFO: loaded from: classes.dex */
public class TransitionUtil {

    public static class LeafTaskFilter implements Predicate<TransitionInfo.Change> {
        private final SparseBooleanArray mChildTaskTargets = new SparseBooleanArray();

        @Override // java.util.function.Predicate
        public boolean test(TransitionInfo.Change change) {
            ActivityManager.RunningTaskInfo taskInfo = change.getTaskInfo();
            if (taskInfo == null) {
                return false;
            }
            boolean z2 = this.mChildTaskTargets.get(taskInfo.taskId);
            if (taskInfo.hasParentTask()) {
                this.mChildTaskTargets.put(taskInfo.parentTaskId, true);
            }
            return !z2;
        }
    }

    private static SurfaceControl createLeash(TransitionInfo transitionInfo, TransitionInfo.Change change, int i6, SurfaceControl.Transaction transaction) {
        if (change.getParent() != null && (change.getFlags() & 2) != 0 && (!CoreRune.FW_CUSTOM_SHELL_TRANSITION_BUG_FIX || (transitionInfo.getFlags() & 14592) == 0)) {
            return change.getLeash();
        }
        int iRootIndexFor = rootIndexFor(change, transitionInfo);
        SurfaceControl surfaceControlBuild = new SurfaceControl.Builder().setName(change.getLeash().toString() + "_transition-leash").setContainerLayer().setHidden(false).setParent(transitionInfo.getRoot(iRootIndexFor).getLeash()).build();
        setupLeash(surfaceControlBuild, change, transitionInfo.getChanges().size() - i6, transitionInfo, transaction);
        transaction.reparent(change.getLeash(), surfaceControlBuild);
        transaction.setAlpha(change.getLeash(), 1.0f);
        transaction.show(change.getLeash());
        if (!isDividerBar(change)) {
            transaction.setPosition(change.getLeash(), 0.0f, 0.0f);
        }
        transaction.setLayer(change.getLeash(), 0);
        return surfaceControlBuild;
    }

    private static RemoteAnimationTarget getCustomNonAppTarget(TransitionInfo.Change change, SurfaceControl surfaceControl, int i6) {
        return new RemoteAnimationTarget(-1, newModeToLegacyMode(change.getMode()), surfaceControl, false, (Rect) null, (Rect) null, Integer.MAX_VALUE, new Point(0, 0), change.getStartAbsBounds(), change.getStartAbsBounds(), new WindowConfiguration(), true, (SurfaceControl) null, (Rect) null, (ActivityManager.RunningTaskInfo) null, false, i6);
    }

    private static RemoteAnimationTarget getDividerTarget(TransitionInfo.Change change, SurfaceControl surfaceControl) {
        return new RemoteAnimationTarget(-1, newModeToLegacyMode(change.getMode()), surfaceControl, false, (Rect) null, (Rect) null, Integer.MAX_VALUE, new Point(0, 0), change.getStartAbsBounds(), change.getStartAbsBounds(), new WindowConfiguration(), true, (SurfaceControl) null, (Rect) null, (ActivityManager.RunningTaskInfo) null, false, WindowManagerLayoutParamsCompat.TYPE_DOCK_DIVIDER);
    }

    public static ArrayList<TransitionInfo.Change> getMergeableTasks(TransitionInfo transitionInfo) {
        ArrayList<TransitionInfo.Change> arrayList = new ArrayList<>();
        for (int i6 = 0; i6 < transitionInfo.getChanges().size(); i6++) {
            TransitionInfo.Change change = (TransitionInfo.Change) transitionInfo.getChanges().get(i6);
            if (change.getTaskInfo() != null && change.getMode() != 6) {
                arrayList.add(change);
            }
        }
        if (!arrayList.isEmpty()) {
            arrayList.sort(Comparator.comparingInt(new ToIntFunction() { // from class: com.android.wm.shell.util.a
                @Override // java.util.function.ToIntFunction
                public final int applyAsInt(Object obj) {
                    return TransitionUtil.lambda$getMergeableTasks$0((TransitionInfo.Change) obj);
                }
            }));
        }
        return arrayList;
    }

    public static TransitionInfo.Root getRootFor(TransitionInfo.Change change, TransitionInfo transitionInfo) {
        return transitionInfo.getRoot(rootIndexFor(change, transitionInfo));
    }

    public static boolean hasDisplayChange(TransitionInfo transitionInfo) {
        for (int size = transitionInfo.getChanges().size() - 1; size >= 0; size--) {
            TransitionInfo.Change change = (TransitionInfo.Change) transitionInfo.getChanges().get(size);
            if (change.getMode() == 6 && change.hasFlags(32)) {
                return true;
            }
        }
        return false;
    }

    public static boolean hasNoAnimation(TransitionInfo transitionInfo) {
        for (int i6 = 0; i6 < transitionInfo.getChanges().size(); i6++) {
            if ((((TransitionInfo.Change) transitionInfo.getChanges().get(i6)).getFlags() & 262144) != 0) {
                return true;
            }
        }
        return false;
    }

    public static boolean isClosingType(int i6) {
        return i6 == 2 || i6 == 4;
    }

    public static boolean isDividerBar(TransitionInfo.Change change) {
        return isNonApp(change) && change.hasFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_WINDOW);
    }

    public static boolean isHomeOrRecents(TransitionInfo.Change change) {
        return change.getTaskInfo() != null && (change.getTaskInfo().getActivityType() == 2 || change.getTaskInfo().getActivityType() == 3);
    }

    public static boolean isNonApp(TransitionInfo.Change change) {
        return (change.getTaskInfo() != null || change.hasFlags(2) || change.hasFlags(AppTransitionParams.TransitionParams.FLAG_ALPHA)) ? false : true;
    }

    public static boolean isOpenOrCloseMode(int i6) {
        return i6 == 1 || i6 == 2 || i6 == 3 || i6 == 4;
    }

    public static boolean isOpeningType(int i6) {
        return i6 == 1 || i6 == 3 || i6 == 7;
    }

    public static boolean isOrderOnly(TransitionInfo.Change change) {
        if (!change.getResumedAffordance() && change.getMode() == 6 && (change.getFlags() & AppTransitionParams.TransitionParams.FLAG_WIDTH) != 0 && change.getStartAbsBounds().equals(change.getEndAbsBounds())) {
            return change.getLastParent() == null || change.getLastParent().equals(change.getParent());
        }
        return false;
    }

    public static boolean isTopApp(TransitionInfo transitionInfo, TransitionInfo.Change change, boolean z2) {
        for (int i6 = 0; i6 < transitionInfo.getChanges().size(); i6++) {
            TransitionInfo.Change change2 = (TransitionInfo.Change) transitionInfo.getChanges().get(i6);
            if ((change2.getTaskInfo() != null || change2.hasFlags(AppTransitionParams.TransitionParams.FLAG_GESTURE)) && (!(z2 && isClosingType(change2.getMode())) && (z2 || !isOpeningType(change2.getMode())))) {
                return change2 == change;
            }
        }
        return false;
    }

    public static boolean isTransientLaunchOverlay(TransitionInfo.Change change) {
        return isNonApp(change) && change.hasFlags(134217728);
    }

    public static boolean isWallpaper(TransitionInfo.Change change) {
        return change.getTaskInfo() == null && change.hasFlags(2) && !change.hasFlags(AppTransitionParams.TransitionParams.FLAG_ALPHA);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int lambda$getMergeableTasks$0(TransitionInfo.Change change) {
        return change.getTaskInfo().taskId;
    }

    private static int newModeToLegacyMode(int i6) {
        if (i6 == 1) {
            return 0;
        }
        if (i6 != 2) {
            if (i6 == 3) {
                return 0;
            }
            if (i6 != 4) {
                return 2;
            }
        }
        return 1;
    }

    public static RemoteAnimationTarget newTarget(TransitionInfo.Change change, int i6, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, ArrayMap<SurfaceControl, SurfaceControl> arrayMap) {
        return newTarget(change, i6, false, transitionInfo, transaction, arrayMap);
    }

    public static int rootIndexFor(TransitionInfo.Change change, TransitionInfo transitionInfo) {
        int iFindRootIndex = transitionInfo.findRootIndex(change.getEndDisplayId());
        if (iFindRootIndex >= 0) {
            return iFindRootIndex;
        }
        int iFindRootIndex2 = transitionInfo.findRootIndex(change.getStartDisplayId());
        if (iFindRootIndex2 >= 0) {
            return iFindRootIndex2;
        }
        return 0;
    }

    private static void setupLeash(SurfaceControl surfaceControl, TransitionInfo.Change change, int i6, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction) {
        boolean zIsOpeningType = isOpeningType(transitionInfo.getType());
        int size = transitionInfo.getChanges().size();
        int mode = change.getMode();
        int iRootIndexFor = rootIndexFor(change, transitionInfo);
        transaction.reparent(surfaceControl, transitionInfo.getRoot(iRootIndexFor).getLeash());
        Rect endAbsBounds = mode == 1 ? change.getEndAbsBounds() : change.getStartAbsBounds();
        transaction.setPosition(surfaceControl, endAbsBounds.left - transitionInfo.getRoot(iRootIndexFor).getOffset().x, endAbsBounds.top - transitionInfo.getRoot(iRootIndexFor).getOffset().y);
        if (isDividerBar(change)) {
            if (isOpeningType(mode)) {
                transaction.setAlpha(surfaceControl, 0.0f);
            }
            transaction.setPosition(surfaceControl, 0.0f, 0.0f);
            transaction.setLayer(surfaceControl, 0);
            return;
        }
        if (CoreRune.FW_CUSTOM_SHELL_TRANSITION_TRANSIENT_LAUNCH_OVERLAY && isTransientLaunchOverlay(change)) {
            transaction.setAlpha(surfaceControl, 0.0f);
            transaction.setPosition(surfaceControl, 0.0f, 0.0f);
            return;
        }
        if ((change.getFlags() & 2) != 0) {
            if (mode == 1 || mode == 3) {
                transaction.setLayer(surfaceControl, (transitionInfo.getChanges().size() + (-size)) - i6);
                return;
            } else {
                transaction.setLayer(surfaceControl, (-size) - i6);
                return;
            }
        }
        if (isOpeningType(mode)) {
            if (!zIsOpeningType) {
                transaction.setLayer(surfaceControl, size - i6);
                return;
            }
            transaction.setLayer(surfaceControl, (transitionInfo.getChanges().size() + size) - i6);
            if ((change.getFlags() & 8) == 0) {
                transaction.setAlpha(surfaceControl, 0.0f);
                return;
            }
            return;
        }
        if (!isClosingType(mode)) {
            transaction.setLayer(surfaceControl, (transitionInfo.getChanges().size() + size) - i6);
        } else if (zIsOpeningType) {
            transaction.setLayer(surfaceControl, size - i6);
        } else {
            transaction.setLayer(surfaceControl, (transitionInfo.getChanges().size() + size) - i6);
        }
    }

    private static void setupTransferLeash(SurfaceControl surfaceControl, TransitionInfo.Change change, int i6, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction) {
        boolean zIsOpeningType = isOpeningType(transitionInfo.getType());
        int size = transitionInfo.getChanges().size();
        int mode = change.getMode();
        transaction.reparent(surfaceControl, transitionInfo.getRoot(rootIndexFor(change, transitionInfo)).getLeash());
        if (isOpeningType(mode)) {
            if (!zIsOpeningType) {
                transaction.setLayer(surfaceControl, size - i6);
                return;
            }
            transaction.setLayer(surfaceControl, (transitionInfo.getChanges().size() + size) - i6);
            if ((change.getFlags() & 8) == 0) {
                transaction.setAlpha(surfaceControl, 0.0f);
                return;
            }
            return;
        }
        if (!isClosingType(mode)) {
            transaction.setLayer(surfaceControl, (transitionInfo.getChanges().size() + size) - i6);
        } else if (zIsOpeningType) {
            transaction.setLayer(surfaceControl, size - i6);
        } else {
            transaction.setLayer(surfaceControl, (transitionInfo.getChanges().size() + size) - i6);
        }
    }

    public static RemoteAnimationTarget transferOrNewTarget(TransitionInfo.Change change, int i6, boolean z2, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, ArrayMap<SurfaceControl, SurfaceControl> arrayMap, ArrayMap<SurfaceControl, SurfaceControl> arrayMap2) {
        SurfaceControl surfaceControlCreateLeash = null;
        if (change.getTaskInfo() != null && arrayMap2 != null && !arrayMap2.isEmpty()) {
            for (SurfaceControl surfaceControl : arrayMap2.keySet()) {
                if (surfaceControl.isSameSurface(change.getLeash())) {
                    surfaceControlCreateLeash = arrayMap2.get(surfaceControl);
                    break;
                }
            }
            if (surfaceControlCreateLeash != null) {
                transaction.reparent(surfaceControlCreateLeash, transitionInfo.getRoot(rootIndexFor(change, transitionInfo)).getLeash());
                setupTransferLeash(surfaceControlCreateLeash, change, transitionInfo.getChanges().size() - i6, transitionInfo, transaction);
                transaction.reparent(change.getLeash(), surfaceControlCreateLeash);
                transaction.setAlpha(change.getLeash(), 1.0f);
                transaction.show(change.getLeash());
                transaction.setPosition(change.getLeash(), 0.0f, 0.0f);
                transaction.setLayer(change.getLeash(), 0);
            }
        }
        if (surfaceControlCreateLeash == null) {
            surfaceControlCreateLeash = createLeash(transitionInfo, change, i6, transaction);
        }
        if (arrayMap != null) {
            arrayMap.put(change.getLeash(), surfaceControlCreateLeash);
        }
        return newTarget(change, i6, surfaceControlCreateLeash, z2);
    }

    public static RemoteAnimationTarget newTarget(TransitionInfo.Change change, int i6, boolean z2, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, ArrayMap<SurfaceControl, SurfaceControl> arrayMap) {
        SurfaceControl surfaceControlCreateLeash = createLeash(transitionInfo, change, i6, transaction);
        if (arrayMap != null) {
            arrayMap.put(change.getLeash(), surfaceControlCreateLeash);
        }
        return newTarget(change, i6, surfaceControlCreateLeash, z2);
    }

    public static RemoteAnimationTarget newTarget(TransitionInfo.Change change, int i6, SurfaceControl surfaceControl) {
        return newTarget(change, i6, surfaceControl, false);
    }

    public static RemoteAnimationTarget newTarget(TransitionInfo.Change change, int i6, SurfaceControl surfaceControl, boolean z2) {
        int i10;
        WindowConfiguration windowConfiguration;
        boolean z3;
        if (isDividerBar(change)) {
            return getDividerTarget(change, surfaceControl);
        }
        if (CoreRune.FW_CUSTOM_SHELL_TRANSITION_TRANSIENT_LAUNCH_OVERLAY && isTransientLaunchOverlay(change)) {
            return getCustomNonAppTarget(change, surfaceControl, WindowType.TYPE_TRANSIENT_LAUNCH_OVERLAY);
        }
        Rect rect = new Rect(0, 0, 0, 0);
        ActivityManager.RunningTaskInfo taskInfo = change.getTaskInfo();
        if (taskInfo != null) {
            int i11 = taskInfo.taskId;
            boolean z9 = !taskInfo.isRunning;
            WindowConfiguration windowConfiguration2 = taskInfo.configuration.windowConfiguration;
            rect.set(change.getInsetsForRecentsTransition());
            z3 = z9;
            windowConfiguration = windowConfiguration2;
            i10 = i11;
        } else {
            i10 = -1;
            windowConfiguration = new WindowConfiguration();
            z3 = true;
        }
        Rect rect2 = new Rect(change.getEndAbsBounds());
        rect2.offsetTo(change.getEndRelOffset().x, change.getEndRelOffset().y);
        RemoteAnimationTarget remoteAnimationTarget = new RemoteAnimationTarget(i10, newModeToLegacyMode(change.getMode()), surfaceControl, z2 || (change.getFlags() & 4) != 0, (Rect) null, rect, i6, (Point) null, rect2, new Rect(change.getEndAbsBounds()), windowConfiguration, z3, (SurfaceControl) null, new Rect(change.getStartAbsBounds()), taskInfo, change.getAllowEnterPip(), -1);
        remoteAnimationTarget.setWillShowImeOnTarget((change.getFlags() & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0);
        remoteAnimationTarget.setRotationChange(change.getEndRotation() - change.getStartRotation());
        remoteAnimationTarget.backgroundColor = change.getBackgroundColor();
        return remoteAnimationTarget;
    }
}
