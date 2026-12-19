.class public Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final mWrapped:Landroid/view/RemoteAnimationAdapter;


# direct methods
.method public constructor <init>(Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;JJ)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v6, Landroid/view/RemoteAnimationAdapter;

    invoke-static {p1}, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat;->wrapRemoteAnimationRunner(Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;)Landroid/view/IRemoteAnimationRunner$Stub;

    move-result-object v1

    move-object v0, v6

    move-wide v2, p2

    move-wide v4, p4

    invoke-direct/range {v0 .. v5}, Landroid/view/RemoteAnimationAdapter;-><init>(Landroid/view/IRemoteAnimationRunner;JJ)V

    iput-object v6, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat;->mWrapped:Landroid/view/RemoteAnimationAdapter;

    sget-boolean p0, Lcom/samsung/android/rune/CoreRune;->FW_MERGE_REMOTE_ANIMATION:Z

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->getMergedCallback()Ljava/lang/Runnable;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->getMergedCallback()Ljava/lang/Runnable;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat;->wrapAnimationMergeCallback(Ljava/lang/Runnable;)Lcom/samsung/android/view/IRemoteAnimationMergeCallback$Stub;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;->getMergeDurationHint()J

    move-result-wide p1

    invoke-virtual {v6, p0, p1, p2}, Landroid/view/RemoteAnimationAdapter;->registerAnimationMergeCallback(Lcom/samsung/android/view/IRemoteAnimationMergeCallback;J)V

    :cond_0
    return-void
.end method

.method public static wrapAnimationMergeCallback(Ljava/lang/Runnable;)Lcom/samsung/android/view/IRemoteAnimationMergeCallback$Stub;
    .locals 1

    new-instance v0, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat$1;-><init>(Ljava/lang/Runnable;)V

    return-object v0
.end method

.method public static wrapRemoteAnimationRunner(Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;)Landroid/view/IRemoteAnimationRunner$Stub;
    .locals 1

    new-instance v0, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat$2;-><init>(Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;)V

    return-object v0
.end method


# virtual methods
.method public getWrapped()Landroid/view/RemoteAnimationAdapter;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat;->mWrapped:Landroid/view/RemoteAnimationAdapter;

    return-object p0
.end method
