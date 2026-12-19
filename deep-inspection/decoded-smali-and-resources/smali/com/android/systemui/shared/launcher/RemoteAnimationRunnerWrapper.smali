.class public Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;
    }
.end annotation


# instance fields
.field private final mCallback:Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;


# direct methods
.method public constructor <init>(Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;->mCallback:Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;

    return-void
.end method

.method public static bridge synthetic a(Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;)Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;->mCallback:Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;

    return-object p0
.end method


# virtual methods
.method public createRemoteAnimationRunner()Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;
    .locals 1

    new-instance v0, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$1;-><init>(Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;)V

    return-object v0
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V
    .locals 6

    iget-object v0, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;->mCallback:Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V

    return-void
.end method
