.class public interface abstract Lcom/honeyspace/sdk/HoneySystemController;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HoneySystemController$DefaultImpls;,
        Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;,
        Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;
    }
.end annotation


# virtual methods
.method public abstract cancelTrim()V
.end method

.method public abstract clear(Landroid/content/Context;)V
.end method

.method public abstract enableInputConsumer()V
.end method

.method public abstract finishGestureTransition(ZZ)V
.end method

.method public abstract finishRunningTransition(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)V
.end method

.method public abstract getActivityData()Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;
.end method

.method public abstract getCurrentRecentTarget()Landroid/view/View;
.end method

.method public abstract getCurrentRootTarget()Landroid/view/View;
.end method

.method public abstract getPipTransaction()Landroid/window/PictureInPictureSurfaceTransaction;
.end method

.method public abstract getScreenshotTask(I)Lcom/android/systemui/shared/recents/model/ThumbnailData;
.end method

.method public abstract init(Landroid/content/Context;Landroid/view/Window;)V
.end method

.method public abstract isLauncherVisible()Z
.end method

.method public abstract isOpenTransitionOnGoing()Z
.end method

.method public abstract isRecentsActivityStarted()Z
.end method

.method public abstract isRecentsVisible()Z
.end method

.method public abstract isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z
.end method

.method public abstract makeShellTransitionOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Landroid/app/ActivityOptions;
.end method

.method public abstract onActivityResult(Landroidx/activity/result/a;)V
.end method

.method public abstract onPermissionResult(Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onProvideKeyboardShortcuts(Landroid/content/Context;ILjava/util/List;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Landroid/view/KeyboardShortcutGroup;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/view/KeyboardShortcutGroup;",
            ">;"
        }
    .end annotation
.end method

.method public abstract possibleHomeQuickSwitch()Z
.end method

.method public abstract requestPermissions([Ljava/lang/String;Lum/c;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Lum/c;",
            ")V"
        }
    .end annotation
.end method

.method public abstract runTheRest(Ljava/lang/Runnable;)V
.end method

.method public abstract runTrim(Landroid/app/Activity;I)V
.end method

.method public abstract setCancelAnimationDelegate()V
.end method

.method public abstract setCloseFloatingTaskbar(Lum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method

.method public abstract setFinishTaskTransaction(ILandroid/window/PictureInPictureSurfaceTransaction;Landroid/view/SurfaceControl;)V
.end method

.method public abstract setGestureTransitionCallback(Lum/e;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation
.end method

.method public abstract setRecentWallpaper(Landroid/graphics/Bitmap;)V
.end method

.method public abstract setRecentsActivity(Landroid/app/Activity;)V
.end method

.method public abstract setWillFinishToHome(Z)V
.end method

.method public abstract shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z
.end method

.method public abstract startActivity(Landroid/content/Intent;Lum/c;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Lum/c;",
            ")V"
        }
    .end annotation
.end method

.method public abstract startActivityFromRecents(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/ActivityOptions;)Z
.end method

.method public abstract startCloseRecents(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V
.end method

.method public abstract startCloseTransition(ZLandroid/content/ComponentName;Z[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;FLandroid/graphics/RectF;Ljava/lang/Runnable;)V
.end method

.method public abstract startGestureTransition(ZZLandroid/content/Intent;Lcom/honeyspace/sdk/transition/RecentsAnimation;Z)V
.end method

.method public abstract startHomeQuickSwitchAnimation(FZ)V
.end method

.method public abstract startPairActivity(Landroid/os/Message;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;)V
.end method

.method public abstract startPipTransition(ZLjava/util/Map;Lum/c;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;",
            "Lum/c;",
            ")V"
        }
    .end annotation
.end method

.method public abstract startShellTransition(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V
.end method

.method public abstract startShellTransitionForShortcut(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Z)V
.end method

.method public abstract startSplitTask(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;)V
.end method

.method public abstract startSplitTaskWithoutAnimation(I)V
.end method
