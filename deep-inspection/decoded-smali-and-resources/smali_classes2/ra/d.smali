.class public final synthetic Lra/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Lcom/honeyspace/ui/common/drag/DragVIProvider;

.field public final synthetic j:Landroid/graphics/PointF;

.field public final synthetic k:Z

.field public final synthetic l:Landroid/graphics/PointF;

.field public final synthetic m:Landroid/widget/FrameLayout;

.field public final synthetic n:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragVIProvider;Landroid/widget/FrameLayout;Landroid/graphics/PointF;ZLandroid/widget/FrameLayout;Landroid/graphics/PointF;I)V
    .locals 0

    iput p8, p0, Lra/d;->e:I

    iput-object p1, p0, Lra/d;->h:Landroid/view/View;

    iput-object p2, p0, Lra/d;->i:Lcom/honeyspace/ui/common/drag/DragVIProvider;

    iput-object p3, p0, Lra/d;->m:Landroid/widget/FrameLayout;

    iput-object p4, p0, Lra/d;->j:Landroid/graphics/PointF;

    iput-boolean p5, p0, Lra/d;->k:Z

    iput-object p6, p0, Lra/d;->n:Landroid/widget/FrameLayout;

    iput-object p7, p0, Lra/d;->l:Landroid/graphics/PointF;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 19

    move-object/from16 v0, p0

    iget v1, v0, Lra/d;->e:I

    iget-object v2, v0, Lra/d;->n:Landroid/widget/FrameLayout;

    iget-object v3, v0, Lra/d;->m:Landroid/widget/FrameLayout;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v4, v0, Lra/d;->h:Landroid/view/View;

    iget-object v5, v0, Lra/d;->i:Lcom/honeyspace/ui/common/drag/DragVIProvider;

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    iget-object v7, v0, Lra/d;->j:Landroid/graphics/PointF;

    iget-boolean v8, v0, Lra/d;->k:Z

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    iget-object v10, v0, Lra/d;->l:Landroid/graphics/PointF;

    move-object/from16 v11, p1

    invoke-static/range {v4 .. v11}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->a(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragVIProvider;Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Landroid/graphics/PointF;ZLcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Landroid/graphics/PointF;Landroid/animation/ValueAnimator;)V

    return-void

    :goto_0
    iget-object v11, v0, Lra/d;->h:Landroid/view/View;

    iget-object v12, v0, Lra/d;->i:Lcom/honeyspace/ui/common/drag/DragVIProvider;

    move-object v13, v3

    check-cast v13, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iget-object v14, v0, Lra/d;->j:Landroid/graphics/PointF;

    iget-boolean v15, v0, Lra/d;->k:Z

    move-object/from16 v16, v2

    check-cast v16, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iget-object v0, v0, Lra/d;->l:Landroid/graphics/PointF;

    move-object/from16 v17, v0

    move-object/from16 v18, p1

    invoke-static/range {v11 .. v18}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->b(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragVIProvider;Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Landroid/graphics/PointF;ZLcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Landroid/graphics/PointF;Landroid/animation/ValueAnimator;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
