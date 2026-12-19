.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$6;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setDescriptionAnim(Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

.field final synthetic val$preView:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$6;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$6;->val$preView:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$6;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->n(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$6;->val$preView:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method
