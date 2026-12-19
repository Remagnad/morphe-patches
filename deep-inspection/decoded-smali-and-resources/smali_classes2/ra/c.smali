.class public final synthetic Lra/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

.field public final synthetic h:Landroid/graphics/PointF;

.field public final synthetic i:F

.field public final synthetic j:Landroid/view/View;

.field public final synthetic k:Z

.field public final synthetic l:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

.field public final synthetic m:F

.field public final synthetic n:Landroid/graphics/PointF;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Landroid/graphics/PointF;FLandroid/view/View;ZLcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;FLandroid/graphics/PointF;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lra/c;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    iput-object p2, p0, Lra/c;->h:Landroid/graphics/PointF;

    iput p3, p0, Lra/c;->i:F

    iput-object p4, p0, Lra/c;->j:Landroid/view/View;

    iput-boolean p5, p0, Lra/c;->k:Z

    iput-object p6, p0, Lra/c;->l:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    iput p7, p0, Lra/c;->m:F

    iput-object p8, p0, Lra/c;->n:Landroid/graphics/PointF;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 9

    iget-object v0, p0, Lra/c;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    iget-object v1, p0, Lra/c;->h:Landroid/graphics/PointF;

    iget v2, p0, Lra/c;->i:F

    iget-object v3, p0, Lra/c;->j:Landroid/view/View;

    iget-boolean v4, p0, Lra/c;->k:Z

    iget-object v5, p0, Lra/c;->l:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    iget v6, p0, Lra/c;->m:F

    iget-object v7, p0, Lra/c;->n:Landroid/graphics/PointF;

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;->b(Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Landroid/graphics/PointF;FLandroid/view/View;ZLcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;FLandroid/graphics/PointF;Landroid/animation/ValueAnimator;)V

    return-void
.end method
