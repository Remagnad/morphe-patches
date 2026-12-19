.class public final synthetic Lcom/honeyspace/ui/common/pagereorder/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:F

.field public final synthetic i:F

.field public final synthetic j:Landroid/animation/ValueAnimator;

.field public final synthetic k:Lcom/honeyspace/common/log/LogTag;


# direct methods
.method public synthetic constructor <init>(Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/common/pagereorder/PageReorder;FF)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Lcom/honeyspace/ui/common/pagereorder/a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/a;->j:Landroid/animation/ValueAnimator;

    iput-object p2, p0, Lcom/honeyspace/ui/common/pagereorder/a;->k:Lcom/honeyspace/common/log/LogTag;

    iput p3, p0, Lcom/honeyspace/ui/common/pagereorder/a;->h:F

    iput p4, p0, Lcom/honeyspace/ui/common/pagereorder/a;->i:F

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;FFLandroid/animation/ValueAnimator;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, Lcom/honeyspace/ui/common/pagereorder/a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/a;->k:Lcom/honeyspace/common/log/LogTag;

    iput p2, p0, Lcom/honeyspace/ui/common/pagereorder/a;->h:F

    iput p3, p0, Lcom/honeyspace/ui/common/pagereorder/a;->i:F

    iput-object p4, p0, Lcom/honeyspace/ui/common/pagereorder/a;->j:Landroid/animation/ValueAnimator;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/common/pagereorder/a;->e:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/a;->j:Landroid/animation/ValueAnimator;

    iget v2, p0, Lcom/honeyspace/ui/common/pagereorder/a;->i:F

    iget v3, p0, Lcom/honeyspace/ui/common/pagereorder/a;->h:F

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/a;->k:Lcom/honeyspace/common/log/LogTag;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-static {v1, p0, v3, v2, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->b(Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/common/pagereorder/PageReorder;FFLandroid/animation/ValueAnimator;)V

    return-void

    :goto_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    sget v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->r:I

    const-string v0, "$plusPage"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    int-to-float p1, p1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v0

    sub-float/2addr p1, v0

    mul-float/2addr p1, v2

    sub-float/2addr v3, p1

    invoke-virtual {p0, v3}, Landroid/view/View;->setTranslationX(F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
