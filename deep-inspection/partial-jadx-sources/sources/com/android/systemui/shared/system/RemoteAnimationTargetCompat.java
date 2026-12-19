package com.android.systemui.shared.system;

import android.util.ArrayMap;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.window.TransitionInfo;
import com.android.wm.shell.util.TransitionUtil;
import java.util.ArrayList;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes.dex */
public class RemoteAnimationTargetCompat {
    public static int getRotationChange(RemoteAnimationTarget remoteAnimationTarget) {
        return remoteAnimationTarget.rotationChange;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean lambda$wrapNonApps$0(boolean z2, TransitionInfo.Change change) {
        return z2 ? TransitionUtil.isWallpaper(change) : TransitionUtil.isNonApp(change);
    }

    private static RemoteAnimationTarget[] wrap(TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, ArrayMap<SurfaceControl, SurfaceControl> arrayMap, Predicate<TransitionInfo.Change> predicate) {
        ArrayList arrayList = new ArrayList();
        for (int i6 = 0; i6 < transitionInfo.getChanges().size(); i6++) {
            TransitionInfo.Change change = (TransitionInfo.Change) transitionInfo.getChanges().get(i6);
            if (!TransitionUtil.isOrderOnly(change) && predicate.test(change)) {
                arrayList.add(TransitionUtil.newTarget(change, transitionInfo.getChanges().size() - i6, transitionInfo, transaction, arrayMap));
            }
        }
        return (RemoteAnimationTarget[]) arrayList.toArray(new RemoteAnimationTarget[arrayList.size()]);
    }

    public static RemoteAnimationTarget[] wrapApps(TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, ArrayMap<SurfaceControl, SurfaceControl> arrayMap) {
        return wrap(transitionInfo, transaction, arrayMap, new TransitionUtil.LeafTaskFilter());
    }

    public static RemoteAnimationTarget[] wrapNonApps(TransitionInfo transitionInfo, final boolean z2, SurfaceControl.Transaction transaction, ArrayMap<SurfaceControl, SurfaceControl> arrayMap) {
        return wrap(transitionInfo, transaction, arrayMap, new Predicate() { // from class: com.android.systemui.shared.system.b
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return RemoteAnimationTargetCompat.lambda$wrapNonApps$0(z2, (TransitionInfo.Change) obj);
            }
        });
    }
}
