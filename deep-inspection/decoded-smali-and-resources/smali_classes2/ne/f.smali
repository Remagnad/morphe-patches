.class public final Lne/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final A:[F

.field public static final B:F

.field public static final C:[[F

.field public static final D:[[F

.field public static final E:[F

.field public static final F:[F

.field public static final G:Z

.field public static final H:Z

.field public static final I:Lne/e;

.field public static final z:F


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:F

.field public f:F

.field public g:J

.field public h:I

.field public i:I

.field public j:I

.field public k:Z

.field public l:I

.field public final m:F

.field public n:I

.field public final o:F

.field public p:I

.field public q:J

.field public r:J

.field public final s:I

.field public t:Z

.field public final u:Landroid/content/Context;

.field public v:Landroidx/dynamicanimation/animation/q;

.field public w:Z

.field public x:Z

.field public y:Ljava/lang/Runnable;


# direct methods
.method public static constructor <clinit>()V
    .locals 23

    const-wide v0, 0x3fe8f5c28f5c28f6L    # 0.78

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    double-to-float v0, v0

    sput v0, Lne/f;->z:F

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lne/f;->A:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    sput v1, Lne/f;->B:F

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    sput-object v1, Lne/f;->C:[[F

    new-array v4, v0, [I

    fill-array-data v4, :array_2

    invoke-static {v3, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[F

    sput-object v3, Lne/f;->D:[[F

    aget-object v1, v1, v2

    sput-object v1, Lne/f;->E:[F

    aget-object v1, v3, v2

    sput-object v1, Lne/f;->F:[F

    sput-boolean v2, Lne/f;->G:Z

    sput-boolean v2, Lne/f;->H:Z

    new-instance v1, Lne/e;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lne/e;-><init>(I)V

    sput-object v1, Lne/f;->I:Lne/e;

    move v1, v2

    :goto_0
    if-ge v1, v0, :cond_5

    sget-object v3, Lne/f;->A:[F

    aget v3, v3, v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v5, v3, v4

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v3, v6, v3

    mul-float/2addr v3, v6

    sub-float v3, v6, v3

    const/4 v7, 0x0

    move v9, v2

    move v8, v7

    :goto_1
    const/16 v10, 0x64

    if-ge v9, v10, :cond_4

    int-to-float v10, v9

    const/high16 v11, 0x42c80000    # 100.0f

    div-float v11, v10, v11

    move v10, v6

    :goto_2
    sub-float v12, v10, v7

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v12, v13

    add-float/2addr v12, v7

    const/high16 v14, 0x40400000    # 3.0f

    mul-float v15, v12, v14

    sub-float v16, v6, v12

    mul-float v15, v15, v16

    mul-float v17, v16, v5

    mul-float v18, v12, v3

    add-float v18, v18, v17

    mul-float v18, v18, v15

    mul-float v17, v12, v12

    mul-float v17, v17, v12

    add-float v18, v18, v17

    sub-float v19, v18, v11

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(F)F

    move-result v0

    move/from16 v20, v3

    float-to-double v2, v0

    const-wide v21, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v0, v2, v21

    if-gez v0, :cond_2

    sget-object v0, Lne/f;->C:[[F

    aget-object v0, v0, v1

    mul-float v16, v16, v4

    add-float v16, v16, v12

    mul-float v16, v16, v15

    add-float v16, v16, v17

    aput v16, v0, v9

    move v0, v6

    :goto_3
    sub-float v2, v0, v8

    div-float/2addr v2, v13

    add-float/2addr v2, v8

    mul-float v3, v2, v14

    sub-float v10, v6, v2

    mul-float/2addr v3, v10

    mul-float v12, v10, v4

    add-float/2addr v12, v2

    mul-float/2addr v12, v3

    mul-float v15, v2, v2

    mul-float/2addr v15, v2

    add-float/2addr v12, v15

    sub-float v16, v12, v11

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-double v13, v4

    cmpg-double v4, v13, v21

    if-gez v4, :cond_0

    sget-object v0, Lne/f;->D:[[F

    aget-object v0, v0, v1

    mul-float/2addr v10, v5

    mul-float v2, v2, v20

    add-float/2addr v2, v10

    mul-float/2addr v2, v3

    add-float/2addr v2, v15

    aput v2, v0, v9

    add-int/lit8 v9, v9, 0x1

    move/from16 v3, v20

    const/4 v0, 0x2

    const/4 v2, 0x0

    const/high16 v4, 0x3f000000    # 0.5f

    goto :goto_1

    :cond_0
    cmpl-float v3, v12, v11

    if-lez v3, :cond_1

    move v0, v2

    goto :goto_4

    :cond_1
    move v8, v2

    :goto_4
    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v13, 0x40000000    # 2.0f

    const/high16 v14, 0x40400000    # 3.0f

    goto :goto_3

    :cond_2
    cmpl-float v0, v18, v11

    if-lez v0, :cond_3

    move v10, v12

    goto :goto_5

    :cond_3
    move v7, v12

    :goto_5
    move/from16 v3, v20

    const/4 v0, 0x2

    const/4 v2, 0x0

    const/high16 v4, 0x3f000000    # 0.5f

    goto/16 :goto_2

    :cond_4
    sget-object v0, Lne/f;->C:[[F

    aget-object v0, v0, v1

    sget-object v2, Lne/f;->D:[[F

    aget-object v2, v2, v1

    aput v6, v2, v10

    aput v6, v0, v10

    add-int/lit8 v1, v1, 0x1

    const/4 v0, 0x2

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_5
    return-void

    :array_0
    .array-data 4
        0x3eb33333    # 0.35f
        0x3e851eb8    # 0.26f
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x65
    .end array-data

    :array_2
    .array-data 4
        0x2
        0x65
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/view/ViewConfiguration;->getScrollFriction()F

    move-result v0

    iput v0, p0, Lne/f;->m:F

    const/4 v0, 0x0

    iput v0, p0, Lne/f;->n:I

    iput v0, p0, Lne/f;->p:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lne/f;->q:J

    iput-wide v1, p0, Lne/f;->r:J

    iput-boolean v0, p0, Lne/f;->t:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lne/f;->y:Ljava/lang/Runnable;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lne/f;->k:Z

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x43200000    # 160.0f

    mul-float/2addr v0, v1

    const v1, 0x43c10b3d

    mul-float/2addr v0, v1

    const v1, 0x3f570a3d    # 0.84f

    mul-float/2addr v0, v1

    iput v0, p0, Lne/f;->o:F

    sget-boolean v0, Lne/f;->G:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Lne/f;->s:I

    :cond_0
    iput-object p1, p0, Lne/f;->u:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a(III)V
    .locals 3

    sub-int/2addr p2, p1

    sub-int/2addr p3, p1

    int-to-float p1, p3

    int-to-float p2, p2

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p3, p1, p2

    float-to-int p3, p3

    const/16 v0, 0x64

    if-ge p3, v0, :cond_0

    int-to-float v0, p3

    div-float/2addr v0, p2

    add-int/lit8 v1, p3, 0x1

    int-to-float v2, v1

    div-float/2addr v2, p2

    sget-object p2, Lne/f;->F:[F

    aget p3, p2, p3

    aget p2, p2, v1

    sub-float/2addr p1, v0

    sub-float/2addr v2, v0

    div-float/2addr p1, v2

    invoke-static {p2, p3, p1, p3}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p1

    iget p2, p0, Lne/f;->h:I

    int-to-float p2, p2

    mul-float/2addr p2, p1

    float-to-int p1, p2

    iput p1, p0, Lne/f;->h:I

    :cond_0
    return-void
.end method

.method public final b()Z
    .locals 5

    iget v0, p0, Lne/f;->n:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-wide v0, p0, Lne/f;->g:J

    iget v3, p0, Lne/f;->h:I

    int-to-long v3, v3

    add-long/2addr v0, v3

    iput-wide v0, p0, Lne/f;->g:J

    iget v0, p0, Lne/f;->c:I

    iget v1, p0, Lne/f;->a:I

    invoke-virtual {p0, v0, v1}, Lne/f;->g(II)V

    goto :goto_1

    :cond_1
    return v1

    :cond_2
    iget v0, p0, Lne/f;->h:I

    iget v3, p0, Lne/f;->i:I

    if-ge v0, v3, :cond_4

    iget v1, p0, Lne/f;->c:I

    iput v1, p0, Lne/f;->a:I

    iput v1, p0, Lne/f;->b:I

    iget v1, p0, Lne/f;->e:F

    float-to-int v1, v1

    iput v1, p0, Lne/f;->d:I

    if-lez v1, :cond_3

    const/high16 v1, -0x3b060000    # -2000.0f

    goto :goto_0

    :cond_3
    const/high16 v1, 0x44fa0000    # 2000.0f

    :goto_0
    iput v1, p0, Lne/f;->f:F

    iget-wide v3, p0, Lne/f;->g:J

    int-to-long v0, v0

    add-long/2addr v3, v0

    iput-wide v3, p0, Lne/f;->g:J

    invoke-virtual {p0}, Lne/f;->f()V

    :goto_1
    invoke-virtual {p0}, Lne/f;->h()Z

    return v2

    :cond_4
    return v1
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    if-eqz v0, :cond_0

    iget-boolean v1, v0, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroidx/dynamicanimation/animation/k;->c()V

    :cond_0
    iget-boolean v0, p0, Lne/f;->t:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/SemPerfManagerCompat;->onSmoothScrollEvent(Z)V

    iput-boolean v0, p0, Lne/f;->t:Z

    :cond_1
    iget v0, p0, Lne/f;->c:I

    iput v0, p0, Lne/f;->b:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lne/f;->k:Z

    return-void
.end method

.method public final d(IIIIILjava/lang/Runnable;)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    iput v5, v0, Lne/f;->l:I

    const/4 v5, 0x0

    iput-boolean v5, v0, Lne/f;->k:Z

    iput v2, v0, Lne/f;->d:I

    int-to-float v6, v2

    iput v6, v0, Lne/f;->e:F

    iput v5, v0, Lne/f;->i:I

    iput v5, v0, Lne/f;->h:I

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    sub-long/2addr v7, v9

    iput-wide v7, v0, Lne/f;->g:J

    iput v1, v0, Lne/f;->a:I

    iput v1, v0, Lne/f;->b:I

    if-gt v1, v4, :cond_c

    if-ge v1, v3, :cond_0

    goto/16 :goto_3

    :cond_0
    iput v5, v0, Lne/f;->n:I

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v2, :cond_4

    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->abs(I)I

    move-result v7

    int-to-float v7, v7

    sget v8, Lne/f;->B:F

    mul-float/2addr v8, v7

    iget v7, v0, Lne/f;->m:F

    iget v9, v0, Lne/f;->o:F

    mul-float/2addr v7, v9

    div-float/2addr v8, v7

    float-to-double v7, v8

    invoke-static {v7, v8}, Ljava/lang/Math;->log(D)D

    move-result-wide v7

    sget v9, Lne/f;->z:F

    float-to-double v9, v9

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v9, v11

    sget-boolean v11, Lne/f;->G:Z

    if-eqz v11, :cond_2

    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->abs(I)I

    move-result v14

    int-to-float v14, v14

    iget v15, v0, Lne/f;->s:I

    int-to-float v15, v15

    div-float/2addr v14, v15

    const/high16 v15, 0x42c80000    # 100.0f

    mul-float/2addr v14, v15

    float-to-int v14, v14

    const/16 v15, 0x64

    if-le v14, v15, :cond_1

    move v14, v15

    :cond_1
    sget-object v15, Lne/f;->E:[F

    aget v14, v15, v14

    const v15, 0x402ccccd    # 2.7f

    const v12, 0x3fb9999a    # 1.45f

    invoke-static {v5, v14, v15, v12}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v5

    float-to-double v12, v5

    const-wide v14, 0x408f400000000000L    # 1000.0

    mul-double/2addr v12, v14

    div-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    mul-double/2addr v7, v12

    goto :goto_0

    :cond_2
    const-wide v14, 0x408f400000000000L    # 1000.0

    div-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    mul-double/2addr v7, v14

    :goto_0
    double-to-int v5, v7

    iput v5, v0, Lne/f;->i:I

    iput v5, v0, Lne/f;->h:I

    invoke-virtual {v0, v2}, Lne/f;->e(I)D

    move-result-wide v7

    if-eqz v11, :cond_5

    iget-boolean v5, v0, Lne/f;->t:Z

    if-nez v5, :cond_5

    const/16 v5, 0x320

    if-ge v2, v5, :cond_3

    const/16 v5, -0x320

    if-gt v2, v5, :cond_5

    :cond_3
    const/4 v2, 0x1

    invoke-static {v2}, Lcom/android/systemui/shared/launcher/SemPerfManagerCompat;->onSmoothScrollEvent(Z)V

    iput-boolean v2, v0, Lne/f;->t:Z

    goto :goto_1

    :cond_4
    const-wide/16 v7, 0x0

    :cond_5
    :goto_1
    const-wide v9, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v7, v9

    invoke-static {v6}, Ljava/lang/Math;->signum(F)F

    move-result v2

    float-to-double v9, v2

    mul-double/2addr v7, v9

    double-to-int v2, v7

    iput v2, v0, Lne/f;->j:I

    add-int/2addr v1, v2

    iput v1, v0, Lne/f;->c:I

    if-ge v1, v3, :cond_6

    iget v2, v0, Lne/f;->a:I

    invoke-virtual {v0, v2, v1, v3}, Lne/f;->a(III)V

    iput v3, v0, Lne/f;->c:I

    :cond_6
    iget v1, v0, Lne/f;->c:I

    if-le v1, v4, :cond_7

    iget v2, v0, Lne/f;->a:I

    invoke-virtual {v0, v2, v1, v4}, Lne/f;->a(III)V

    iput v4, v0, Lne/f;->c:I

    :cond_7
    sget-boolean v1, Lne/f;->H:Z

    if-eqz v1, :cond_8

    const/4 v1, 0x0

    iput v1, v0, Lne/f;->p:I

    :cond_8
    iget-boolean v1, v0, Lne/f;->w:Z

    if-eqz v1, :cond_b

    iget-object v1, v0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    if-eqz v1, :cond_9

    iget-boolean v2, v1, Landroidx/dynamicanimation/animation/k;->f:Z

    if-eqz v2, :cond_9

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/k;->c()V

    :cond_9
    const/4 v1, 0x3

    iput v1, v0, Lne/f;->n:I

    new-instance v1, Landroidx/dynamicanimation/animation/q;

    sget-object v2, Lne/f;->I:Lne/e;

    invoke-direct {v1, v0, v2}, Landroidx/dynamicanimation/animation/q;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    iput-object v1, v0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    iget-object v3, v0, Lne/f;->u:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0702a1

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v1, v5}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    const v4, 0x7f0702a0

    invoke-virtual {v3, v4, v2, v5}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    new-instance v3, Landroidx/dynamicanimation/animation/r;

    iget v4, v0, Lne/f;->c:I

    int-to-float v4, v4

    invoke-direct {v3, v4}, Landroidx/dynamicanimation/animation/r;-><init>(F)V

    invoke-virtual {v1}, Landroid/util/TypedValue;->getFloat()F

    move-result v1

    invoke-virtual {v3, v1}, Landroidx/dynamicanimation/animation/r;->b(F)V

    iget-boolean v1, v0, Lne/f;->x:Z

    if-eqz v1, :cond_a

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v3, v1}, Landroidx/dynamicanimation/animation/r;->a(F)V

    goto :goto_2

    :cond_a
    invoke-virtual {v2}, Landroid/util/TypedValue;->getFloat()F

    move-result v1

    invoke-virtual {v3, v1}, Landroidx/dynamicanimation/animation/r;->a(F)V

    :goto_2
    iget-object v1, v0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    iput-object v3, v1, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    iput v6, v1, Landroidx/dynamicanimation/animation/k;->a:F

    new-instance v2, Lne/d;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0}, Lne/d;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    iget-object v1, v0, Lne/f;->v:Landroidx/dynamicanimation/animation/q;

    invoke-virtual {v1}, Landroidx/dynamicanimation/animation/q;->i()V

    move-object/from16 v1, p6

    iput-object v1, v0, Lne/f;->y:Ljava/lang/Runnable;

    :cond_b
    return-void

    :cond_c
    :goto_3
    if-le v1, v3, :cond_d

    if-ge v1, v4, :cond_d

    const-string v1, "OverScroller"

    const-string v2, "startAfterEdge called from a valid position"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    iput-boolean v1, v0, Lne/f;->k:Z

    goto/16 :goto_9

    :cond_d
    const/4 v7, 0x1

    if-le v1, v4, :cond_e

    move v8, v7

    goto :goto_4

    :cond_e
    move v8, v5

    :goto_4
    if-eqz v8, :cond_f

    move v9, v4

    goto :goto_5

    :cond_f
    move v9, v3

    :goto_5
    sub-int v10, v1, v9

    mul-int v11, v10, v2

    if-ltz v11, :cond_10

    move v5, v7

    :cond_10
    if-eqz v5, :cond_13

    if-nez v2, :cond_11

    goto :goto_6

    :cond_11
    move v10, v2

    :goto_6
    if-lez v10, :cond_12

    const/high16 v3, -0x3b060000    # -2000.0f

    goto :goto_7

    :cond_12
    const/high16 v3, 0x44fa0000    # 2000.0f

    :goto_7
    iput v3, v0, Lne/f;->f:F

    neg-int v2, v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    mul-float/2addr v6, v6

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v6, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    div-float/2addr v6, v3

    sub-int v1, v9, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v6, v1

    float-to-double v3, v6

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    mul-double/2addr v3, v5

    iget v1, v0, Lne/f;->f:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v5, v1

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v1, v3

    iget-wide v3, v0, Lne/f;->g:J

    const/high16 v5, 0x447a0000    # 1000.0f

    sub-float v2, v1, v2

    mul-float/2addr v2, v5

    float-to-int v2, v2

    int-to-long v5, v2

    sub-long/2addr v3, v5

    iput-wide v3, v0, Lne/f;->g:J

    iput v9, v0, Lne/f;->a:I

    iput v9, v0, Lne/f;->b:I

    iget v2, v0, Lne/f;->f:F

    neg-float v2, v2

    mul-float/2addr v2, v1

    float-to-int v1, v2

    iput v1, v0, Lne/f;->d:I

    invoke-virtual/range {p0 .. p0}, Lne/f;->f()V

    goto :goto_9

    :cond_13
    invoke-virtual {v0, v2}, Lne/f;->e(I)D

    move-result-wide v5

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v7

    int-to-double v10, v7

    cmpl-double v5, v5, v10

    if-lez v5, :cond_16

    if-eqz v8, :cond_14

    goto :goto_8

    :cond_14
    move v3, v1

    :goto_8
    if-eqz v8, :cond_15

    move v4, v1

    :cond_15
    iget v5, v0, Lne/f;->l:I

    new-instance v6, Lxd/z;

    const/4 v7, 0x2

    invoke-direct {v6, v7}, Lxd/z;-><init>(I)V

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual/range {v0 .. v6}, Lne/f;->d(IIIIILjava/lang/Runnable;)V

    goto :goto_9

    :cond_16
    invoke-virtual {v0, v1, v9}, Lne/f;->g(II)V

    :goto_9
    return-void
.end method

.method public final e(I)D
    .locals 10

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    sget v1, Lne/f;->B:F

    mul-float/2addr v1, v0

    iget v0, p0, Lne/f;->m:F

    iget v2, p0, Lne/f;->o:F

    mul-float v3, v0, v2

    div-float/2addr v1, v3

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->log(D)D

    move-result-wide v3

    sget v1, Lne/f;->z:F

    float-to-double v5, v1

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    sub-double v7, v5, v7

    sget-boolean v1, Lne/f;->G:Z

    if-eqz v1, :cond_1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    iget p0, p0, Lne/f;->s:I

    int-to-float p0, p0

    div-float/2addr p1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float/2addr p1, p0

    float-to-int p0, p1

    const/16 p1, 0x64

    if-le p0, p1, :cond_0

    move p0, p1

    :cond_0
    sget-object p1, Lne/f;->E:[F

    aget p0, p1, p0

    const/high16 p1, 0x3f800000    # 1.0f

    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v9, 0x3fa00000    # 1.25f

    invoke-static {p1, p0, v1, v9}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p0

    float-to-double p0, p0

    float-to-double v0, v0

    mul-double/2addr p0, v0

    float-to-double v0, v2

    mul-double/2addr p0, v0

    div-double/2addr v5, v7

    mul-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    goto :goto_0

    :cond_1
    mul-float/2addr v0, v2

    float-to-double p0, v0

    div-double/2addr v5, v7

    mul-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    :goto_0
    mul-double/2addr v0, p0

    return-wide v0
.end method

.method public final f()V
    .locals 6

    iget v0, p0, Lne/f;->d:I

    int-to-float v1, v0

    int-to-float v0, v0

    mul-float/2addr v1, v0

    iget v0, p0, Lne/f;->f:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    div-float v0, v1, v0

    iget v3, p0, Lne/f;->d:I

    int-to-float v3, v3

    invoke-static {v3}, Ljava/lang/Math;->signum(F)F

    move-result v3

    iget v4, p0, Lne/f;->l:I

    int-to-float v5, v4

    cmpl-float v5, v0, v5

    if-lez v5, :cond_0

    neg-float v0, v3

    mul-float/2addr v0, v1

    int-to-float v1, v4

    mul-float/2addr v1, v2

    div-float/2addr v0, v1

    iput v0, p0, Lne/f;->f:F

    int-to-float v0, v4

    :cond_0
    float-to-int v1, v0

    iput v1, p0, Lne/f;->l:I

    const/4 v1, 0x2

    iput v1, p0, Lne/f;->n:I

    iget v1, p0, Lne/f;->a:I

    iget v2, p0, Lne/f;->d:I

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    neg-float v0, v0

    :goto_0
    float-to-int v0, v0

    add-int/2addr v1, v0

    iput v1, p0, Lne/f;->c:I

    const/high16 v0, 0x447a0000    # 1000.0f

    int-to-float v1, v2

    mul-float/2addr v1, v0

    iget v0, p0, Lne/f;->f:F

    div-float/2addr v1, v0

    float-to-int v0, v1

    neg-int v0, v0

    iput v0, p0, Lne/f;->h:I

    sget-boolean v0, Lne/f;->H:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput v0, p0, Lne/f;->p:I

    :cond_2
    return-void
.end method

.method public final g(II)V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lne/f;->k:Z

    const/4 v0, 0x1

    iput v0, p0, Lne/f;->n:I

    iput p1, p0, Lne/f;->a:I

    iput p1, p0, Lne/f;->b:I

    iput p2, p0, Lne/f;->c:I

    sub-int/2addr p1, p2

    if-lez p1, :cond_0

    const/high16 p2, -0x3b060000    # -2000.0f

    goto :goto_0

    :cond_0
    const/high16 p2, 0x44fa0000    # 2000.0f

    :goto_0
    iput p2, p0, Lne/f;->f:F

    neg-int p2, p1

    iput p2, p0, Lne/f;->d:I

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p2

    iput p2, p0, Lne/f;->l:I

    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    int-to-double p1, p1

    mul-double/2addr p1, v0

    iget v0, p0, Lne/f;->f:F

    float-to-double v0, v0

    div-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    const-wide v0, 0x408f400000000000L    # 1000.0

    mul-double/2addr p1, v0

    double-to-int p1, p1

    iput p1, p0, Lne/f;->h:I

    iget-boolean p2, p0, Lne/f;->w:Z

    if-eqz p2, :cond_1

    div-int/lit8 p1, p1, 0x3

    iput p1, p0, Lne/f;->h:I

    :cond_1
    return-void
.end method

.method public final h()Z
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, Lne/f;->n:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    iget-boolean v0, v0, Lne/f;->k:Z

    return v0

    :cond_0
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lne/f;->g:J

    sub-long/2addr v1, v3

    sget-boolean v3, Lne/f;->H:Z

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_5

    iget v3, v0, Lne/f;->n:I

    if-nez v3, :cond_5

    iget v3, v0, Lne/f;->p:I

    if-lez v3, :cond_1

    iget-wide v7, v0, Lne/f;->q:J

    add-long/2addr v7, v1

    const-wide/16 v1, 0x2

    div-long v1, v7, v1

    :cond_1
    const/16 v7, 0x1e

    if-le v3, v7, :cond_3

    iget-wide v7, v0, Lne/f;->q:J

    sub-long v9, v1, v7

    iget-wide v11, v0, Lne/f;->r:J

    const-wide/16 v13, 0x1

    add-long v15, v11, v13

    cmp-long v15, v9, v15

    if-lez v15, :cond_2

    add-long/2addr v7, v11

    add-long v1, v7, v13

    goto :goto_0

    :cond_2
    sub-long v15, v11, v13

    cmp-long v9, v9, v15

    if-gez v9, :cond_3

    add-long/2addr v7, v11

    sub-long v1, v7, v13

    :cond_3
    :goto_0
    cmp-long v7, v1, v4

    if-gez v7, :cond_4

    move-wide v1, v4

    :cond_4
    iget-wide v7, v0, Lne/f;->q:J

    sub-long v7, v1, v7

    iput-wide v7, v0, Lne/f;->r:J

    iput-wide v1, v0, Lne/f;->q:J

    add-int/2addr v3, v6

    iput v3, v0, Lne/f;->p:I

    :cond_5
    cmp-long v3, v1, v4

    const/4 v4, 0x0

    if-nez v3, :cond_7

    iget v0, v0, Lne/f;->h:I

    if-lez v0, :cond_6

    goto :goto_1

    :cond_6
    move v6, v4

    :goto_1
    return v6

    :cond_7
    iget v3, v0, Lne/f;->h:I

    int-to-long v7, v3

    cmp-long v5, v1, v7

    if-lez v5, :cond_8

    return v4

    :cond_8
    iget v4, v0, Lne/f;->n:I

    const/high16 v5, 0x447a0000    # 1000.0f

    if-eqz v4, :cond_b

    const/high16 v7, 0x40000000    # 2.0f

    if-eq v4, v6, :cond_a

    const/4 v3, 0x2

    if-eq v4, v3, :cond_9

    const-wide/16 v1, 0x0

    goto :goto_4

    :cond_9
    long-to-float v1, v1

    div-float/2addr v1, v5

    iget v2, v0, Lne/f;->d:I

    int-to-float v3, v2

    iget v4, v0, Lne/f;->f:F

    mul-float v5, v4, v1

    add-float/2addr v5, v3

    iput v5, v0, Lne/f;->e:F

    int-to-float v2, v2

    mul-float/2addr v2, v1

    mul-float/2addr v4, v1

    mul-float/2addr v4, v1

    div-float/2addr v4, v7

    add-float/2addr v4, v2

    float-to-double v1, v4

    goto :goto_4

    :cond_a
    long-to-float v1, v1

    int-to-float v2, v3

    div-float/2addr v1, v2

    mul-float v2, v1, v1

    iget v3, v0, Lne/f;->d:I

    int-to-float v3, v3

    invoke-static {v3}, Ljava/lang/Math;->signum(F)F

    move-result v3

    iget v4, v0, Lne/f;->l:I

    int-to-float v5, v4

    mul-float/2addr v5, v3

    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v8, v2

    mul-float/2addr v7, v1

    mul-float/2addr v7, v2

    sub-float/2addr v8, v7

    mul-float/2addr v8, v5

    float-to-double v7, v8

    int-to-float v4, v4

    mul-float/2addr v3, v4

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v3, v4

    neg-float v1, v1

    add-float/2addr v1, v2

    mul-float/2addr v1, v3

    iput v1, v0, Lne/f;->e:F

    :goto_2
    move-wide v1, v7

    goto :goto_4

    :cond_b
    long-to-float v1, v1

    iget v2, v0, Lne/f;->i:I

    int-to-float v3, v2

    div-float/2addr v1, v3

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float v4, v1, v3

    float-to-int v4, v4

    const/16 v7, 0x64

    if-ge v4, v7, :cond_c

    int-to-float v7, v4

    div-float/2addr v7, v3

    add-int/lit8 v8, v4, 0x1

    int-to-float v9, v8

    div-float/2addr v9, v3

    sget-object v3, Lne/f;->E:[F

    aget v4, v3, v4

    aget v3, v3, v8

    sub-float/2addr v3, v4

    sub-float/2addr v9, v7

    div-float/2addr v3, v9

    invoke-static {v1, v7, v3, v4}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v1

    goto :goto_3

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    :goto_3
    iget v4, v0, Lne/f;->j:I

    int-to-float v7, v4

    mul-float/2addr v1, v7

    float-to-double v7, v1

    int-to-float v1, v4

    mul-float/2addr v3, v1

    int-to-float v1, v2

    div-float/2addr v3, v1

    mul-float/2addr v3, v5

    iput v3, v0, Lne/f;->e:F

    goto :goto_2

    :goto_4
    iget v3, v0, Lne/f;->a:I

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    add-int/2addr v3, v1

    iput v3, v0, Lne/f;->b:I

    return v6
.end method
