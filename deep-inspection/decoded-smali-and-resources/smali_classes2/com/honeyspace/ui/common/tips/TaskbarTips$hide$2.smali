.class public final Lcom/honeyspace/ui/common/tips/TaskbarTips$hide$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/tips/TaskbarTips;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/tips/TaskbarTips;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips$hide$2;->this$0:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips$hide$2;->this$0:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-static {p1}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->access$getTips$p(Lcom/honeyspace/ui/common/tips/TaskbarTips;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips$hide$2;->this$0:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    const-class p1, Landroid/view/WindowManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    invoke-static {p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->access$getTips$p(Lcom/honeyspace/ui/common/tips/TaskbarTips;)Landroid/view/View;

    move-result-object p0

    invoke-interface {p1, p0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    :cond_0
    return-void
.end method
