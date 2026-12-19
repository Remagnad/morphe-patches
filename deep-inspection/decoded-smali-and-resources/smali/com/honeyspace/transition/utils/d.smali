.class public final synthetic Lcom/honeyspace/transition/utils/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Lum/c;

.field public final synthetic h:Landroid/graphics/RectF;

.field public final synthetic i:Landroid/graphics/RectF;

.field public final synthetic j:Landroid/graphics/RectF;

.field public final synthetic k:Landroid/graphics/RectF;

.field public final synthetic l:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

.field public final synthetic m:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;


# direct methods
.method public synthetic constructor <init>(Lum/c;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/utils/d;->e:Lum/c;

    iput-object p2, p0, Lcom/honeyspace/transition/utils/d;->h:Landroid/graphics/RectF;

    iput-object p3, p0, Lcom/honeyspace/transition/utils/d;->i:Landroid/graphics/RectF;

    iput-object p4, p0, Lcom/honeyspace/transition/utils/d;->j:Landroid/graphics/RectF;

    iput-object p5, p0, Lcom/honeyspace/transition/utils/d;->k:Landroid/graphics/RectF;

    iput-object p6, p0, Lcom/honeyspace/transition/utils/d;->l:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    iput-object p7, p0, Lcom/honeyspace/transition/utils/d;->m:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/transition/utils/d;->e:Lum/c;

    iget-object v1, p0, Lcom/honeyspace/transition/utils/d;->h:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/honeyspace/transition/utils/d;->i:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/honeyspace/transition/utils/d;->j:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/honeyspace/transition/utils/d;->k:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/honeyspace/transition/utils/d;->l:Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;

    iget-object v6, p0, Lcom/honeyspace/transition/utils/d;->m:Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/transition/utils/TaskLaunchTransition;->a(Lum/c;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/transition/utils/SurfaceTransactionApplier;Lcom/honeyspace/transition/remote/RemoteAnimationTargets;Landroid/animation/ValueAnimator;)V

    return-void
.end method
