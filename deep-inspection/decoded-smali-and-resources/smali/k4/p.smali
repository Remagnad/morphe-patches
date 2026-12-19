.class public abstract Lk4/p;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroid/view/animation/LinearInterpolator;

.field public static b:Landroidx/collection/l;

.field public static final c:Landroid/support/v4/media/n;

.field public static final d:Landroid/support/v4/media/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Lk4/p;->a:Landroid/view/animation/LinearInterpolator;

    const-string v1, "t"

    const-string v2, "s"

    const-string v3, "e"

    const-string v4, "o"

    const-string v5, "i"

    const-string v6, "h"

    const-string v7, "to"

    const-string v8, "ti"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/media/n;->m([Ljava/lang/String;)Landroid/support/v4/media/n;

    move-result-object v0

    sput-object v0, Lk4/p;->c:Landroid/support/v4/media/n;

    const-string v0, "x"

    const-string v1, "y"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/media/n;->m([Ljava/lang/String;)Landroid/support/v4/media/n;

    move-result-object v0

    sput-object v0, Lk4/p;->d:Landroid/support/v4/media/n;

    return-void
.end method

.method public static a(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/view/animation/Interpolator;
    .locals 7

    iget v0, p0, Landroid/graphics/PointF;->x:F

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Lm4/e;->b(FFF)F

    move-result v0

    iput v0, p0, Landroid/graphics/PointF;->x:F

    iget v0, p0, Landroid/graphics/PointF;->y:F

    const/high16 v3, -0x3d380000    # -100.0f

    const/high16 v4, 0x42c80000    # 100.0f

    invoke-static {v0, v3, v4}, Lm4/e;->b(FFF)F

    move-result v0

    iput v0, p0, Landroid/graphics/PointF;->y:F

    iget v0, p1, Landroid/graphics/PointF;->x:F

    invoke-static {v0, v1, v2}, Lm4/e;->b(FFF)F

    move-result v0

    iput v0, p1, Landroid/graphics/PointF;->x:F

    iget v0, p1, Landroid/graphics/PointF;->y:F

    invoke-static {v0, v3, v4}, Lm4/e;->b(FFF)F

    move-result v0

    iput v0, p1, Landroid/graphics/PointF;->y:F

    iget v1, p0, Landroid/graphics/PointF;->x:F

    iget v3, p0, Landroid/graphics/PointF;->y:F

    iget v4, p1, Landroid/graphics/PointF;->x:F

    sget-object v5, Lm4/g;->a:Lm4/f;

    const/4 v5, 0x0

    cmpl-float v6, v1, v5

    if-eqz v6, :cond_0

    const/16 v6, 0x20f

    int-to-float v6, v6

    mul-float/2addr v6, v1

    float-to-int v1, v6

    goto :goto_0

    :cond_0
    const/16 v1, 0x11

    :goto_0
    cmpl-float v6, v3, v5

    if-eqz v6, :cond_1

    mul-int/lit8 v1, v1, 0x1f

    int-to-float v1, v1

    mul-float/2addr v1, v3

    float-to-int v1, v1

    :cond_1
    cmpl-float v3, v4, v5

    if-eqz v3, :cond_2

    mul-int/lit8 v1, v1, 0x1f

    int-to-float v1, v1

    mul-float/2addr v1, v4

    float-to-int v1, v1

    :cond_2
    cmpl-float v3, v0, v5

    if-eqz v3, :cond_3

    mul-int/lit8 v1, v1, 0x1f

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v1, v1

    :cond_3
    const-class v0, Lk4/p;

    monitor-enter v0

    :try_start_0
    sget-object v3, Lk4/p;->b:Landroidx/collection/l;

    if-nez v3, :cond_4

    new-instance v3, Landroidx/collection/l;

    invoke-direct {v3}, Landroidx/collection/l;-><init>()V

    sput-object v3, Lk4/p;->b:Landroidx/collection/l;

    :cond_4
    sget-object v3, Lk4/p;->b:Landroidx/collection/l;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Landroidx/collection/l;->b(ILjava/lang/Integer;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/view/animation/Interpolator;

    :cond_5
    if-eqz v3, :cond_6

    if-nez v4, :cond_8

    :cond_6
    :try_start_1
    iget v0, p0, Landroid/graphics/PointF;->x:F

    iget v3, p0, Landroid/graphics/PointF;->y:F

    iget v4, p1, Landroid/graphics/PointF;->x:F

    iget v6, p1, Landroid/graphics/PointF;->y:F

    invoke-static {v0, v3, v4, v6}, La1/a;->b(FFFF)Landroid/view/animation/PathInterpolator;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v3, "The Path cannot loop back on itself."

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, p0, Landroid/graphics/PointF;->x:F

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget p0, p0, Landroid/graphics/PointF;->y:F

    iget v2, p1, Landroid/graphics/PointF;->x:F

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-static {v0, p0, v2, p1}, La1/a;->b(FFFF)Landroid/view/animation/PathInterpolator;

    move-result-object p0

    goto :goto_1

    :cond_7
    new-instance p0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    :goto_1
    move-object v4, p0

    :try_start_2
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const-class p1, Lk4/p;

    monitor-enter p1
    :try_end_2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1

    :try_start_3
    sget-object v0, Lk4/p;->b:Landroidx/collection/l;

    invoke-virtual {v0, v1, p0}, Landroidx/collection/l;->c(ILjava/lang/Object;)V

    monitor-exit p1

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    :cond_8
    :goto_2
    return-object v4

    :catchall_1
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p0
.end method

.method public static b(Ll4/b;La4/j;FLk4/h0;ZZ)Ln4/a;
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    sget-object v3, Lk4/p;->a:Landroid/view/animation/LinearInterpolator;

    sget-object v8, Lk4/p;->c:Landroid/support/v4/media/n;

    if-eqz p4, :cond_16

    if-eqz p5, :cond_16

    invoke-virtual/range {p0 .. p0}, Ll4/b;->U()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_0
    invoke-virtual/range {p0 .. p0}, Ll4/b;->a0()Z

    move-result v19

    if-eqz v19, :cond_11

    invoke-virtual {v0, v8}, Ll4/b;->h0(Landroid/support/v4/media/n;)I

    move-result v19

    sget-object v4, Lk4/p;->d:Landroid/support/v4/media/n;

    packed-switch v19, :pswitch_data_0

    move-object/from16 v19, v3

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object v8, v10

    move-object/from16 v20, v15

    invoke-virtual/range {p0 .. p0}, Ll4/b;->j0()V

    goto/16 :goto_a

    :pswitch_0
    invoke-static {v0, v1}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object v4

    move-object/from16 v19, v3

    move-object v9, v4

    move-object/from16 v21, v8

    goto/16 :goto_c

    :pswitch_1
    invoke-static {v0, v1}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object v4

    move-object/from16 v19, v3

    move-object v15, v4

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    goto/16 :goto_b

    :pswitch_2
    invoke-virtual/range {p0 .. p0}, Ll4/b;->d0()I

    move-result v4

    const/4 v11, 0x1

    move-object/from16 v19, v3

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v20, v15

    if-ne v4, v11, :cond_0

    goto/16 :goto_a

    :cond_0
    const/4 v11, 0x0

    goto/16 :goto_a

    :pswitch_3
    move-object/from16 v19, v3

    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v3

    move-object/from16 v20, v15

    const/4 v15, 0x3

    if-ne v3, v15, :cond_8

    invoke-virtual/range {p0 .. p0}, Ll4/b;->U()V

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v15, 0x0

    :goto_1
    invoke-virtual/range {p0 .. p0}, Ll4/b;->a0()Z

    move-result v21

    if-eqz v21, :cond_7

    move-object/from16 v21, v8

    invoke-virtual {v0, v4}, Ll4/b;->h0(Landroid/support/v4/media/n;)I

    move-result v8

    if-eqz v8, :cond_4

    move-object/from16 v22, v9

    const/4 v9, 0x1

    if-eq v8, v9, :cond_1

    invoke-virtual/range {p0 .. p0}, Ll4/b;->j0()V

    :goto_2
    move-object v8, v10

    goto :goto_5

    :cond_1
    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v6

    const/4 v8, 0x7

    if-ne v6, v8, :cond_2

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v8

    double-to-float v6, v8

    move v15, v6

    goto :goto_2

    :cond_2
    invoke-virtual/range {p0 .. p0}, Ll4/b;->N()V

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v8

    double-to-float v6, v8

    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v8

    const/4 v9, 0x7

    if-ne v8, v9, :cond_3

    move-object v8, v10

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v9

    double-to-float v9, v9

    goto :goto_3

    :cond_3
    move-object v8, v10

    move v9, v6

    :goto_3
    invoke-virtual/range {p0 .. p0}, Ll4/b;->Y()V

    move v15, v9

    goto :goto_5

    :cond_4
    move-object/from16 v22, v9

    move-object v8, v10

    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v3

    const/4 v7, 0x7

    if-ne v3, v7, :cond_5

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v9

    double-to-float v3, v9

    move v7, v3

    goto :goto_5

    :cond_5
    invoke-virtual/range {p0 .. p0}, Ll4/b;->N()V

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v9

    double-to-float v3, v9

    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v9

    if-ne v9, v7, :cond_6

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v9

    double-to-float v7, v9

    goto :goto_4

    :cond_6
    move v7, v3

    :goto_4
    invoke-virtual/range {p0 .. p0}, Ll4/b;->Y()V

    :goto_5
    move-object v10, v8

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    goto :goto_1

    :cond_7
    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object v8, v10

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v3, v6}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v7, v15}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual/range {p0 .. p0}, Ll4/b;->Z()V

    move-object v7, v3

    move-object v6, v4

    goto/16 :goto_a

    :cond_8
    move-object/from16 v21, v8

    move-object/from16 v22, v9

    invoke-static {v0, v1}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object v3

    move-object v10, v3

    goto/16 :goto_a

    :pswitch_4
    move-object/from16 v19, v3

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object v8, v10

    move-object/from16 v20, v15

    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v3

    const/4 v9, 0x3

    if-ne v3, v9, :cond_10

    invoke-virtual/range {p0 .. p0}, Ll4/b;->U()V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_6
    invoke-virtual/range {p0 .. p0}, Ll4/b;->a0()Z

    move-result v14

    if-eqz v14, :cond_f

    invoke-virtual {v0, v4}, Ll4/b;->h0(Landroid/support/v4/media/n;)I

    move-result v14

    if-eqz v14, :cond_c

    const/4 v15, 0x1

    if-eq v14, v15, :cond_9

    invoke-virtual/range {p0 .. p0}, Ll4/b;->j0()V

    goto :goto_6

    :cond_9
    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v5

    const/4 v14, 0x7

    if-ne v5, v14, :cond_a

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v14

    double-to-float v10, v14

    move v5, v10

    goto :goto_6

    :cond_a
    invoke-virtual/range {p0 .. p0}, Ll4/b;->N()V

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v14

    double-to-float v5, v14

    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v10

    const/4 v14, 0x7

    if-ne v10, v14, :cond_b

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v14

    double-to-float v10, v14

    goto :goto_7

    :cond_b
    move v10, v5

    :goto_7
    invoke-virtual/range {p0 .. p0}, Ll4/b;->Y()V

    goto :goto_6

    :cond_c
    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v3

    const/4 v14, 0x7

    if-ne v3, v14, :cond_d

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v14

    double-to-float v9, v14

    move v3, v9

    goto :goto_6

    :cond_d
    invoke-virtual/range {p0 .. p0}, Ll4/b;->N()V

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v14

    double-to-float v3, v14

    invoke-virtual/range {p0 .. p0}, Ll4/b;->f0()I

    move-result v9

    const/4 v14, 0x7

    if-ne v9, v14, :cond_e

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v14

    double-to-float v9, v14

    goto :goto_8

    :cond_e
    move v9, v3

    :goto_8
    invoke-virtual/range {p0 .. p0}, Ll4/b;->Y()V

    goto :goto_6

    :cond_f
    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v3, v5}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v9, v10}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual/range {p0 .. p0}, Ll4/b;->Z()V

    move-object v14, v3

    move-object v5, v4

    goto :goto_9

    :cond_10
    invoke-static {v0, v1}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object v3

    move-object v13, v3

    goto :goto_9

    :pswitch_5
    move-object/from16 v19, v3

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object v8, v10

    move-object/from16 v20, v15

    invoke-interface {v2, v0, v1}, Lk4/h0;->c(Ll4/b;F)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    goto :goto_a

    :pswitch_6
    move-object/from16 v19, v3

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object v8, v10

    move-object/from16 v20, v15

    invoke-interface {v2, v0, v1}, Lk4/h0;->c(Ll4/b;F)Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    goto :goto_a

    :pswitch_7
    move-object/from16 v19, v3

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object v8, v10

    move-object/from16 v20, v15

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v3

    double-to-float v3, v3

    move/from16 v16, v3

    :goto_9
    move-object v10, v8

    move-object/from16 v3, v19

    move-object/from16 v15, v20

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    goto/16 :goto_0

    :goto_a
    move-object/from16 v15, v20

    :goto_b
    move-object/from16 v9, v22

    :goto_c
    move-object/from16 v3, v19

    move-object/from16 v8, v21

    goto/16 :goto_0

    :cond_11
    move-object/from16 v19, v3

    move-object/from16 v22, v9

    move-object v8, v10

    move-object/from16 v20, v15

    invoke-virtual/range {p0 .. p0}, Ll4/b;->Z()V

    if-eqz v11, :cond_12

    move-object/from16 v17, v12

    goto :goto_d

    :cond_12
    if-eqz v13, :cond_13

    if-eqz v8, :cond_13

    invoke-static {v13, v8}, Lk4/p;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/view/animation/Interpolator;

    move-result-object v3

    goto :goto_e

    :cond_13
    if-eqz v5, :cond_14

    if-eqz v14, :cond_14

    if-eqz v6, :cond_14

    if-eqz v7, :cond_14

    invoke-static {v5, v6}, Lk4/p;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/view/animation/Interpolator;

    move-result-object v0

    invoke-static {v14, v7}, Lk4/p;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/view/animation/Interpolator;

    move-result-object v1

    move-object v14, v0

    move-object v15, v1

    move-object/from16 v13, v17

    const/4 v3, 0x0

    goto :goto_f

    :cond_14
    :goto_d
    move-object/from16 v3, v19

    :goto_e
    move-object/from16 v13, v17

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_f
    if-eqz v14, :cond_15

    if-eqz v15, :cond_15

    new-instance v0, Ln4/a;

    move-object v10, v0

    move-object/from16 v11, p1

    move-object/from16 v7, v20

    invoke-direct/range {v10 .. v16}, Ln4/a;-><init>(La4/j;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;Landroid/view/animation/Interpolator;F)V

    goto :goto_10

    :cond_15
    move-object/from16 v7, v20

    new-instance v0, Ln4/a;

    const/4 v1, 0x0

    move-object v10, v0

    move-object/from16 v11, p1

    move-object v14, v3

    move/from16 v15, v16

    move-object/from16 v16, v1

    invoke-direct/range {v10 .. v16}, Ln4/a;-><init>(La4/j;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;FLjava/lang/Float;)V

    :goto_10
    iput-object v7, v0, Ln4/a;->o:Landroid/graphics/PointF;

    move-object/from16 v7, v22

    iput-object v7, v0, Ln4/a;->p:Landroid/graphics/PointF;

    return-object v0

    :cond_16
    move-object/from16 v19, v3

    move-object/from16 v21, v8

    if-eqz p4, :cond_1b

    invoke-virtual/range {p0 .. p0}, Ll4/b;->U()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    :goto_11
    invoke-virtual/range {p0 .. p0}, Ll4/b;->a0()Z

    move-result v6

    if-eqz v6, :cond_18

    move-object/from16 v6, v21

    invoke-virtual {v0, v6}, Ll4/b;->h0(Landroid/support/v4/media/n;)I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    packed-switch v8, :pswitch_data_1

    const/4 v12, 0x1

    invoke-virtual/range {p0 .. p0}, Ll4/b;->j0()V

    goto :goto_13

    :pswitch_8
    invoke-static {v0, v1}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object v5

    goto :goto_12

    :pswitch_9
    invoke-static {v0, v1}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object v4

    :goto_12
    const/4 v12, 0x1

    goto :goto_13

    :pswitch_a
    invoke-virtual/range {p0 .. p0}, Ll4/b;->d0()I

    move-result v8

    const/4 v12, 0x1

    move-object/from16 v21, v6

    if-ne v8, v12, :cond_17

    move v11, v12

    goto :goto_11

    :cond_17
    const/4 v11, 0x0

    goto :goto_11

    :pswitch_b
    const/4 v12, 0x1

    invoke-static {v0, v9}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object v3

    goto :goto_13

    :pswitch_c
    const/4 v12, 0x1

    invoke-static {v0, v9}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object v7

    goto :goto_13

    :pswitch_d
    const/4 v12, 0x1

    invoke-interface {v2, v0, v1}, Lk4/h0;->c(Ll4/b;F)Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v18, v8

    goto :goto_13

    :pswitch_e
    const/4 v12, 0x1

    invoke-interface {v2, v0, v1}, Lk4/h0;->c(Ll4/b;F)Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    goto :goto_13

    :pswitch_f
    const/4 v12, 0x1

    invoke-virtual/range {p0 .. p0}, Ll4/b;->c0()D

    move-result-wide v8

    double-to-float v8, v8

    move v13, v8

    :goto_13
    move-object/from16 v21, v6

    goto :goto_11

    :cond_18
    invoke-virtual/range {p0 .. p0}, Ll4/b;->Z()V

    if-eqz v11, :cond_19

    move-object v11, v10

    move-object/from16 v12, v19

    goto :goto_15

    :cond_19
    if-eqz v7, :cond_1a

    if-eqz v3, :cond_1a

    invoke-static {v7, v3}, Lk4/p;->a(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/view/animation/Interpolator;

    move-result-object v0

    move-object v3, v0

    goto :goto_14

    :cond_1a
    move-object/from16 v3, v19

    :goto_14
    move-object v12, v3

    move-object/from16 v11, v18

    :goto_15
    new-instance v0, Ln4/a;

    const/4 v14, 0x0

    move-object v8, v0

    move-object/from16 v9, p1

    invoke-direct/range {v8 .. v14}, Ln4/a;-><init>(La4/j;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;FLjava/lang/Float;)V

    iput-object v4, v0, Ln4/a;->o:Landroid/graphics/PointF;

    iput-object v5, v0, Ln4/a;->p:Landroid/graphics/PointF;

    return-object v0

    :cond_1b
    invoke-interface {v2, v0, v1}, Lk4/h0;->c(Ll4/b;F)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ln4/a;

    invoke-direct {v1, v0}, Ln4/a;-><init>(Ljava/lang/Object;)V

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method
