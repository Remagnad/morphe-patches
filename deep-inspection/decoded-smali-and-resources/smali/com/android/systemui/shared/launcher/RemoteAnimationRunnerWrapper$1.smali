.class Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$1;
.super Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;->createRemoteAnimationRunner()Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;


# direct methods
.method public constructor <init>(Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$1;->this$0:Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;

    invoke-direct {p0}, Lcom/android/systemui/shared/system/RemoteAnimationRunnerCompat;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancelled()V
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$1;->this$0:Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;

    invoke-static {p0}, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;->a(Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;)Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;->onAnimationCancelled()V

    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V
    .locals 6

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$1;->this$0:Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;

    invoke-static {p0}, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;->a(Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper;)Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;

    move-result-object v0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/android/systemui/shared/launcher/RemoteAnimationRunnerWrapper$Callback;->onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Ljava/lang/Runnable;)V

    return-void
.end method
