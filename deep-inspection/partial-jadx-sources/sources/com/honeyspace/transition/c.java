package com.honeyspace.transition;

import com.honeyspace.transition.utils.RunnableList;
import com.honeyspace.transition.utils.TaskRestartedDuringLaunchListener;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6401e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f6402h;

    public /* synthetic */ c(int i6, Object obj) {
        this.f6401e = i6;
        this.f6402h = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6401e;
        Object obj = this.f6402h;
        switch (i6) {
            case 0:
                ShellAnimationRunner.onAnimationStart$lambda$5$lambda$3((ShellAnimationRunner) obj);
                break;
            case 1:
                ((RunnableList) obj).executeAllAndDestroy();
                break;
            case 2:
                ShellTransitionManager.getActivityLaunchOptions$lambda$2$lambda$1((TaskRestartedDuringLaunchListener) obj);
                break;
            case 3:
                ShellTransitionManager.finishGestureTransition$lambda$24((ShellTransitionManager) obj);
                break;
            case 4:
                ShellTransitionManager.getLaunchTaskWithoutAnimationOptions$lambda$0((um.a) obj);
                break;
            default:
                ShellTransitionManager$startGestureTransition$runner$1.onAnimationStart$lambda$1((Runnable) obj);
                break;
        }
    }
}
