.class public final La4/x;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;
.implements Landroid/graphics/drawable/Animatable;


# instance fields
.field public A:Landroid/graphics/Bitmap;

.field public B:Landroid/graphics/Canvas;

.field public C:Landroid/graphics/Rect;

.field public D:Landroid/graphics/RectF;

.field public E:Lb4/a;

.field public F:Landroid/graphics/Rect;

.field public G:Landroid/graphics/Rect;

.field public H:Landroid/graphics/RectF;

.field public I:Landroid/graphics/RectF;

.field public J:Landroid/graphics/Matrix;

.field public K:Landroid/graphics/Matrix;

.field public L:Z

.field public M:I

.field public e:La4/j;

.field public final h:Lm4/c;

.field public i:Z

.field public j:Z

.field public k:Z

.field public final l:Ljava/util/ArrayList;

.field public m:Le4/a;

.field public n:Ljava/lang/String;

.field public o:Ly1/a;

.field public p:Z

.field public q:Z

.field public r:Z

.field public s:Li4/c;

.field public t:I

.field public u:Z

.field public v:Z

.field public w:Z

.field public x:La4/g0;

.field public y:Z

.field public final z:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Lm4/c;

    invoke-direct {v0}, Lm4/c;-><init>()V

    iput-object v0, p0, La4/x;->h:Lm4/c;

    const/4 v1, 0x1

    iput-boolean v1, p0, La4/x;->i:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, La4/x;->j:Z

    iput-boolean v2, p0, La4/x;->k:Z

    iput v1, p0, La4/x;->M:I

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v3, La4/v;

    invoke-direct {v3, v2, p0}, La4/v;-><init>(ILjava/lang/Object;)V

    iput-boolean v2, p0, La4/x;->q:Z

    iput-boolean v1, p0, La4/x;->r:Z

    const/16 v1, 0xff

    iput v1, p0, La4/x;->t:I

    sget-object v1, La4/g0;->e:La4/g0;

    iput-object v1, p0, La4/x;->x:La4/g0;

    iput-boolean v2, p0, La4/x;->y:Z

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, La4/x;->z:Landroid/graphics/Matrix;

    iput-boolean v2, p0, La4/x;->L:Z

    invoke-virtual {v0, v3}, Lm4/c;->b(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public static f(Landroid/graphics/RectF;Landroid/graphics/Rect;)V
    .locals 5

    iget v0, p0, Landroid/graphics/RectF;->left:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    iget v1, p0, Landroid/graphics/RectF;->top:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    iget v2, p0, Landroid/graphics/RectF;->right:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    float-to-double v3, p0

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p0, v3

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method


# virtual methods
.method public final a(Lf4/e;Ljava/lang/Object;Lfe/g;)V
    .locals 6

    iget-object v0, p0, La4/x;->s:Li4/c;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/t;

    invoke-direct {v1, p0, p1, p2, p3}, La4/t;-><init>(La4/x;Lf4/e;Ljava/lang/Object;Lfe/g;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    sget-object v1, Lf4/e;->c:Lf4/e;

    const/4 v2, 0x1

    if-ne p1, v1, :cond_1

    invoke-virtual {v0, p3, p2}, Li4/c;->e(Lfe/g;Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    iget-object v0, p1, Lf4/e;->b:Lf4/f;

    if-eqz v0, :cond_2

    invoke-interface {v0, p3, p2}, Lf4/f;->e(Lfe/g;Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, La4/x;->s:Li4/c;

    new-instance v3, Lf4/e;

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/String;

    invoke-direct {v3, v5}, Lf4/e;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1, p1, v4, v0, v3}, Li4/b;->d(Lf4/e;ILjava/util/ArrayList;Lf4/e;)V

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-ge v4, p1, :cond_3

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lf4/e;

    iget-object p1, p1, Lf4/e;->b:Lf4/f;

    invoke-interface {p1, p3, p2}, Lf4/f;->e(Lfe/g;Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/2addr v2, p1

    :goto_1
    if-eqz v2, :cond_5

    invoke-virtual {p0}, La4/x;->invalidateSelf()V

    sget-object p1, La4/a0;->E:Ljava/lang/Float;

    if-ne p2, p1, :cond_5

    iget-object p1, p0, La4/x;->h:Lm4/c;

    iget-object p2, p1, Lm4/c;->p:La4/j;

    if-nez p2, :cond_4

    const/4 p1, 0x0

    goto :goto_2

    :cond_4
    iget p1, p1, Lm4/c;->l:F

    iget p3, p2, La4/j;->k:F

    sub-float/2addr p1, p3

    iget p2, p2, La4/j;->l:F

    sub-float/2addr p2, p3

    div-float/2addr p1, p2

    :goto_2
    invoke-virtual {p0, p1}, La4/x;->t(F)V

    :cond_5
    return-void
.end method

.method public final b()Z
    .locals 1

    iget-boolean v0, p0, La4/x;->i:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, La4/x;->j:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final c()V
    .locals 37

    move-object/from16 v0, p0

    iget-object v3, v0, La4/x;->e:La4/j;

    if-nez v3, :cond_0

    return-void

    :cond_0
    new-instance v15, Li4/c;

    sget-object v1, Lk4/r;->a:Landroid/support/v4/media/n;

    iget-object v14, v3, La4/j;->j:Landroid/graphics/Rect;

    new-instance v13, Li4/f;

    move-object v1, v13

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    const-string v4, "__container"

    const-wide/16 v5, -0x1

    const/4 v7, 0x1

    const-wide/16 v8, -0x1

    const/4 v10, 0x0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v11

    new-instance v25, Lg4/d;

    move-object/from16 v12, v25

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v24, 0x0

    const/16 v34, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v33, 0x0

    invoke-direct/range {v25 .. v34}, Lg4/d;-><init>(Lf/u0;Lg4/e;Lg4/a;Lg4/b;Lg4/a;Lg4/b;Lg4/b;Lg4/b;Lg4/b;)V

    const/16 v16, 0x0

    move-object/from16 v35, v13

    move/from16 v13, v16

    move-object/from16 v19, v14

    move/from16 v14, v16

    move-object/from16 v36, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Rect;->width()I

    move-result v18

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Rect;->height()I

    move-result v19

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v22

    const/16 v23, 0x1

    const/16 v25, 0x0

    move-object/from16 v28, v3

    invoke-direct/range {v1 .. v27}, Li4/f;-><init>(Ljava/util/List;La4/j;Ljava/lang/String;JIJLjava/lang/String;Ljava/util/List;Lg4/d;IIIFFIILg4/a;Lw8/h0;Ljava/util/List;ILg4/b;ZLj4/c;Lw8/h;)V

    move-object/from16 v1, v28

    iget-object v2, v1, La4/j;->i:Ljava/util/List;

    move-object/from16 v4, v35

    move-object/from16 v3, v36

    invoke-direct {v3, v0, v4, v2, v1}, Li4/c;-><init>(La4/x;Li4/f;Ljava/util/List;La4/j;)V

    iput-object v3, v0, La4/x;->s:Li4/c;

    iget-boolean v1, v0, La4/x;->v:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Li4/c;->r(Z)V

    :cond_1
    iget-object v1, v0, La4/x;->s:Li4/c;

    iget-boolean v0, v0, La4/x;->r:Z

    iput-boolean v0, v1, Li4/c;->H:Z

    return-void
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, La4/x;->h:Lm4/c;

    iget-boolean v1, v0, Lm4/c;->q:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lm4/c;->cancel()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    iput v1, p0, La4/x;->M:I

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, La4/x;->e:La4/j;

    iput-object v1, p0, La4/x;->s:Li4/c;

    iput-object v1, p0, La4/x;->m:Le4/a;

    iput-object v1, v0, Lm4/c;->p:La4/j;

    const/high16 v1, -0x31000000

    iput v1, v0, Lm4/c;->n:F

    const/high16 v1, 0x4f000000

    iput v1, v0, Lm4/c;->o:F

    invoke-virtual {p0}, La4/x;->invalidateSelf()V

    return-void
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .locals 1

    iget-boolean v0, p0, La4/x;->k:Z

    if-eqz v0, :cond_1

    :try_start_0
    iget-boolean v0, p0, La4/x;->y:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, La4/x;->s:Li4/c;

    invoke-virtual {p0, p1, v0}, La4/x;->j(Landroid/graphics/Canvas;Li4/c;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, La4/x;->g(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    sget-object p1, Lm4/b;->a:Lm4/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, La4/x;->y:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, La4/x;->s:Li4/c;

    invoke-virtual {p0, p1, v0}, La4/x;->j(Landroid/graphics/Canvas;Li4/c;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1}, La4/x;->g(Landroid/graphics/Canvas;)V

    :goto_0
    const/4 p1, 0x0

    iput-boolean p1, p0, La4/x;->L:Z

    invoke-static {}, Lk9/a;->w()V

    return-void
.end method

.method public final e()V
    .locals 6

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, La4/x;->x:La4/g0;

    iget-boolean v2, v0, La4/j;->n:Z

    iget v0, v0, La4/j;->o:I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v4, :cond_2

    const/4 v5, 0x2

    if-eq v1, v5, :cond_1

    const/4 v1, 0x4

    if-le v0, v1, :cond_2

    :cond_1
    move v3, v4

    :cond_2
    iput-boolean v3, p0, La4/x;->y:Z

    return-void
.end method

.method public final g(Landroid/graphics/Canvas;)V
    .locals 6

    iget-object v0, p0, La4/x;->s:Li4/c;

    iget-object v1, p0, La4/x;->e:La4/j;

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, La4/x;->z:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->reset()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v1, La4/j;->j:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    iget-object v1, v1, La4/j;->j:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v3, v1

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Matrix;->preScale(FF)Z

    :cond_1
    iget p0, p0, La4/x;->t:I

    invoke-virtual {v0, p1, v2, p0}, Li4/b;->h(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final getAlpha()I
    .locals 0

    iget p0, p0, La4/x;->t:I

    return p0
.end method

.method public final getIntrinsicHeight()I
    .locals 0

    iget-object p0, p0, La4/x;->e:La4/j;

    if-nez p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    iget-object p0, p0, La4/j;->j:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final getIntrinsicWidth()I
    .locals 0

    iget-object p0, p0, La4/x;->e:La4/j;

    if-nez p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    iget-object p0, p0, La4/j;->j:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method public final h()V
    .locals 2

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, La4/x;->h:Lm4/c;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lm4/c;->k(Z)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    iput v1, p0, La4/x;->M:I

    :cond_0
    return-void
.end method

.method public final i()V
    .locals 5

    iget-object v0, p0, La4/x;->s:Li4/c;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v2, La4/r;

    invoke-direct {v2, p0, v1}, La4/r;-><init>(La4/x;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    invoke-virtual {p0}, La4/x;->e()V

    invoke-virtual {p0}, La4/x;->b()Z

    move-result v0

    iget-object v2, p0, La4/x;->h:Lm4/c;

    if-nez v0, :cond_1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_6

    :cond_1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_5

    iput-boolean v1, v2, Lm4/c;->q:Z

    invoke-virtual {v2}, Lm4/c;->f()Z

    move-result v0

    iget-object v3, v2, Lm4/c;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/animation/Animator$AnimatorListener;

    invoke-interface {v4, v2, v0}, Landroid/animation/Animator$AnimatorListener;->onAnimationStart(Landroid/animation/Animator;Z)V

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Lm4/c;->f()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v2}, Lm4/c;->c()F

    move-result v0

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Lm4/c;->d()F

    move-result v0

    :goto_1
    float-to-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Lm4/c;->o(F)V

    const-wide/16 v3, 0x0

    iput-wide v3, v2, Lm4/c;->k:J

    const/4 v0, 0x0

    iput v0, v2, Lm4/c;->m:I

    iget-boolean v3, v2, Lm4/c;->q:Z

    if-eqz v3, :cond_4

    invoke-virtual {v2, v0}, Lm4/c;->k(Z)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_4
    iput v1, p0, La4/x;->M:I

    goto :goto_2

    :cond_5
    const/4 v0, 0x2

    iput v0, p0, La4/x;->M:I

    :cond_6
    :goto_2
    invoke-virtual {p0}, La4/x;->b()Z

    move-result v0

    if-nez v0, :cond_8

    iget v0, v2, Lm4/c;->i:F

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-gez v0, :cond_7

    invoke-virtual {v2}, Lm4/c;->d()F

    move-result v0

    goto :goto_3

    :cond_7
    invoke-virtual {v2}, Lm4/c;->c()F

    move-result v0

    :goto_3
    float-to-int v0, v0

    invoke-virtual {p0, v0}, La4/x;->l(I)V

    invoke-virtual {v2, v1}, Lm4/c;->k(Z)V

    invoke-virtual {v2}, Lm4/c;->f()Z

    move-result v0

    invoke-virtual {v2, v0}, Lm4/c;->g(Z)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_8

    iput v1, p0, La4/x;->M:I

    :cond_8
    return-void
.end method

.method public final invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-interface {p1, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final invalidateSelf()V
    .locals 1

    iget-boolean v0, p0, La4/x;->L:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, La4/x;->L:Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    return-void
.end method

.method public final isRunning()Z
    .locals 0

    iget-object p0, p0, La4/x;->h:Lm4/c;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-boolean p0, p0, Lm4/c;->q:Z

    :goto_0
    return p0
.end method

.method public final j(Landroid/graphics/Canvas;Li4/c;)V
    .locals 9

    iget-object v0, p0, La4/x;->e:La4/j;

    if-eqz v0, :cond_c

    if-nez p2, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v0, p0, La4/x;->B:Landroid/graphics/Canvas;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, La4/x;->B:Landroid/graphics/Canvas;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, La4/x;->I:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, La4/x;->J:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, La4/x;->K:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, La4/x;->C:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, La4/x;->D:Landroid/graphics/RectF;

    new-instance v0, Lb4/a;

    invoke-direct {v0}, Lb4/a;-><init>()V

    iput-object v0, p0, La4/x;->E:Lb4/a;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, La4/x;->F:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, La4/x;->G:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, La4/x;->H:Landroid/graphics/RectF;

    :goto_0
    iget-object v0, p0, La4/x;->J:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getMatrix(Landroid/graphics/Matrix;)V

    iget-object v0, p0, La4/x;->C:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    iget-object v0, p0, La4/x;->C:Landroid/graphics/Rect;

    iget-object v1, p0, La4/x;->D:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, La4/x;->J:Landroid/graphics/Matrix;

    iget-object v1, p0, La4/x;->D:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    iget-object v0, p0, La4/x;->D:Landroid/graphics/RectF;

    iget-object v1, p0, La4/x;->C:Landroid/graphics/Rect;

    invoke-static {v0, v1}, La4/x;->f(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    iget-boolean v0, p0, La4/x;->r:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, La4/x;->I:Landroid/graphics/RectF;

    invoke-virtual {p0}, La4/x;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, La4/x;->getIntrinsicHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, La4/x;->I:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v1}, Li4/c;->f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    :goto_1
    iget-object v0, p0, La4/x;->J:Landroid/graphics/Matrix;

    iget-object v2, p0, La4/x;->I:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, La4/x;->getIntrinsicWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, La4/x;->getIntrinsicHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    iget-object v3, p0, La4/x;->I:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->left:F

    mul-float/2addr v4, v2

    iget v5, v3, Landroid/graphics/RectF;->top:F

    mul-float/2addr v5, v0

    iget v6, v3, Landroid/graphics/RectF;->right:F

    mul-float/2addr v6, v2

    iget v7, v3, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr v7, v0

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v3

    instance-of v4, v3, Landroid/view/View;

    const/4 v5, 0x1

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_4

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v3

    xor-int/2addr v3, v5

    goto :goto_3

    :cond_4
    :goto_2
    move v3, v1

    :goto_3
    if-nez v3, :cond_5

    iget-object v3, p0, La4/x;->I:Landroid/graphics/RectF;

    iget-object v4, p0, La4/x;->C:Landroid/graphics/Rect;

    iget v6, v4, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    iget v7, v4, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    iget v8, v4, Landroid/graphics/Rect;->right:I

    int-to-float v8, v8

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-virtual {v3, v6, v7, v8, v4}, Landroid/graphics/RectF;->intersect(FFFF)Z

    :cond_5
    iget-object v3, p0, La4/x;->I:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    iget-object v4, p0, La4/x;->I:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v4, v6

    if-eqz v3, :cond_c

    if-nez v4, :cond_6

    goto/16 :goto_6

    :cond_6
    iget-object v6, p0, La4/x;->A:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_9

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    if-lt v6, v3, :cond_9

    iget-object v6, p0, La4/x;->A:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    if-ge v6, v4, :cond_7

    goto :goto_4

    :cond_7
    iget-object v6, p0, La4/x;->A:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    if-gt v6, v3, :cond_8

    iget-object v6, p0, La4/x;->A:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    if-le v6, v4, :cond_a

    :cond_8
    iget-object v6, p0, La4/x;->A:Landroid/graphics/Bitmap;

    invoke-static {v6, v1, v1, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, p0, La4/x;->A:Landroid/graphics/Bitmap;

    iget-object v7, p0, La4/x;->B:Landroid/graphics/Canvas;

    invoke-virtual {v7, v6}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    iput-boolean v5, p0, La4/x;->L:Z

    goto :goto_5

    :cond_9
    :goto_4
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, p0, La4/x;->A:Landroid/graphics/Bitmap;

    iget-object v7, p0, La4/x;->B:Landroid/graphics/Canvas;

    invoke-virtual {v7, v6}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    iput-boolean v5, p0, La4/x;->L:Z

    :cond_a
    :goto_5
    iget-boolean v5, p0, La4/x;->L:Z

    if-eqz v5, :cond_b

    iget-object v5, p0, La4/x;->z:Landroid/graphics/Matrix;

    iget-object v6, p0, La4/x;->J:Landroid/graphics/Matrix;

    invoke-virtual {v5, v6}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    invoke-virtual {v5, v2, v0}, Landroid/graphics/Matrix;->preScale(FF)Z

    iget-object v0, p0, La4/x;->I:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    iget v0, v0, Landroid/graphics/RectF;->top:F

    neg-float v0, v0

    invoke-virtual {v5, v2, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v0, p0, La4/x;->A:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v0, p0, La4/x;->B:Landroid/graphics/Canvas;

    iget v2, p0, La4/x;->t:I

    invoke-virtual {p2, v0, v5, v2}, Li4/b;->h(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    iget-object p2, p0, La4/x;->J:Landroid/graphics/Matrix;

    iget-object v0, p0, La4/x;->K:Landroid/graphics/Matrix;

    invoke-virtual {p2, v0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    iget-object p2, p0, La4/x;->K:Landroid/graphics/Matrix;

    iget-object v0, p0, La4/x;->H:Landroid/graphics/RectF;

    iget-object v2, p0, La4/x;->I:Landroid/graphics/RectF;

    invoke-virtual {p2, v0, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object p2, p0, La4/x;->H:Landroid/graphics/RectF;

    iget-object v0, p0, La4/x;->G:Landroid/graphics/Rect;

    invoke-static {p2, v0}, La4/x;->f(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    :cond_b
    iget-object p2, p0, La4/x;->F:Landroid/graphics/Rect;

    invoke-virtual {p2, v1, v1, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p2, p0, La4/x;->A:Landroid/graphics/Bitmap;

    iget-object v0, p0, La4/x;->F:Landroid/graphics/Rect;

    iget-object v1, p0, La4/x;->G:Landroid/graphics/Rect;

    iget-object p0, p0, La4/x;->E:Lb4/a;

    invoke-virtual {p1, p2, v0, v1, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_c
    :goto_6
    return-void
.end method

.method public final k()V
    .locals 4

    iget-object v0, p0, La4/x;->s:Li4/c;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v2, La4/r;

    invoke-direct {v2, p0, v1}, La4/r;-><init>(La4/x;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    invoke-virtual {p0}, La4/x;->e()V

    invoke-virtual {p0}, La4/x;->b()Z

    move-result v0

    iget-object v2, p0, La4/x;->h:Lm4/c;

    const/4 v3, 0x1

    if-nez v0, :cond_1

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_5

    :cond_1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_4

    iput-boolean v3, v2, Lm4/c;->q:Z

    invoke-virtual {v2, v1}, Lm4/c;->k(Z)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    const-wide/16 v0, 0x0

    iput-wide v0, v2, Lm4/c;->k:J

    invoke-virtual {v2}, Lm4/c;->f()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, v2, Lm4/c;->l:F

    invoke-virtual {v2}, Lm4/c;->d()F

    move-result v1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2

    invoke-virtual {v2}, Lm4/c;->c()F

    move-result v0

    iput v0, v2, Lm4/c;->l:F

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Lm4/c;->f()Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, v2, Lm4/c;->l:F

    invoke-virtual {v2}, Lm4/c;->c()F

    move-result v1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3

    invoke-virtual {v2}, Lm4/c;->d()F

    move-result v0

    iput v0, v2, Lm4/c;->l:F

    :cond_3
    :goto_0
    iput v3, p0, La4/x;->M:I

    goto :goto_1

    :cond_4
    const/4 v0, 0x3

    iput v0, p0, La4/x;->M:I

    :cond_5
    :goto_1
    invoke-virtual {p0}, La4/x;->b()Z

    move-result v0

    if-nez v0, :cond_7

    iget v0, v2, Lm4/c;->i:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_6

    invoke-virtual {v2}, Lm4/c;->d()F

    move-result v0

    goto :goto_2

    :cond_6
    invoke-virtual {v2}, Lm4/c;->c()F

    move-result v0

    :goto_2
    float-to-int v0, v0

    invoke-virtual {p0, v0}, La4/x;->l(I)V

    invoke-virtual {v2, v3}, Lm4/c;->k(Z)V

    invoke-virtual {v2}, Lm4/c;->f()Z

    move-result v0

    invoke-virtual {v2, v0}, Lm4/c;->g(Z)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_7

    iput v3, p0, La4/x;->M:I

    :cond_7
    return-void
.end method

.method public final l(I)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/q;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, v2}, La4/q;-><init>(La4/x;II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    iget-object p0, p0, La4/x;->h:Lm4/c;

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lm4/c;->o(F)V

    return-void
.end method

.method public final m(I)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/q;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, La4/q;-><init>(La4/x;II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    int-to-float p1, p1

    const v0, 0x3f7d70a4    # 0.99f

    add-float/2addr p1, v0

    iget-object p0, p0, La4/x;->h:Lm4/c;

    iget v0, p0, Lm4/c;->n:F

    invoke-virtual {p0, v0, p1}, Lm4/c;->q(FF)V

    return-void
.end method

.method public final n(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/s;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, La4/s;-><init>(La4/x;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    invoke-virtual {v0, p1}, La4/j;->c(Ljava/lang/String;)Lf4/h;

    move-result-object v0

    if-eqz v0, :cond_1

    iget p1, v0, Lf4/h;->b:F

    iget v0, v0, Lf4/h;->c:F

    add-float/2addr p1, v0

    float-to-int p1, p1

    invoke-virtual {p0, p1}, La4/x;->m(I)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot find marker with name "

    const-string v1, "."

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final o(F)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/p;

    const/4 v2, 0x2

    invoke-direct {v1, p0, p1, v2}, La4/p;-><init>(La4/x;FI)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    iget v1, v0, La4/j;->k:F

    iget v0, v0, La4/j;->l:F

    sget-object v2, Lm4/e;->a:Landroid/graphics/PointF;

    invoke-static {v0, v1, p1, v1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p1

    iget-object p0, p0, La4/x;->h:Lm4/c;

    iget v0, p0, Lm4/c;->n:F

    invoke-virtual {p0, v0, p1}, Lm4/c;->q(FF)V

    return-void
.end method

.method public final p(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    iget-object v1, p0, La4/x;->l:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, La4/s;

    const/4 v2, 0x2

    invoke-direct {v0, p0, p1, v2}, La4/s;-><init>(La4/x;Ljava/lang/String;I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    invoke-virtual {v0, p1}, La4/j;->c(Ljava/lang/String;)Lf4/h;

    move-result-object v0

    if-eqz v0, :cond_2

    iget p1, v0, Lf4/h;->b:F

    float-to-int p1, p1

    iget v0, v0, Lf4/h;->c:F

    float-to-int v0, v0

    add-int/2addr v0, p1

    iget-object v2, p0, La4/x;->e:La4/j;

    if-nez v2, :cond_1

    new-instance v2, La4/u;

    invoke-direct {v2, p0, p1, v0}, La4/u;-><init>(La4/x;II)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    int-to-float p1, p1

    int-to-float v0, v0

    const v1, 0x3f7d70a4    # 0.99f

    add-float/2addr v0, v1

    iget-object p0, p0, La4/x;->h:Lm4/c;

    invoke-virtual {p0, p1, v0}, Lm4/c;->q(FF)V

    :goto_0
    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot find marker with name "

    const-string v1, "."

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final q(I)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/q;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, La4/q;-><init>(La4/x;II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    int-to-float p1, p1

    iget-object p0, p0, La4/x;->h:Lm4/c;

    iget v0, p0, Lm4/c;->o:F

    float-to-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p0, p1, v0}, Lm4/c;->q(FF)V

    return-void
.end method

.method public final r(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/s;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, La4/s;-><init>(La4/x;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    invoke-virtual {v0, p1}, La4/j;->c(Ljava/lang/String;)Lf4/h;

    move-result-object v0

    if-eqz v0, :cond_1

    iget p1, v0, Lf4/h;->b:F

    float-to-int p1, p1

    invoke-virtual {p0, p1}, La4/x;->q(I)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot find marker with name "

    const-string v1, "."

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final s(F)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/p;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, La4/p;-><init>(La4/x;FI)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    iget v1, v0, La4/j;->k:F

    iget v0, v0, La4/j;->l:F

    sget-object v2, Lm4/e;->a:Landroid/graphics/PointF;

    invoke-static {v0, v1, p1, v1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, La4/x;->q(I)V

    return-void
.end method

.method public final scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-interface {p1, p0, p2, p3, p4}, Landroid/graphics/drawable/Drawable$Callback;->scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V

    return-void
.end method

.method public final setAlpha(I)V
    .locals 0

    iput p1, p0, La4/x;->t:I

    invoke-virtual {p0}, La4/x;->invalidateSelf()V

    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    const-string p0, "Use addColorFilter instead."

    invoke-static {p0}, Lm4/b;->b(Ljava/lang/String;)V

    return-void
.end method

.method public final setVisible(ZZ)Z
    .locals 3

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p2

    const/4 v2, 0x3

    if-eqz p1, :cond_1

    iget p1, p0, La4/x;->M:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, La4/x;->i()V

    goto :goto_0

    :cond_0
    if-ne p1, v2, :cond_3

    invoke-virtual {p0}, La4/x;->k()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, La4/x;->h:Lm4/c;

    iget-boolean p1, p1, Lm4/c;->q:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, La4/x;->h()V

    iput v2, p0, La4/x;->M:I

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    iput v1, p0, La4/x;->M:I

    :cond_3
    :goto_0
    return p2
.end method

.method public final start()V
    .locals 2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, La4/x;->i()V

    return-void
.end method

.method public final stop()V
    .locals 3

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, La4/x;->h:Lm4/c;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lm4/c;->k(Z)V

    invoke-virtual {v0}, Lm4/c;->f()Z

    move-result v2

    invoke-virtual {v0, v2}, Lm4/c;->g(Z)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    iput v1, p0, La4/x;->M:I

    :cond_0
    return-void
.end method

.method public final t(F)V
    .locals 3

    iget-object v0, p0, La4/x;->e:La4/j;

    if-nez v0, :cond_0

    iget-object v0, p0, La4/x;->l:Ljava/util/ArrayList;

    new-instance v1, La4/p;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, La4/p;-><init>(La4/x;FI)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    iget v1, v0, La4/j;->k:F

    iget v0, v0, La4/j;->l:F

    sget-object v2, Lm4/e;->a:Landroid/graphics/PointF;

    invoke-static {v0, v1, p1, v1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p1

    iget-object p0, p0, La4/x;->h:Lm4/c;

    invoke-virtual {p0, p1}, Lm4/c;->o(F)V

    invoke-static {}, Lk9/a;->w()V

    return-void
.end method

.method public final unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-interface {p1, p0, p2}, Landroid/graphics/drawable/Drawable$Callback;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V

    return-void
.end method
