.class public final synthetic Lcom/honeyspace/transition/floating/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/animation/FloatArrayEvaluator;

.field public final synthetic i:[F

.field public final synthetic j:[F

.field public final synthetic k:Landroid/graphics/Path;

.field public final synthetic l:Lcom/honeyspace/transition/floating/IconShape$PathShape;


# direct methods
.method public synthetic constructor <init>(Landroid/animation/FloatArrayEvaluator;[F[FLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$PathShape;I)V
    .locals 0

    iput p6, p0, Lcom/honeyspace/transition/floating/b;->e:I

    iput-object p1, p0, Lcom/honeyspace/transition/floating/b;->h:Landroid/animation/FloatArrayEvaluator;

    iput-object p2, p0, Lcom/honeyspace/transition/floating/b;->i:[F

    iput-object p3, p0, Lcom/honeyspace/transition/floating/b;->j:[F

    iput-object p4, p0, Lcom/honeyspace/transition/floating/b;->k:Landroid/graphics/Path;

    iput-object p5, p0, Lcom/honeyspace/transition/floating/b;->l:Lcom/honeyspace/transition/floating/IconShape$PathShape;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 13

    iget v0, p0, Lcom/honeyspace/transition/floating/b;->e:I

    iget-object v1, p0, Lcom/honeyspace/transition/floating/b;->l:Lcom/honeyspace/transition/floating/IconShape$PathShape;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v2, p0, Lcom/honeyspace/transition/floating/b;->h:Landroid/animation/FloatArrayEvaluator;

    iget-object v3, p0, Lcom/honeyspace/transition/floating/b;->i:[F

    iget-object v4, p0, Lcom/honeyspace/transition/floating/b;->j:[F

    iget-object v5, p0, Lcom/honeyspace/transition/floating/b;->k:Landroid/graphics/Path;

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/transition/floating/IconShape$Circle;

    move-object v7, p1

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/transition/floating/IconShape$Circle;->b(Landroid/animation/FloatArrayEvaluator;[F[FLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$Circle;Landroid/animation/ValueAnimator;)V

    return-void

    :goto_0
    iget-object v7, p0, Lcom/honeyspace/transition/floating/b;->h:Landroid/animation/FloatArrayEvaluator;

    iget-object v8, p0, Lcom/honeyspace/transition/floating/b;->i:[F

    iget-object v9, p0, Lcom/honeyspace/transition/floating/b;->j:[F

    iget-object v10, p0, Lcom/honeyspace/transition/floating/b;->k:Landroid/graphics/Path;

    move-object v11, v1

    check-cast v11, Lcom/honeyspace/transition/floating/IconShape$TearDrop;

    move-object v12, p1

    invoke-static/range {v7 .. v12}, Lcom/honeyspace/transition/floating/IconShape$TearDrop;->b(Landroid/animation/FloatArrayEvaluator;[F[FLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$TearDrop;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
