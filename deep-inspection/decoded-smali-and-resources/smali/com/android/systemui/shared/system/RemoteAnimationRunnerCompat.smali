.class public abstract Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;
.super Landroid/view/IRemoteAnimationRunner$Stub;
.source "SourceFile"


# static fields
.field private static final MERGE_ANIM_CALLBACK:I = 0x1

.field public static final ONE_UI_6_1:Z

.field private static final TAG:Ljava/lang/String; = "RemoteAnimRunnerCompat"

.field private static final TRANSFER_ANIM_CALLBACK:I = 0x2

.field private static final sAnimCallbacks:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mMergeDurationHint:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SEM_PLATFORM_INT:I

    const v1, 0x24a54

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->ONE_UI_6_1:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->sAnimCallbacks:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/view/IRemoteAnimationRunner$Stub;-><init>()V

    return-void
.end method

.method public static synthetic a(Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 0

    invoke-static {p0}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->lambda$onAnimationStart$0(Landroid/view/IRemoteAnimationFinishedCallback;)V

    return-void
.end method

.method public static bridge synthetic b()Ljava/util/HashMap;
    .locals 1

    sget-object v0, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->sAnimCallbacks:Ljava/util/HashMap;

    return-object v0
.end method

.method private static synthetic lambda$onAnimationStart$0(Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 2

    :try_start_0
    invoke-interface {p0}, Landroid/view/IRemoteAnimationFinishedCallback;->onAnimationFinished()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "RemoteAnimRunnerCompat"

    const-string v1, "Failed to call app controlled animation finished callback"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static wrap(Landroid/view/IRemoteAnimationRunner;)Landroid/window/IRemoteTransition$Stub;
    .locals 1

    new-instance v0, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat$1;-><init>(Landroid/view/IRemoteAnimationRunner;)V

    return-object v0
.end method


# virtual methods
.method public getMergeDurationHint()J
    .locals 2

    iget-wide v0, p0, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->mMergeDurationHint:J

    return-wide v0
.end method

.method public getMergedCallback()Ljava/lang/Runnable;
    .locals 1

    sget-object p0, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->sAnimCallbacks:Ljava/util/HashMap;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    return-object p0
.end method

.method public final onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .locals 6

    .line 1
    new-instance v5, Lcom/android/systemui/shared/system/c;

    const/4 v0, 0x2

    invoke-direct {v5, v0, p5}, Lcom/android/systemui/shared/system/c;-><init>(ILjava/lang/Object;)V

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V

    return-void
.end method

.method public abstract onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V
.end method

.method public registerAnimationMergeCallback(Ljava/lang/Runnable;J)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->registerAnimationMergeCallback(Ljava/lang/Runnable;Ljava/lang/Runnable;J)V

    return-void
.end method

.method public registerAnimationMergeCallback(Ljava/lang/Runnable;Ljava/lang/Runnable;J)V
    .locals 0

    .line 2
    iput-wide p3, p0, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->mMergeDurationHint:J

    .line 3
    sget-object p0, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->sAnimCallbacks:Ljava/util/HashMap;

    const/4 p3, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p0, p3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    sget-boolean p1, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->ONE_UI_6_1:Z

    if-eqz p1, :cond_0

    sget-boolean p1, Lcom/samsung/android/rune/CoreRune;->FW_CUSTOM_SHELL_TRANSITION_MERGE_TRANSFER:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    .line 5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public toRemoteTransition()Landroid/window/IRemoteTransition;
    .locals 0

    invoke-static {p0}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->wrap(Landroid/view/IRemoteAnimationRunner;)Landroid/window/IRemoteTransition$Stub;

    move-result-object p0

    return-object p0
.end method
