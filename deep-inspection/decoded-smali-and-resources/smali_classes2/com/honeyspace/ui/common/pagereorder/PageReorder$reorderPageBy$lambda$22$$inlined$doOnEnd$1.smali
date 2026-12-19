.class public final Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pagereorder/PageReorder;->reorderPageBy(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $currentPagePosition$inlined:Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

.field final synthetic $needToScroll$inlined:Z

.field final synthetic $newTargetScroll$inlined:I

.field final synthetic $targetIdx$inlined:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;IZILcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iput p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$targetIdx$inlined:I

    iput-boolean p3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$needToScroll$inlined:Z

    iput p4, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$newTargetScroll$inlined:I

    iput-object p5, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$currentPagePosition$inlined:Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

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
    .locals 3

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    const-string v0, "doOnEnd PageReorderingAnimation"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iget v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$targetIdx$inlined:I

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->access$getPagePosition(Lcom/honeyspace/ui/common/pagereorder/PageReorder;I)Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$currentPagePosition$inlined:Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

    if-eq p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-static {v0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->access$updateDragInfo(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;)V

    :cond_2
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-static {p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->access$getFastRecyclerView$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p1

    const-string v0, "fastRecyclerView"

    if-eqz p1, :cond_5

    iget-object v2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-static {v2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->access$getTarget$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->removeView(Landroid/view/View;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$needToScroll$inlined:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iget v2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$newTargetScroll$inlined:I

    invoke-static {p1, v2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->access$setTargetScroll$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;I)V

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-static {p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->access$getFastRecyclerView$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-static {v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->access$getTarget$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Landroid/view/View;

    move-result-object v0

    iget p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;->$targetIdx$inlined:I

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->addView(Landroid/view/View;I)V

    return-void

    :cond_4
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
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
