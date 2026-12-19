.class public final synthetic Lxb/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Landroid/graphics/PointF;

.field public final synthetic j:Z

.field public final synthetic k:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

.field public final synthetic l:F

.field public final synthetic m:F

.field public final synthetic n:Landroid/graphics/PointF;

.field public final synthetic o:Landroid/graphics/PointF;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Landroid/view/View;Landroid/graphics/PointF;ZLcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;FFLandroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxb/c;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iput-object p2, p0, Lxb/c;->h:Landroid/view/View;

    iput-object p3, p0, Lxb/c;->i:Landroid/graphics/PointF;

    iput-boolean p4, p0, Lxb/c;->j:Z

    iput-object p5, p0, Lxb/c;->k:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iput p6, p0, Lxb/c;->l:F

    iput p7, p0, Lxb/c;->m:F

    iput-object p8, p0, Lxb/c;->n:Landroid/graphics/PointF;

    iput-object p9, p0, Lxb/c;->o:Landroid/graphics/PointF;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 10

    iget-object v0, p0, Lxb/c;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iget-object v1, p0, Lxb/c;->h:Landroid/view/View;

    iget-object v2, p0, Lxb/c;->i:Landroid/graphics/PointF;

    iget-boolean v3, p0, Lxb/c;->j:Z

    iget-object v4, p0, Lxb/c;->k:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iget v5, p0, Lxb/c;->l:F

    iget v6, p0, Lxb/c;->m:F

    iget-object v7, p0, Lxb/c;->n:Landroid/graphics/PointF;

    iget-object v8, p0, Lxb/c;->o:Landroid/graphics/PointF;

    move-object v9, p1

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->a(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Landroid/view/View;Landroid/graphics/PointF;ZLcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;FFLandroid/graphics/PointF;Landroid/graphics/PointF;Landroid/animation/ValueAnimator;)V

    return-void
.end method
