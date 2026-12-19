.class public final Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$hide$lambda$9$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->hide()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$hide$lambda$9$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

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

    iget-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$hide$lambda$9$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    invoke-static {p1}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->access$getCustomView$p(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$hide$lambda$9$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    const-class v0, Landroid/view/WindowManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips$hide$lambda$9$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    invoke-static {p0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->access$getCustomView$p(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;)Landroid/view/View;

    move-result-object p0

    invoke-interface {p1, p0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    :cond_0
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
