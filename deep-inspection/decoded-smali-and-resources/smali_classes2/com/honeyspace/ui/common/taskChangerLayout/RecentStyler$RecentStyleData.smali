.class public final Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RecentStyleData"
.end annotation


# instance fields
.field private final bottomTaskCount:I

.field private final circularListGap:I

.field private final curveEffectScale:F

.field private final deviceRadius:F

.field private final gridExtraGap:F

.field private final iconGravity:I

.field private final iconSize:I

.field private final iconStarMargin:I

.field private final listSceneRadius:F

.field private final listSceneScale:Landroid/graphics/PointF;

.field private final listSceneSize:Landroid/graphics/RectF;

.field private final mwRadius:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field private final pageSideMargin:I

.field private final pageSpacing:I

.field private final sceneCoordinate:Landroid/graphics/RectF;

.field private final sceneFullyScale:Landroid/graphics/PointF;

.field private final sceneRadius:F

.field private final sceneScale:Landroid/graphics/PointF;

.field private final sceneStartMargin:I

.field private final sceneTopMargin:I

.field private final taskLockIconSize:I

.field private final taskViewCoordinate:Landroid/graphics/RectF;

.field private final topTaskCount:I

.field private final windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;


# direct methods
.method public constructor <init>()V
    .locals 27

    .line 1
    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const v25, 0xffffff

    const/16 v26, 0x0

    invoke-direct/range {v0 .. v26}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;FILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;F)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/ui/window/WindowBounds;",
            "III",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/RectF;",
            "I",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/PointF;",
            "FFF",
            "Lmm/f;",
            "FIIIIIII",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/RectF;",
            "F)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v6, p13

    move-object/from16 v7, p22

    move-object/from16 v8, p23

    const-string v9, "windowBounds"

    invoke-static {p1, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "sceneScale"

    invoke-static {p5, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "sceneCoordinate"

    invoke-static {v3, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "taskViewCoordinate"

    invoke-static {v4, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "sceneFullyScale"

    invoke-static {v5, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "mwRadius"

    invoke-static {v6, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "listSceneScale"

    invoke-static {v7, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "listSceneSize"

    invoke-static {v8, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    move v1, p2

    .line 4
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconSize:I

    move v1, p3

    .line 5
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconGravity:I

    move v1, p4

    .line 6
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconStarMargin:I

    .line 7
    iput-object v2, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneScale:Landroid/graphics/PointF;

    .line 8
    iput-object v3, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneCoordinate:Landroid/graphics/RectF;

    move/from16 v1, p7

    .line 9
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneTopMargin:I

    .line 10
    iput-object v4, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskViewCoordinate:Landroid/graphics/RectF;

    .line 11
    iput-object v5, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneFullyScale:Landroid/graphics/PointF;

    move/from16 v1, p10

    .line 12
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->gridExtraGap:F

    move/from16 v1, p11

    .line 13
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneRadius:F

    move/from16 v1, p12

    .line 14
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->deviceRadius:F

    .line 15
    iput-object v6, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->mwRadius:Lmm/f;

    move/from16 v1, p14

    .line 16
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->curveEffectScale:F

    move/from16 v1, p15

    .line 17
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSpacing:I

    move/from16 v1, p16

    .line 18
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSideMargin:I

    move/from16 v1, p17

    .line 19
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneStartMargin:I

    move/from16 v1, p18

    .line 20
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->circularListGap:I

    move/from16 v1, p19

    .line 21
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->topTaskCount:I

    move/from16 v1, p20

    .line 22
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->bottomTaskCount:I

    move/from16 v1, p21

    .line 23
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskLockIconSize:I

    .line 24
    iput-object v7, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneScale:Landroid/graphics/PointF;

    .line 25
    iput-object v8, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneSize:Landroid/graphics/RectF;

    move/from16 v1, p24

    .line 26
    iput v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneRadius:F

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;FILkotlin/jvm/internal/f;)V
    .locals 23

    move/from16 v0, p25

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 27
    new-instance v1, Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1fff

    const/16 v17, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v17}, Lcom/honeyspace/common/ui/window/WindowBounds;-><init>(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;ILkotlin/jvm/internal/f;)V

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    :goto_0
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    move/from16 v2, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    const/4 v5, 0x0

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v0, 0x10

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v6, :cond_4

    .line 28
    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6, v7, v7}, Landroid/graphics/PointF;-><init>(FF)V

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v8, v0, 0x20

    if-eqz v8, :cond_5

    .line 29
    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    goto :goto_5

    :cond_5
    move-object/from16 v8, p6

    :goto_5
    and-int/lit8 v9, v0, 0x40

    if-eqz v9, :cond_6

    const/4 v9, 0x0

    goto :goto_6

    :cond_6
    move/from16 v9, p7

    :goto_6
    and-int/lit16 v10, v0, 0x80

    if-eqz v10, :cond_7

    .line 30
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    goto :goto_7

    :cond_7
    move-object/from16 v10, p8

    :goto_7
    and-int/lit16 v11, v0, 0x100

    if-eqz v11, :cond_8

    .line 31
    new-instance v11, Landroid/graphics/PointF;

    invoke-direct {v11, v7, v7}, Landroid/graphics/PointF;-><init>(FF)V

    goto :goto_8

    :cond_8
    move-object/from16 v11, p9

    :goto_8
    and-int/lit16 v12, v0, 0x200

    const/4 v13, 0x0

    if-eqz v12, :cond_9

    move v12, v13

    goto :goto_9

    :cond_9
    move/from16 v12, p10

    :goto_9
    and-int/lit16 v14, v0, 0x400

    if-eqz v14, :cond_a

    move v14, v13

    goto :goto_a

    :cond_a
    move/from16 v14, p11

    :goto_a
    and-int/lit16 v15, v0, 0x800

    if-eqz v15, :cond_b

    move v15, v13

    goto :goto_b

    :cond_b
    move/from16 v15, p12

    :goto_b
    and-int/lit16 v3, v0, 0x1000

    if-eqz v3, :cond_c

    .line 32
    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 33
    new-instance v13, Lmm/f;

    invoke-direct {v13, v3, v7}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_c

    :cond_c
    move-object/from16 v13, p13

    :goto_c
    and-int/lit16 v3, v0, 0x2000

    if-eqz v3, :cond_d

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_d

    :cond_d
    move/from16 v3, p14

    :goto_d
    and-int/lit16 v7, v0, 0x4000

    if-eqz v7, :cond_e

    const/4 v7, 0x0

    goto :goto_e

    :cond_e
    move/from16 v7, p15

    :goto_e
    const v16, 0x8000

    and-int v16, v0, v16

    if-eqz v16, :cond_f

    const/16 v16, 0x0

    goto :goto_f

    :cond_f
    move/from16 v16, p16

    :goto_f
    const/high16 v17, 0x10000

    and-int v17, v0, v17

    if-eqz v17, :cond_10

    const/16 v17, 0x0

    goto :goto_10

    :cond_10
    move/from16 v17, p17

    :goto_10
    const/high16 v18, 0x20000

    and-int v18, v0, v18

    if-eqz v18, :cond_11

    const/16 v18, 0x0

    goto :goto_11

    :cond_11
    move/from16 v18, p18

    :goto_11
    const/high16 v19, 0x40000

    and-int v19, v0, v19

    if-eqz v19, :cond_12

    const/16 v19, 0x0

    goto :goto_12

    :cond_12
    move/from16 v19, p19

    :goto_12
    const/high16 v20, 0x80000

    and-int v20, v0, v20

    if-eqz v20, :cond_13

    const/16 v20, 0x0

    goto :goto_13

    :cond_13
    move/from16 v20, p20

    :goto_13
    const/high16 v21, 0x100000

    and-int v21, v0, v21

    if-eqz v21, :cond_14

    const/16 v21, 0x0

    goto :goto_14

    :cond_14
    move/from16 v21, p21

    :goto_14
    const/high16 v22, 0x200000

    and-int v22, v0, v22

    if-eqz v22, :cond_15

    move/from16 p15, v7

    .line 34
    new-instance v7, Landroid/graphics/PointF;

    move/from16 p14, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    goto :goto_15

    :cond_15
    move/from16 p14, v3

    move/from16 p15, v7

    move-object/from16 v7, p22

    :goto_15
    const/high16 v3, 0x400000

    and-int/2addr v3, v0

    if-eqz v3, :cond_16

    .line 35
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    goto :goto_16

    :cond_16
    move-object/from16 v3, p23

    :goto_16
    const/high16 v22, 0x800000

    and-int v0, v0, v22

    if-eqz v0, :cond_17

    const/4 v0, 0x0

    goto :goto_17

    :cond_17
    move/from16 v0, p24

    :goto_17
    move-object/from16 p1, v1

    move/from16 p2, v2

    move/from16 p3, v4

    move/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v8

    move/from16 p7, v9

    move-object/from16 p8, v10

    move-object/from16 p9, v11

    move/from16 p10, v12

    move/from16 p11, v14

    move/from16 p12, v15

    move-object/from16 p13, v13

    move/from16 p16, v16

    move/from16 p17, v17

    move/from16 p18, v18

    move/from16 p19, v19

    move/from16 p20, v20

    move/from16 p21, v21

    move-object/from16 p22, v7

    move-object/from16 p23, v3

    move/from16 p24, v0

    .line 36
    invoke-direct/range {p0 .. p24}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;F)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;FILjava/lang/Object;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p25

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconSize:I

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconGravity:I

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconStarMargin:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneScale:Landroid/graphics/PointF;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneCoordinate:Landroid/graphics/RectF;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneTopMargin:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskViewCoordinate:Landroid/graphics/RectF;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneFullyScale:Landroid/graphics/PointF;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->gridExtraGap:F

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneRadius:F

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget v13, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->deviceRadius:F

    goto :goto_b

    :cond_b
    move/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-object v14, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->mwRadius:Lmm/f;

    goto :goto_c

    :cond_c
    move-object/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->curveEffectScale:F

    goto :goto_d

    :cond_d
    move/from16 v15, p14

    :goto_d
    move/from16 p14, v15

    and-int/lit16 v15, v1, 0x4000

    if-eqz v15, :cond_e

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSpacing:I

    goto :goto_e

    :cond_e
    move/from16 v15, p15

    :goto_e
    const v16, 0x8000

    and-int v16, v1, v16

    move/from16 p15, v15

    if-eqz v16, :cond_f

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSideMargin:I

    goto :goto_f

    :cond_f
    move/from16 v15, p16

    :goto_f
    const/high16 v16, 0x10000

    and-int v16, v1, v16

    move/from16 p16, v15

    if-eqz v16, :cond_10

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneStartMargin:I

    goto :goto_10

    :cond_10
    move/from16 v15, p17

    :goto_10
    const/high16 v16, 0x20000

    and-int v16, v1, v16

    move/from16 p17, v15

    if-eqz v16, :cond_11

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->circularListGap:I

    goto :goto_11

    :cond_11
    move/from16 v15, p18

    :goto_11
    const/high16 v16, 0x40000

    and-int v16, v1, v16

    move/from16 p18, v15

    if-eqz v16, :cond_12

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->topTaskCount:I

    goto :goto_12

    :cond_12
    move/from16 v15, p19

    :goto_12
    const/high16 v16, 0x80000

    and-int v16, v1, v16

    move/from16 p19, v15

    if-eqz v16, :cond_13

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->bottomTaskCount:I

    goto :goto_13

    :cond_13
    move/from16 v15, p20

    :goto_13
    const/high16 v16, 0x100000

    and-int v16, v1, v16

    move/from16 p20, v15

    if-eqz v16, :cond_14

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskLockIconSize:I

    goto :goto_14

    :cond_14
    move/from16 v15, p21

    :goto_14
    const/high16 v16, 0x200000

    and-int v16, v1, v16

    move/from16 p21, v15

    if-eqz v16, :cond_15

    iget-object v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneScale:Landroid/graphics/PointF;

    goto :goto_15

    :cond_15
    move-object/from16 v15, p22

    :goto_15
    const/high16 v16, 0x400000

    and-int v16, v1, v16

    move-object/from16 p22, v15

    if-eqz v16, :cond_16

    iget-object v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneSize:Landroid/graphics/RectF;

    goto :goto_16

    :cond_16
    move-object/from16 v15, p23

    :goto_16
    const/high16 v16, 0x800000

    and-int v1, v1, v16

    if-eqz v1, :cond_17

    iget v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneRadius:F

    goto :goto_17

    :cond_17
    move/from16 v1, p24

    :goto_17
    move-object/from16 p1, v2

    move/from16 p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p23, v15

    move/from16 p24, v1

    invoke-virtual/range {p0 .. p24}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->copy(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;F)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method public final component10()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->gridExtraGap:F

    return p0
.end method

.method public final component11()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneRadius:F

    return p0
.end method

.method public final component12()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->deviceRadius:F

    return p0
.end method

.method public final component13()Lmm/f;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->mwRadius:Lmm/f;

    return-object p0
.end method

.method public final component14()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->curveEffectScale:F

    return p0
.end method

.method public final component15()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSpacing:I

    return p0
.end method

.method public final component16()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSideMargin:I

    return p0
.end method

.method public final component17()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneStartMargin:I

    return p0
.end method

.method public final component18()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->circularListGap:I

    return p0
.end method

.method public final component19()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->topTaskCount:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconSize:I

    return p0
.end method

.method public final component20()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->bottomTaskCount:I

    return p0
.end method

.method public final component21()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskLockIconSize:I

    return p0
.end method

.method public final component22()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneScale:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final component23()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneSize:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final component24()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneRadius:F

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconGravity:I

    return p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconStarMargin:I

    return p0
.end method

.method public final component5()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneScale:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final component6()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneCoordinate:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final component7()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneTopMargin:I

    return p0
.end method

.method public final component8()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskViewCoordinate:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final component9()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneFullyScale:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;F)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/ui/window/WindowBounds;",
            "III",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/RectF;",
            "I",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/PointF;",
            "FFF",
            "Lmm/f;",
            "FIIIIIII",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/RectF;",
            "F)",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;"
        }
    .end annotation

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move-object/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    move/from16 v20, p20

    move/from16 v21, p21

    move-object/from16 v22, p22

    move-object/from16 v23, p23

    move/from16 v24, p24

    const-string v0, "windowBounds"

    move-object/from16 p0, v1

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sceneScale"

    move-object/from16 v1, p5

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sceneCoordinate"

    move-object/from16 v1, p6

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskViewCoordinate"

    move-object/from16 v1, p8

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sceneFullyScale"

    move-object/from16 v1, p9

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mwRadius"

    move-object/from16 v1, p13

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listSceneScale"

    move-object/from16 v1, p22

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listSceneSize"

    move-object/from16 v1, p23

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v25, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v24}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;F)V

    return-object v25
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconSize:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconSize:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconGravity:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconGravity:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconStarMargin:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconStarMargin:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneScale:Landroid/graphics/PointF;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneScale:Landroid/graphics/PointF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneCoordinate:Landroid/graphics/RectF;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneCoordinate:Landroid/graphics/RectF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneTopMargin:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneTopMargin:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskViewCoordinate:Landroid/graphics/RectF;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskViewCoordinate:Landroid/graphics/RectF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneFullyScale:Landroid/graphics/PointF;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneFullyScale:Landroid/graphics/PointF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->gridExtraGap:F

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->gridExtraGap:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_b

    return v2

    :cond_b
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneRadius:F

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneRadius:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_c

    return v2

    :cond_c
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->deviceRadius:F

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->deviceRadius:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_d

    return v2

    :cond_d
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->mwRadius:Lmm/f;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->mwRadius:Lmm/f;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    return v2

    :cond_e
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->curveEffectScale:F

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->curveEffectScale:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_f

    return v2

    :cond_f
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSpacing:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSpacing:I

    if-eq v1, v3, :cond_10

    return v2

    :cond_10
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSideMargin:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSideMargin:I

    if-eq v1, v3, :cond_11

    return v2

    :cond_11
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneStartMargin:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneStartMargin:I

    if-eq v1, v3, :cond_12

    return v2

    :cond_12
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->circularListGap:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->circularListGap:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->topTaskCount:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->topTaskCount:I

    if-eq v1, v3, :cond_14

    return v2

    :cond_14
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->bottomTaskCount:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->bottomTaskCount:I

    if-eq v1, v3, :cond_15

    return v2

    :cond_15
    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskLockIconSize:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskLockIconSize:I

    if-eq v1, v3, :cond_16

    return v2

    :cond_16
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneScale:Landroid/graphics/PointF;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneScale:Landroid/graphics/PointF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneSize:Landroid/graphics/RectF;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneSize:Landroid/graphics/RectF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    return v2

    :cond_18
    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneRadius:F

    iget p1, p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneRadius:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_19

    return v2

    :cond_19
    return v0
.end method

.method public final getBottomTaskCount()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->bottomTaskCount:I

    return p0
.end method

.method public final getCircularListGap()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->circularListGap:I

    return p0
.end method

.method public final getCurveEffectScale()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->curveEffectScale:F

    return p0
.end method

.method public final getDeviceRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->deviceRadius:F

    return p0
.end method

.method public final getGridExtraGap()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->gridExtraGap:F

    return p0
.end method

.method public final getIconGravity()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconGravity:I

    return p0
.end method

.method public final getIconSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconSize:I

    return p0
.end method

.method public final getIconStarMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconStarMargin:I

    return p0
.end method

.method public final getListSceneRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneRadius:F

    return p0
.end method

.method public final getListSceneScale()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneScale:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final getListSceneSize()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneSize:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getMwRadius()Lmm/f;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->mwRadius:Lmm/f;

    return-object p0
.end method

.method public final getPageSideMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSideMargin:I

    return p0
.end method

.method public final getPageSpacing()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSpacing:I

    return p0
.end method

.method public final getSceneCoordinate()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneCoordinate:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getSceneFullyScale()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneFullyScale:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final getSceneRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneRadius:F

    return p0
.end method

.method public final getSceneScale()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneScale:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final getSceneStartMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneStartMargin:I

    return p0
.end method

.method public final getSceneTopMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneTopMargin:I

    return p0
.end method

.method public final getTaskLockIconSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskLockIconSize:I

    return p0
.end method

.method public final getTaskViewCoordinate()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskViewCoordinate:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getTopTaskCount()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->topTaskCount:I

    return p0
.end method

.method public final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconSize:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconGravity:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconStarMargin:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneScale:Landroid/graphics/PointF;

    invoke-virtual {v1}, Landroid/graphics/PointF;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneCoordinate:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneTopMargin:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskViewCoordinate:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneFullyScale:Landroid/graphics/PointF;

    invoke-virtual {v0}, Landroid/graphics/PointF;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->gridExtraGap:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneRadius:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->deviceRadius:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->mwRadius:Lmm/f;

    invoke-virtual {v1}, Lmm/f;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->curveEffectScale:F

    invoke-static {v0, v1, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSpacing:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSideMargin:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneStartMargin:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->circularListGap:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->topTaskCount:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->bottomTaskCount:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskLockIconSize:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneScale:Landroid/graphics/PointF;

    invoke-virtual {v1}, Landroid/graphics/PointF;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneSize:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneRadius:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    iget v2, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconSize:I

    iget v3, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconGravity:I

    iget v4, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->iconStarMargin:I

    iget-object v5, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneScale:Landroid/graphics/PointF;

    iget-object v6, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneCoordinate:Landroid/graphics/RectF;

    iget v7, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneTopMargin:I

    iget-object v8, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskViewCoordinate:Landroid/graphics/RectF;

    iget-object v9, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneFullyScale:Landroid/graphics/PointF;

    iget v10, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->gridExtraGap:F

    iget v11, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneRadius:F

    iget v12, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->deviceRadius:F

    iget-object v13, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->mwRadius:Lmm/f;

    iget v14, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->curveEffectScale:F

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSpacing:I

    move/from16 v16, v15

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->pageSideMargin:I

    move/from16 v17, v15

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->sceneStartMargin:I

    move/from16 v18, v15

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->circularListGap:I

    move/from16 v19, v15

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->topTaskCount:I

    move/from16 v20, v15

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->bottomTaskCount:I

    move/from16 v21, v15

    iget v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->taskLockIconSize:I

    move/from16 v22, v15

    iget-object v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneScale:Landroid/graphics/PointF;

    move-object/from16 v23, v15

    iget-object v15, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneSize:Landroid/graphics/RectF;

    iget v0, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->listSceneRadius:F

    move/from16 p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 v24, v15

    const-string v15, "RecentStyleData(windowBounds="

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", iconSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", iconGravity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", iconStarMargin="

    const-string v2, ", sceneScale="

    invoke-static {v0, v3, v1, v4, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sceneCoordinate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sceneTopMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", taskViewCoordinate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sceneFullyScale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", gridExtraGap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", sceneRadius="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", deviceRadius="

    const-string v2, ", mwRadius="

    invoke-static {v0, v11, v1, v12, v2}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", curveEffectScale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", pageSpacing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", pageSideMargin="

    const-string v2, ", sceneStartMargin="

    move/from16 v3, v16

    move/from16 v4, v17

    invoke-static {v0, v3, v1, v4, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v1, ", circularListGap="

    const-string v2, ", topTaskCount="

    move/from16 v3, v18

    move/from16 v4, v19

    invoke-static {v0, v3, v1, v4, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v1, ", bottomTaskCount="

    const-string v2, ", taskLockIconSize="

    move/from16 v3, v20

    move/from16 v4, v21

    invoke-static {v0, v3, v1, v4, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", listSceneScale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", listSceneSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", listSceneRadius="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
