.class public final Lc6/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public final b:Z

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public final e:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "com.google.android.googlequicksearchbox"

    iput-object v0, p0, Lc6/a;->c:Ljava/lang/Object;

    const/4 v0, 0x6

    iput v0, p0, Lc6/a;->a:I

    const/4 v0, 0x0

    iput-object v0, p0, Lc6/a;->e:Ljava/lang/Object;

    const-string v0, ""

    iput-object v0, p0, Lc6/a;->d:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc6/a;->b:Z

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "com.google.android.googlequicksearchbox"

    iput-object p1, p0, Lc6/a;->c:Ljava/lang/Object;

    const/4 p1, 0x7

    iput p1, p0, Lc6/a;->a:I

    const/4 p1, 0x0

    iput-object p1, p0, Lc6/a;->e:Ljava/lang/Object;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lc6/a;->b:Z

    const-string p1, ""

    iput-object p1, p0, Lc6/a;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    sget-object v0, Lje/b;->h:Lr8/a;

    .line 5
    iput-object v0, p0, Lc6/a;->e:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Lc6/a;->b:Z

    .line 7
    new-instance v0, Lne/f;

    invoke-direct {v0, p1}, Lne/f;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lc6/a;->c:Ljava/lang/Object;

    .line 8
    new-instance v0, Lne/f;

    invoke-direct {v0, p1}, Lne/f;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lc6/a;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 9

    invoke-virtual {p0}, Lc6/a;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lc6/a;->a:I

    const/4 v2, 0x1

    iget-object v3, p0, Lc6/a;->d:Ljava/lang/Object;

    iget-object v4, p0, Lc6/a;->c:Ljava/lang/Object;

    if-eqz v0, :cond_3

    if-eq v0, v2, :cond_1

    goto/16 :goto_1

    :cond_1
    check-cast v4, Lne/f;

    iget-boolean p0, v4, Lne/f;->k:Z

    if-nez p0, :cond_2

    invoke-virtual {v4}, Lne/f;->h()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {v4}, Lne/f;->b()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {v4}, Lne/f;->c()V

    :cond_2
    check-cast v3, Lne/f;

    iget-boolean p0, v3, Lne/f;->k:Z

    if-nez p0, :cond_a

    invoke-virtual {v3}, Lne/f;->h()Z

    move-result p0

    if-nez p0, :cond_a

    invoke-virtual {v3}, Lne/f;->b()Z

    move-result p0

    if-nez p0, :cond_a

    invoke-virtual {v3}, Lne/f;->c()V

    goto :goto_1

    :cond_3
    check-cast v4, Lne/f;

    iget v0, v4, Lne/f;->n:I

    const/4 v5, 0x3

    if-eq v0, v5, :cond_4

    move-object v0, v3

    check-cast v0, Lne/f;

    iget v0, v0, Lne/f;->n:I

    if-ne v0, v5, :cond_5

    :cond_4
    invoke-virtual {p0}, Lc6/a;->c()Z

    move-result v0

    if-nez v0, :cond_5

    move v1, v2

    :cond_5
    if-eqz v1, :cond_6

    return v2

    :cond_6
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iget-wide v6, v4, Lne/f;->g:J

    sub-long/2addr v0, v6

    iget v6, v4, Lne/f;->h:I

    int-to-long v7, v6

    cmp-long v7, v0, v7

    if-gez v7, :cond_9

    iget-object p0, p0, Lc6/a;->e:Ljava/lang/Object;

    check-cast p0, Landroid/view/animation/Interpolator;

    long-to-float v0, v0

    int-to-float v1, v6

    div-float/2addr v0, v1

    invoke-interface {p0, v0}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p0

    iget v0, v4, Lne/f;->n:I

    if-ne v0, v5, :cond_7

    goto :goto_0

    :cond_7
    iget v0, v4, Lne/f;->a:I

    iget v1, v4, Lne/f;->c:I

    sub-int/2addr v1, v0

    int-to-float v1, v1

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v1, v0

    iput v1, v4, Lne/f;->b:I

    :goto_0
    check-cast v3, Lne/f;

    iget v0, v3, Lne/f;->n:I

    if-ne v0, v5, :cond_8

    goto :goto_1

    :cond_8
    iget v0, v3, Lne/f;->a:I

    iget v1, v3, Lne/f;->c:I

    sub-int/2addr v1, v0

    int-to-float v1, v1

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    add-int/2addr p0, v0

    iput p0, v3, Lne/f;->b:I

    goto :goto_1

    :cond_9
    invoke-virtual {v4}, Lne/f;->c()V

    check-cast v3, Lne/f;

    invoke-virtual {v3}, Lne/f;->c()V

    :cond_a
    :goto_1
    return v2
.end method

.method public final b(IIIIIILjava/lang/Runnable;)V
    .locals 15

    move-object v0, p0

    const/4 v3, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x0

    iget-boolean v1, v0, Lc6/a;->b:Z

    iget-object v8, v0, Lc6/a;->d:Ljava/lang/Object;

    iget-object v2, v0, Lc6/a;->c:Ljava/lang/Object;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lc6/a;->c()Z

    move-result v1

    if-nez v1, :cond_0

    move-object v1, v2

    check-cast v1, Lne/f;

    iget v1, v1, Lne/f;->e:F

    move-object v4, v8

    check-cast v4, Lne/f;

    iget v4, v4, Lne/f;->e:F

    move/from16 v6, p3

    int-to-float v10, v6

    invoke-static {v10}, Ljava/lang/Math;->signum(F)F

    move-result v11

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v12

    cmpl-float v11, v11, v12

    if-nez v11, :cond_1

    move/from16 v11, p4

    int-to-float v12, v11

    invoke-static {v12}, Ljava/lang/Math;->signum(F)F

    move-result v13

    invoke-static {v4}, Ljava/lang/Math;->signum(F)F

    move-result v14

    cmpl-float v13, v13, v14

    if-nez v13, :cond_2

    add-float/2addr v10, v1

    float-to-int v1, v10

    add-float/2addr v12, v4

    float-to-int v4, v12

    move v6, v1

    move v11, v4

    goto :goto_0

    :cond_0
    move/from16 v6, p3

    :cond_1
    move/from16 v11, p4

    :cond_2
    :goto_0
    const/4 v1, 0x1

    iput v1, v0, Lc6/a;->a:I

    move-object v0, v2

    check-cast v0, Lne/f;

    move/from16 v1, p1

    move v2, v6

    move/from16 v4, p5

    move-object/from16 v6, p7

    invoke-virtual/range {v0 .. v6}, Lne/f;->d(IIIIILjava/lang/Runnable;)V

    move-object v4, v8

    check-cast v4, Lne/f;

    move/from16 v5, p2

    move v6, v11

    move/from16 v8, p6

    move-object/from16 v10, p7

    invoke-virtual/range {v4 .. v10}, Lne/f;->d(IIIIILjava/lang/Runnable;)V

    return-void
.end method

.method public final c()Z
    .locals 1

    iget-object v0, p0, Lc6/a;->c:Ljava/lang/Object;

    check-cast v0, Lne/f;

    iget-boolean v0, v0, Lne/f;->k:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc6/a;->d:Ljava/lang/Object;

    check-cast p0, Lne/f;

    iget-boolean p0, p0, Lne/f;->k:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
