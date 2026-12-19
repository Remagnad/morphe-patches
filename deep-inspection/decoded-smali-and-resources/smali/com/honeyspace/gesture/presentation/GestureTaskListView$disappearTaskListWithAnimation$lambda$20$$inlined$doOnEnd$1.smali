.class public final Lcom/honeyspace/gesture/presentation/GestureTaskListView$disappearTaskListWithAnimation$lambda$20$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView;->disappearTaskListWithAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$disappearTaskListWithAnimation$lambda$20$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$disappearTaskListWithAnimation$lambda$20$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->removeOverlayWindow()V

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$disappearTaskListWithAnimation$lambda$20$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->requestFinishRecentsAnimation()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
