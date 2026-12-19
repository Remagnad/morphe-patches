.class public abstract Lk4/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroid/support/v4/media/n;

.field public static final b:Landroid/support/v4/media/n;

.field public static final c:Landroid/support/v4/media/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 23

    const-string v0, "nm"

    const-string v1, "ind"

    const-string v2, "refId"

    const-string v3, "ty"

    const-string v4, "parent"

    const-string v5, "sw"

    const-string v6, "sh"

    const-string v7, "sc"

    const-string v8, "ks"

    const-string v9, "tt"

    const-string v10, "masksProperties"

    const-string v11, "shapes"

    const-string v12, "t"

    const-string v13, "ef"

    const-string v14, "sr"

    const-string v15, "st"

    const-string v16, "w"

    const-string v17, "h"

    const-string v18, "ip"

    const-string v19, "op"

    const-string v20, "tm"

    const-string v21, "cl"

    const-string v22, "hd"

    filled-new-array/range {v0 .. v22}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/media/n;->m([Ljava/lang/String;)Landroid/support/v4/media/n;

    move-result-object v0

    sput-object v0, Lk4/r;->a:Landroid/support/v4/media/n;

    const-string v0, "d"

    const-string v1, "a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/media/n;->m([Ljava/lang/String;)Landroid/support/v4/media/n;

    move-result-object v0

    sput-object v0, Lk4/r;->b:Landroid/support/v4/media/n;

    const-string v0, "ty"

    const-string v1, "nm"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/media/n;->m([Ljava/lang/String;)Landroid/support/v4/media/n;

    move-result-object v0

    sput-object v0, Lk4/r;->c:Landroid/support/v4/media/n;

    return-void
.end method

.method public static a(Ll4/c;La4/j;)Li4/f;
    .locals 48

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->U()V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "UNSET"

    const-wide/16 v5, 0x0

    const-wide/16 v13, -0x1

    move/from16 v26, v1

    move/from16 v18, v2

    move/from16 v23, v18

    move/from16 v24, v23

    move/from16 v25, v24

    move/from16 v28, v25

    move/from16 v29, v28

    move/from16 v34, v29

    move/from16 v32, v3

    move-wide/from16 v16, v5

    move/from16 v27, v11

    move/from16 v37, v27

    move-wide/from16 v19, v13

    const/4 v6, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object v13, v4

    move/from16 v14, v37

    :goto_0
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v4

    if-eqz v4, :cond_45

    sget-object v4, Lk4/r;->a:Landroid/support/v4/media/n;

    invoke-virtual {v0, v4}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v4

    const/4 v11, 0x2

    packed-switch v4, :pswitch_data_0

    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto/16 :goto_1e

    :pswitch_0
    invoke-virtual/range {p0 .. p0}, Ll4/c;->b0()Z

    move-result v34

    goto/16 :goto_21

    :pswitch_1
    invoke-virtual/range {p0 .. p0}, Ll4/c;->e0()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_21

    :pswitch_2
    invoke-static {v0, v7, v2}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v33

    goto/16 :goto_21

    :pswitch_3
    invoke-virtual/range {p0 .. p0}, Ll4/c;->c0()D

    move-result-wide v4

    double-to-float v1, v4

    move/from16 v37, v1

    goto/16 :goto_21

    :pswitch_4
    invoke-virtual/range {p0 .. p0}, Ll4/c;->c0()D

    move-result-wide v4

    double-to-float v14, v4

    goto/16 :goto_21

    :pswitch_5
    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    int-to-float v1, v1

    invoke-static {}, Lm4/g;->c()F

    move-result v4

    mul-float/2addr v4, v1

    float-to-int v1, v4

    move/from16 v29, v1

    goto/16 :goto_21

    :pswitch_6
    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    int-to-float v1, v1

    invoke-static {}, Lm4/g;->c()F

    move-result v4

    mul-float/2addr v4, v1

    float-to-int v1, v4

    move/from16 v28, v1

    goto/16 :goto_21

    :pswitch_7
    invoke-virtual/range {p0 .. p0}, Ll4/c;->c0()D

    move-result-wide v4

    double-to-float v1, v4

    move/from16 v27, v1

    goto/16 :goto_21

    :pswitch_8
    invoke-virtual/range {p0 .. p0}, Ll4/c;->c0()D

    move-result-wide v4

    double-to-float v1, v4

    move/from16 v26, v1

    goto/16 :goto_21

    :pswitch_9
    invoke-virtual/range {p0 .. p0}, Ll4/c;->N()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v39

    if-eqz v39, :cond_1f

    invoke-virtual/range {p0 .. p0}, Ll4/c;->U()V

    :goto_2
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v39

    if-eqz v39, :cond_1e

    sget-object v15, Lk4/r;->c:Landroid/support/v4/media/n;

    invoke-virtual {v0, v15}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v15

    if-eqz v15, :cond_1

    if-eq v15, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto/16 :goto_b

    :cond_0
    invoke-virtual/range {p0 .. p0}, Ll4/c;->e0()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_b

    :cond_1
    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v15

    const/16 v2, 0x1d

    if-ne v15, v2, :cond_b

    sget-object v2, Lk4/d;->a:Landroid/support/v4/media/n;

    const/16 v35, 0x0

    :goto_3
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v2

    if-eqz v2, :cond_a

    sget-object v2, Lk4/d;->a:Landroid/support/v4/media/n;

    invoke-virtual {v0, v2}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_3

    :cond_2
    invoke-virtual/range {p0 .. p0}, Ll4/c;->N()V

    :cond_3
    :goto_4
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual/range {p0 .. p0}, Ll4/c;->U()V

    const/4 v2, 0x0

    :cond_4
    const/4 v15, 0x0

    :goto_5
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v39

    if-eqz v39, :cond_8

    sget-object v5, Lk4/d;->b:Landroid/support/v4/media/n;

    invoke-virtual {v0, v5}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v5

    if-eqz v5, :cond_7

    if-eq v5, v3, :cond_5

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_5

    :cond_5
    if-eqz v15, :cond_6

    new-instance v2, Lj4/c;

    invoke-static {v0, v7, v3}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v5

    const/16 v1, 0x18

    invoke-direct {v2, v1, v5}, Lj4/c;-><init>(ILjava/lang/Object;)V

    goto :goto_5

    :cond_6
    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_5

    :cond_7
    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    if-nez v1, :cond_4

    move v15, v3

    goto :goto_5

    :cond_8
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Z()V

    if-eqz v2, :cond_3

    move-object/from16 v35, v2

    goto :goto_4

    :cond_9
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Y()V

    goto :goto_3

    :cond_a
    const/4 v2, 0x0

    goto/16 :goto_2

    :cond_b
    const/16 v1, 0x19

    if-ne v15, v1, :cond_1d

    new-instance v1, Lk4/h;

    invoke-direct {v1}, Lk4/h;-><init>()V

    :goto_6
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v2

    if-eqz v2, :cond_1b

    sget-object v2, Lk4/h;->f:Landroid/support/v4/media/n;

    invoke-virtual {v0, v2}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v2

    if-eqz v2, :cond_c

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_6

    :cond_c
    invoke-virtual/range {p0 .. p0}, Ll4/c;->N()V

    :goto_7
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-virtual/range {p0 .. p0}, Ll4/c;->U()V

    const-string v2, ""

    :goto_8
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v5

    if-eqz v5, :cond_19

    sget-object v5, Lk4/h;->g:Landroid/support/v4/media/n;

    invoke-virtual {v0, v5}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v5

    if-eqz v5, :cond_18

    if-eq v5, v3, :cond_d

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_8

    :cond_d
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto :goto_9

    :sswitch_0
    const-string v5, "Softness"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    goto :goto_9

    :cond_e
    const/4 v5, 0x4

    goto :goto_a

    :sswitch_1
    const-string v5, "Shadow Color"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    goto :goto_9

    :cond_f
    const/4 v5, 0x3

    goto :goto_a

    :sswitch_2
    const-string v5, "Direction"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10

    goto :goto_9

    :cond_10
    move v5, v11

    goto :goto_a

    :sswitch_3
    const-string v5, "Opacity"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    goto :goto_9

    :cond_11
    move v5, v3

    goto :goto_a

    :sswitch_4
    const-string v5, "Distance"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    goto :goto_9

    :cond_12
    const/4 v5, 0x0

    goto :goto_a

    :goto_9
    const/4 v5, -0x1

    :goto_a
    if-eqz v5, :cond_17

    if-eq v5, v3, :cond_16

    if-eq v5, v11, :cond_15

    const/4 v15, 0x3

    if-eq v5, v15, :cond_14

    const/4 v15, 0x4

    if-eq v5, v15, :cond_13

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_8

    :cond_13
    invoke-static {v0, v7, v3}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v5

    iput-object v5, v1, Lk4/h;->e:Lg4/b;

    goto :goto_8

    :cond_14
    invoke-static/range {p0 .. p1}, Lk9/a;->g0(Ll4/c;La4/j;)Lg4/a;

    move-result-object v5

    iput-object v5, v1, Lk4/h;->a:Lg4/a;

    goto :goto_8

    :cond_15
    const/4 v5, 0x0

    invoke-static {v0, v7, v5}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v15

    iput-object v15, v1, Lk4/h;->c:Lg4/b;

    goto :goto_8

    :cond_16
    const/4 v5, 0x0

    invoke-static {v0, v7, v5}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v15

    iput-object v15, v1, Lk4/h;->b:Lg4/b;

    goto/16 :goto_8

    :cond_17
    invoke-static {v0, v7, v3}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v5

    iput-object v5, v1, Lk4/h;->d:Lg4/b;

    goto/16 :goto_8

    :cond_18
    invoke-virtual/range {p0 .. p0}, Ll4/c;->e0()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_8

    :cond_19
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Z()V

    goto/16 :goto_7

    :cond_1a
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Y()V

    goto/16 :goto_6

    :cond_1b
    iget-object v2, v1, Lk4/h;->a:Lg4/a;

    if-eqz v2, :cond_1c

    iget-object v5, v1, Lk4/h;->b:Lg4/b;

    if-eqz v5, :cond_1c

    iget-object v15, v1, Lk4/h;->c:Lg4/b;

    if-eqz v15, :cond_1c

    iget-object v11, v1, Lk4/h;->d:Lg4/b;

    if-eqz v11, :cond_1c

    iget-object v1, v1, Lk4/h;->e:Lg4/b;

    if-eqz v1, :cond_1c

    new-instance v36, Lw8/h;

    const/16 v46, 0x2

    const/16 v47, 0x0

    move-object/from16 v40, v36

    move-object/from16 v41, v2

    move-object/from16 v42, v5

    move-object/from16 v43, v15

    move-object/from16 v44, v11

    move-object/from16 v45, v1

    invoke-direct/range {v40 .. v47}, Lw8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    goto :goto_b

    :cond_1c
    const/16 v36, 0x0

    :cond_1d
    :goto_b
    const/4 v2, 0x0

    const/4 v11, 0x2

    goto/16 :goto_2

    :cond_1e
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Z()V

    const/4 v2, 0x0

    const/4 v11, 0x2

    goto/16 :goto_1

    :cond_1f
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Y()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lottie doesn\'t support layer effects. If you are using them for  fills, strokes, trim paths etc. then try adding them directly as contents  in your shape. Found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, La4/j;->a(Ljava/lang/String;)V

    const/high16 v1, 0x3f800000    # 1.0f

    goto/16 :goto_11

    :pswitch_a
    invoke-virtual/range {p0 .. p0}, Ll4/c;->U()V

    :goto_c
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v1

    if-eqz v1, :cond_2c

    sget-object v1, Lk4/r;->b:Landroid/support/v4/media/n;

    invoke-virtual {v0, v1}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v1

    if-eqz v1, :cond_2b

    if-eq v1, v3, :cond_20

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_c

    :cond_20
    invoke-virtual/range {p0 .. p0}, Ll4/c;->N()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v1

    if-eqz v1, :cond_29

    sget-object v1, Lk4/b;->a:Landroid/support/v4/media/n;

    invoke-virtual/range {p0 .. p0}, Ll4/c;->U()V

    const/4 v1, 0x0

    :goto_d
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v2

    if-eqz v2, :cond_27

    sget-object v2, Lk4/b;->a:Landroid/support/v4/media/n;

    invoke-virtual {v0, v2}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v2

    if-eqz v2, :cond_21

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_d

    :cond_21
    invoke-virtual/range {p0 .. p0}, Ll4/c;->U()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_e
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v11

    if-eqz v11, :cond_26

    sget-object v11, Lk4/b;->b:Landroid/support/v4/media/n;

    invoke-virtual {v0, v11}, Ll4/c;->h0(Landroid/support/v4/media/n;)I

    move-result v11

    if-eqz v11, :cond_25

    if-eq v11, v3, :cond_24

    const/4 v15, 0x2

    if-eq v11, v15, :cond_23

    const/4 v15, 0x3

    if-eq v11, v15, :cond_22

    invoke-virtual/range {p0 .. p0}, Ll4/c;->i0()V

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_e

    :cond_22
    invoke-static {v0, v7, v3}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v5

    goto :goto_e

    :cond_23
    invoke-static {v0, v7, v3}, Lk9/a;->h0(Ll4/b;La4/j;Z)Lg4/b;

    move-result-object v4

    goto :goto_e

    :cond_24
    invoke-static/range {p0 .. p1}, Lk9/a;->g0(Ll4/c;La4/j;)Lg4/a;

    move-result-object v2

    goto :goto_e

    :cond_25
    invoke-static/range {p0 .. p1}, Lk9/a;->g0(Ll4/c;La4/j;)Lg4/a;

    move-result-object v1

    goto :goto_e

    :cond_26
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Z()V

    new-instance v11, Lw8/h0;

    invoke-direct {v11, v1, v2, v4, v5}, Lw8/h0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v1, v11

    goto :goto_d

    :cond_27
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Z()V

    if-nez v1, :cond_28

    new-instance v1, Lw8/h0;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2, v2}, Lw8/h0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_f

    :cond_28
    const/4 v2, 0x0

    :goto_f
    move-object/from16 v31, v1

    goto :goto_10

    :cond_29
    const/4 v2, 0x0

    :goto_10
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    goto :goto_10

    :cond_2a
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Y()V

    goto/16 :goto_c

    :cond_2b
    const/4 v2, 0x0

    new-instance v1, Lg4/a;

    sget-object v4, Lk4/g;->e:Lk4/g;

    const/4 v5, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v0, v7, v11, v4, v5}, Lk4/q;->a(Ll4/b;La4/j;FLk4/h0;Z)Ljava/util/ArrayList;

    move-result-object v4

    const/4 v5, 0x6

    invoke-direct {v1, v4, v5}, Lg4/a;-><init>(Ljava/util/List;I)V

    move-object/from16 v30, v1

    goto/16 :goto_c

    :cond_2c
    const/4 v2, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual/range {p0 .. p0}, Ll4/c;->Z()V

    move v1, v11

    :goto_11
    const/4 v2, 0x0

    goto/16 :goto_22

    :pswitch_b
    const/4 v2, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual/range {p0 .. p0}, Ll4/c;->N()V

    :cond_2d
    :goto_12
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-static/range {p0 .. p1}, Lk4/f;->a(Ll4/c;La4/j;)Lh4/b;

    move-result-object v1

    if-eqz v1, :cond_2d

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_2e
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Y()V

    move v2, v3

    const/4 v11, 0x0

    goto/16 :goto_1e

    :pswitch_c
    const/4 v2, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual/range {p0 .. p0}, Ll4/c;->N()V

    :goto_13
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-virtual/range {p0 .. p0}, Ll4/c;->U()V

    move-object v1, v2

    move-object v4, v1

    const/4 v5, 0x0

    const/4 v15, 0x0

    :goto_14
    invoke-virtual/range {p0 .. p0}, Ll4/c;->a0()Z

    move-result v39

    if-eqz v39, :cond_3f

    invoke-virtual/range {p0 .. p0}, Ll4/c;->p0()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v39

    sparse-switch v39, :sswitch_data_1

    :goto_15
    const/4 v11, -0x1

    goto :goto_16

    :sswitch_5
    const-string v11, "mode"

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2f

    goto :goto_15

    :cond_2f
    const/4 v11, 0x3

    goto :goto_16

    :sswitch_6
    const-string v11, "inv"

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_30

    goto :goto_15

    :cond_30
    const/4 v11, 0x2

    goto :goto_16

    :sswitch_7
    const-string v11, "pt"

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_31

    goto :goto_15

    :cond_31
    move v11, v3

    goto :goto_16

    :sswitch_8
    const-string v11, "o"

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_32

    goto :goto_15

    :cond_32
    const/4 v11, 0x0

    :goto_16
    packed-switch v11, :pswitch_data_1

    invoke-virtual/range {p0 .. p0}, Ll4/c;->j0()V

    const/4 v2, 0x0

    goto/16 :goto_1b

    :pswitch_d
    invoke-virtual/range {p0 .. p0}, Ll4/c;->e0()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v15

    const/16 v3, 0x61

    if-eq v15, v3, :cond_39

    const/16 v3, 0x69

    if-eq v15, v3, :cond_37

    const/16 v3, 0x6e

    if-eq v15, v3, :cond_35

    const/16 v3, 0x73

    if-eq v15, v3, :cond_33

    goto :goto_17

    :cond_33
    const-string v3, "s"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    goto :goto_17

    :cond_34
    const/4 v3, 0x3

    goto :goto_18

    :cond_35
    const-string v3, "n"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_36

    goto :goto_17

    :cond_36
    const/4 v3, 0x2

    goto :goto_18

    :cond_37
    const-string v3, "i"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_38

    goto :goto_17

    :cond_38
    const/4 v3, 0x1

    goto :goto_18

    :cond_39
    const-string v3, "a"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a

    :goto_17
    const/4 v3, -0x1

    goto :goto_18

    :cond_3a
    const/4 v3, 0x0

    :goto_18
    if-eqz v3, :cond_3e

    const/4 v11, 0x1

    if-eq v3, v11, :cond_3d

    const/4 v11, 0x2

    if-eq v3, v11, :cond_3c

    const/4 v15, 0x3

    if-eq v3, v15, :cond_3b

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v15, "Unknown mask mode "

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". Defaulting to Add."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lm4/b;->b(Ljava/lang/String;)V

    goto :goto_19

    :cond_3b
    move v15, v11

    goto :goto_1a

    :cond_3c
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v15, 0x4

    goto/16 :goto_14

    :cond_3d
    const/4 v11, 0x2

    const-string v2, "Animation contains intersect masks. They are not supported but will be treated like add masks."

    invoke-virtual {v7, v2}, La4/j;->a(Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v15, 0x3

    goto/16 :goto_14

    :cond_3e
    const/4 v11, 0x2

    :goto_19
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v15, 0x1

    goto/16 :goto_14

    :pswitch_e
    const/4 v11, 0x2

    invoke-virtual/range {p0 .. p0}, Ll4/c;->b0()Z

    move-result v5

    goto :goto_1a

    :pswitch_f
    const/4 v11, 0x2

    new-instance v1, Lg4/a;

    invoke-static {}, Lm4/g;->c()F

    move-result v2

    sget-object v3, Lk4/b0;->e:Lk4/b0;

    const/4 v11, 0x0

    invoke-static {v0, v7, v2, v3, v11}, Lk4/q;->a(Ll4/b;La4/j;FLk4/h0;Z)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v3, 0x5

    invoke-direct {v1, v2, v3}, Lg4/a;-><init>(Ljava/util/List;I)V

    goto :goto_1a

    :pswitch_10
    const/4 v11, 0x0

    invoke-static/range {p0 .. p1}, Lk9/a;->i0(Ll4/c;La4/j;)Lg4/a;

    move-result-object v4

    :goto_1a
    const/4 v2, 0x0

    const/4 v3, 0x1

    :goto_1b
    const/high16 v11, 0x3f800000    # 1.0f

    goto/16 :goto_14

    :cond_3f
    const/4 v11, 0x0

    invoke-virtual/range {p0 .. p0}, Ll4/c;->Z()V

    new-instance v2, Lh4/f;

    invoke-direct {v2, v15, v1, v4, v5}, Lh4/f;-><init>(ILg4/a;Lg4/a;Z)V

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v11, 0x3f800000    # 1.0f

    goto/16 :goto_13

    :cond_40
    const/4 v11, 0x0

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v2, v7, La4/j;->o:I

    add-int/2addr v2, v1

    iput v2, v7, La4/j;->o:I

    invoke-virtual/range {p0 .. p0}, Ll4/c;->Y()V

    goto :goto_1c

    :pswitch_11
    move v11, v2

    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    const/4 v2, 0x6

    invoke-static {v2}, Landroidx/appcompat/widget/b3;->i(I)[I

    move-result-object v3

    array-length v2, v3

    if-lt v1, v2, :cond_41

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported matte type: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, La4/j;->a(Ljava/lang/String;)V

    :goto_1c
    const/4 v2, 0x1

    goto :goto_1e

    :cond_41
    const/4 v2, 0x6

    invoke-static {v2}, Landroidx/appcompat/widget/b3;->i(I)[I

    move-result-object v2

    aget v32, v2, v1

    invoke-static/range {v32 .. v32}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_43

    const/4 v2, 0x4

    if-eq v1, v2, :cond_42

    goto :goto_1d

    :cond_42
    const-string v1, "Unsupported matte type: Luma Inverted"

    invoke-virtual {v7, v1}, La4/j;->a(Ljava/lang/String;)V

    goto :goto_1d

    :cond_43
    const-string v1, "Unsupported matte type: Luma"

    invoke-virtual {v7, v1}, La4/j;->a(Ljava/lang/String;)V

    :goto_1d
    iget v1, v7, La4/j;->o:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v7, La4/j;->o:I

    goto :goto_1e

    :pswitch_12
    move v11, v2

    move v2, v3

    invoke-static/range {p0 .. p1}, Lk4/c;->a(Ll4/c;La4/j;)Lg4/d;

    move-result-object v22

    goto/16 :goto_20

    :pswitch_13
    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->e0()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v25

    goto/16 :goto_20

    :pswitch_14
    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    int-to-float v1, v1

    invoke-static {}, Lm4/g;->c()F

    move-result v3

    mul-float/2addr v3, v1

    float-to-int v1, v3

    move/from16 v24, v1

    goto :goto_1e

    :pswitch_15
    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    int-to-float v1, v1

    invoke-static {}, Lm4/g;->c()F

    move-result v3

    mul-float/2addr v3, v1

    float-to-int v1, v3

    move/from16 v23, v1

    :cond_44
    :goto_1e
    move v3, v2

    goto :goto_20

    :pswitch_16
    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    int-to-long v3, v1

    move-wide/from16 v19, v3

    goto :goto_1f

    :pswitch_17
    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    const/16 v18, 0x7

    const/4 v3, 0x6

    if-ge v1, v3, :cond_44

    invoke-static/range {v18 .. v18}, Landroidx/appcompat/widget/b3;->i(I)[I

    move-result-object v3

    aget v18, v3, v1

    goto :goto_1e

    :pswitch_18
    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->e0()Ljava/lang/String;

    move-result-object v21

    goto :goto_20

    :pswitch_19
    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->d0()I

    move-result v1

    int-to-long v3, v1

    move-wide/from16 v16, v3

    :goto_1f
    const/high16 v1, 0x3f800000    # 1.0f

    move v3, v2

    move v2, v11

    goto :goto_22

    :pswitch_1a
    move v11, v2

    move v2, v3

    invoke-virtual/range {p0 .. p0}, Ll4/c;->e0()Ljava/lang/String;

    move-result-object v13

    :goto_20
    move v2, v11

    :goto_21
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_22
    const/4 v11, 0x0

    goto/16 :goto_0

    :cond_45
    invoke-virtual/range {p0 .. p0}, Ll4/c;->Z()V

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    cmpl-float v1, v14, v0

    if-lez v1, :cond_46

    new-instance v11, Ln4/a;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v38

    move-object v0, v11

    move-object/from16 v1, p1

    move-object v2, v12

    move-object v3, v12

    move-object/from16 v39, v10

    move-object v10, v6

    move-object/from16 v6, v38

    invoke-direct/range {v0 .. v6}, Ln4/a;-><init>(La4/j;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;FLjava/lang/Float;)V

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_46
    move-object/from16 v39, v10

    move-object v10, v6

    :goto_23
    const/4 v0, 0x0

    cmpl-float v0, v37, v0

    if-lez v0, :cond_47

    goto :goto_24

    :cond_47
    iget v0, v7, La4/j;->l:F

    move/from16 v37, v0

    :goto_24
    new-instance v11, Ln4/a;

    const/4 v4, 0x0

    invoke-static/range {v37 .. v37}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    move-object v0, v11

    move-object/from16 v1, p1

    move-object v2, v9

    move-object v3, v9

    move v5, v14

    invoke-direct/range {v0 .. v6}, Ln4/a;-><init>(La4/j;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;FLjava/lang/Float;)V

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v9, Ln4/a;

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    move-object v0, v9

    move-object v2, v12

    move-object v3, v12

    move/from16 v5, v37

    invoke-direct/range {v0 .. v6}, Ln4/a;-><init>(La4/j;Ljava/lang/Object;Ljava/lang/Object;Landroid/view/animation/Interpolator;FLjava/lang/Float;)V

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, ".ai"

    invoke-virtual {v13, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "ai"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    :cond_48
    const-string v0, "Convert your Illustrator layers to shape layers."

    invoke-virtual {v7, v0}, La4/j;->a(Ljava/lang/String;)V

    :cond_49
    new-instance v37, Li4/f;

    move-object/from16 v0, v37

    move-object v1, v8

    move-object/from16 v2, p1

    move-object v3, v13

    move-wide/from16 v4, v16

    move/from16 v6, v18

    move-wide/from16 v7, v19

    move-object/from16 v9, v21

    move-object/from16 v10, v39

    move-object/from16 v11, v22

    move/from16 v12, v23

    move/from16 v13, v24

    move/from16 v14, v25

    move-object/from16 v21, v15

    move/from16 v15, v26

    move/from16 v16, v27

    move/from16 v17, v28

    move/from16 v18, v29

    move-object/from16 v19, v30

    move-object/from16 v20, v31

    move/from16 v22, v32

    move-object/from16 v23, v33

    move/from16 v24, v34

    move-object/from16 v25, v35

    move-object/from16 v26, v36

    invoke-direct/range {v0 .. v26}, Li4/f;-><init>(Ljava/util/List;La4/j;Ljava/lang/String;JIJLjava/lang/String;Ljava/util/List;Lg4/d;IIIFFIILg4/a;Lw8/h0;Ljava/util/List;ILg4/b;ZLj4/c;Lw8/h;)V

    return-object v37

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x150bf015 -> :sswitch_4
        0x17b08feb -> :sswitch_3
        0x3e12275f -> :sswitch_2
        0x5237c863 -> :sswitch_1
        0x5279bda1 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x6f -> :sswitch_8
        0xe04 -> :sswitch_7
        0x197f1 -> :sswitch_6
        0x3339a3 -> :sswitch_5
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
    .end packed-switch
.end method
