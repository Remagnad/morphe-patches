.class public final Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/CellLayout;->addViewToCellWithAnimation(Landroid/view/View;FFIIIIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $bouncingAnimation:Z

.field final synthetic $destCellX:I

.field final synthetic $destCellY:I

.field final synthetic $view:Landroid/view/View;

.field final synthetic this$0:Lcom/honeyspace/ui/common/CellLayout;


# direct methods
.method public constructor <init>(ZLcom/honeyspace/ui/common/CellLayout;Landroid/view/View;II)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$bouncingAnimation:Z

    iput-object p2, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->this$0:Lcom/honeyspace/ui/common/CellLayout;

    iput-object p3, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$view:Landroid/view/View;

    iput p4, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$destCellX:I

    iput p5, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$destCellY:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$bouncingAnimation:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->this$0:Lcom/honeyspace/ui/common/CellLayout;

    invoke-static {p1}, Lcom/honeyspace/ui/common/CellLayout;->access$isBounceNeeded$p(Lcom/honeyspace/ui/common/CellLayout;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$view:Landroid/view/View;

    iget-object v0, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->this$0:Lcom/honeyspace/ui/common/CellLayout;

    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$destCellX:I

    iget v2, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$destCellY:I

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$view:Landroid/view/View;

    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->isRunningBounceAnimation()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$view:Landroid/view/View;

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconView;->startBounceAnimation(Z)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$view:Landroid/view/View;

    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->isRunningBounceAnimation()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;->$view:Landroid/view/View;

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->stopBounceAnimation()V

    :cond_1
    :goto_0
    return-void
.end method
