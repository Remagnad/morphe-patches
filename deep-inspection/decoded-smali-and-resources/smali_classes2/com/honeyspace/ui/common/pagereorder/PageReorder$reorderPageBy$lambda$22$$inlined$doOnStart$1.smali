.class public final Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;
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
.field final synthetic $needToScroll$inlined:Z

.field final synthetic $scrollTargetIdx$inlined:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;ZI)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iput-boolean p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;->$needToScroll$inlined:Z

    iput p3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;->$scrollTargetIdx$inlined:I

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
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    const-string v0, "doOnStart PageReorderingAnimation"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;->$needToScroll$inlined:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-static {p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->access$getFastRecyclerView$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p1

    if-eqz p1, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;->$scrollTargetIdx$inlined:I

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    goto :goto_0

    :cond_0
    const-string p0, "fastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method
