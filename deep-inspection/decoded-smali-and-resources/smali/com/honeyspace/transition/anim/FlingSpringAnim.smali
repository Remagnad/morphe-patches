.class public final Lcom/honeyspace/transition/anim/FlingSpringAnim;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final flingAnim:Landroidx/dynamicanimation/animation/m;

.field private final skipFlingAnim:Z

.field private springAnim:Landroidx/dynamicanimation/animation/q;

.field private targetPosition:F


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/content/Context;Landroidx/dynamicanimation/animation/o;FFFFFFFFLandroidx/dynamicanimation/animation/h;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Landroid/content/Context;",
            "Landroidx/dynamicanimation/animation/o;",
            "FFFFFFFF",
            "Landroidx/dynamicanimation/animation/h;",
            ")V"
        }
    .end annotation

    move-object v1, p0

    move-object v3, p3

    move/from16 v0, p6

    move/from16 v2, p8

    move/from16 v4, p9

    const-string v5, "context"

    move-object v6, p2

    invoke-static {p2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "property"

    invoke-static {p3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v7, Lcom/honeyspace/transition/R$dimen;->swipe_up_rect_xy_fling_friction:I

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v5

    new-instance v8, Landroidx/dynamicanimation/animation/m;

    move-object v7, p1

    invoke-direct {v8, p1, p3}, Landroidx/dynamicanimation/animation/m;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    const/4 v9, 0x0

    cmpg-float v10, v5, v9

    if-lez v10, :cond_3

    const v10, -0x3f79999a    # -4.2f

    mul-float/2addr v5, v10

    iget-object v10, v8, Landroidx/dynamicanimation/animation/m;->s:Landroidx/dynamicanimation/animation/l;

    iput v5, v10, Landroidx/dynamicanimation/animation/l;->a:F

    move/from16 v5, p7

    invoke-virtual {v8, v5}, Landroidx/dynamicanimation/animation/k;->e(F)V

    iput v0, v8, Landroidx/dynamicanimation/animation/k;->a:F

    iput v2, v8, Landroidx/dynamicanimation/animation/k;->h:F

    iput v4, v8, Landroidx/dynamicanimation/animation/k;->g:F

    iput-object v8, v1, Lcom/honeyspace/transition/anim/FlingSpringAnim;->flingAnim:Landroidx/dynamicanimation/animation/m;

    move/from16 v5, p5

    iput v5, v1, Lcom/honeyspace/transition/anim/FlingSpringAnim;->targetPosition:F

    cmpg-float v2, p4, v2

    if-gtz v2, :cond_0

    cmpg-float v2, v0, v9

    if-ltz v2, :cond_1

    :cond_0
    cmpl-float v2, p4, v4

    if-ltz v2, :cond_2

    cmpl-float v0, v0, v9

    if-lez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, v1, Lcom/honeyspace/transition/anim/FlingSpringAnim;->skipFlingAnim:Z

    new-instance v9, Lcom/honeyspace/transition/anim/a;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move-object v3, p3

    move/from16 v4, p11

    move-object v5, p2

    move/from16 v6, p10

    move-object/from16 v7, p12

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/transition/anim/a;-><init>(Lcom/honeyspace/transition/anim/FlingSpringAnim;Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;FLandroid/content/Context;FLandroidx/dynamicanimation/animation/h;)V

    invoke-virtual {v8, v9}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    return-void

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Friction must be positive"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final _init_$lambda$1(Lcom/honeyspace/transition/anim/FlingSpringAnim;Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;FLandroid/content/Context;FLandroidx/dynamicanimation/animation/h;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    const-string p7, "this$0"

    invoke-static {p0, p7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p7, "$property"

    invoke-static {p2, p7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p7, "$context"

    invoke-static {p4, p7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p7, Landroidx/dynamicanimation/animation/q;

    invoke-direct {p7, p1, p2}, Landroidx/dynamicanimation/animation/q;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    iput p9, p7, Landroidx/dynamicanimation/animation/k;->b:F

    const/4 p1, 0x1

    iput-boolean p1, p7, Landroidx/dynamicanimation/animation/k;->c:Z

    iput p10, p7, Landroidx/dynamicanimation/animation/k;->a:F

    new-instance p1, Landroidx/dynamicanimation/animation/r;

    iget p2, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->targetPosition:F

    invoke-direct {p1, p2}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    invoke-direct {p0, p4}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->windowAnimScale(Landroid/content/Context;)F

    move-result p2

    div-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroidx/dynamicanimation/animation/r;->b(F)V

    invoke-virtual {p1, p5}, Landroidx/dynamicanimation/animation/r;->a(F)V

    iput-object p1, p7, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    invoke-virtual {p7, p6}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iget p1, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->targetPosition:F

    invoke-virtual {p7, p1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    iput-object p7, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->springAnim:Landroidx/dynamicanimation/animation/q;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/anim/FlingSpringAnim;Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;FLandroid/content/Context;FLandroidx/dynamicanimation/animation/h;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    invoke-static/range {p0 .. p10}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->_init_$lambda$1(Lcom/honeyspace/transition/anim/FlingSpringAnim;Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;FLandroid/content/Context;FLandroidx/dynamicanimation/animation/h;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void
.end method

.method public static synthetic updatePosition$default(Lcom/honeyspace/transition/anim/FlingSpringAnim;FFZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->updatePosition(FFZ)V

    return-void
.end method

.method private final windowAnimScale(Landroid/content/Context;)F
    .locals 0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method


# virtual methods
.method public final end()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->flingAnim:Landroidx/dynamicanimation/animation/m;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/k;->c()V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->springAnim:Landroidx/dynamicanimation/animation/q;

    if-eqz p0, :cond_1

    iget-object v0, p0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iget-wide v0, v0, Landroidx/dynamicanimation/animation/r;->b:D

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroidx/dynamicanimation/animation/q;->l()V

    :cond_1
    return-void
.end method

.method public final getTargetPosition()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->targetPosition:F

    return p0
.end method

.method public final start()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->flingAnim:Landroidx/dynamicanimation/animation/m;

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/k;->i()V

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->skipFlingAnim:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->flingAnim:Landroidx/dynamicanimation/animation/m;

    invoke-virtual {p0}, Landroidx/dynamicanimation/animation/k;->c()V

    :cond_0
    return-void
.end method

.method public final updatePosition(FFZ)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->flingAnim:Landroidx/dynamicanimation/animation/m;

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iput v1, v0, Landroidx/dynamicanimation/animation/k;->h:F

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Landroidx/dynamicanimation/animation/k;->g:F

    iput p2, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->targetPosition:F

    if-eqz p3, :cond_2

    iget-object p1, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->springAnim:Landroidx/dynamicanimation/animation/q;

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    iget-object p2, p1, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    if-eqz p2, :cond_1

    const p3, 0x48127c00    # 150000.0f

    invoke-virtual {p2, p3}, Landroidx/dynamicanimation/animation/r;->b(F)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    iput-object p2, p1, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->springAnim:Landroidx/dynamicanimation/animation/q;

    if-eqz p1, :cond_3

    iget p0, p0, Lcom/honeyspace/transition/anim/FlingSpringAnim;->targetPosition:F

    invoke-virtual {p1, p0}, Landroidx/dynamicanimation/animation/q;->k(F)V

    :cond_3
    return-void
.end method
