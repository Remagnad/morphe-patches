.class public final Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskScene/SceneStateInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo$Companion;

.field public static final MAX_TASK_SIZE:I = 0x3


# instance fields
.field private final destFullBgCropBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final destFullCropBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final destShrinkBgCropBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final destShrinkCropBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final destStageCropBounds:Landroid/graphics/RectF;

.field private final fullCornerRadii:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation
.end field

.field private final fullProgress:F

.field private final launchClipInsets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final launchDestBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final launchSrcBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final shrinkCornerRadius:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final shrinkProgress:F

.field private final srcFullCropBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final srcShrinkCropBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final stageCornerRadius:F


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->Companion:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 18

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

    const/16 v16, 0x7fff

    const/16 v17, 0x0

    invoke-direct/range {v0 .. v17}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFFILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFF)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Landroid/graphics/RectF;",
            "Lum/a;",
            "Ljava/util/List<",
            "[F>;FFF)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    const-string v13, "launchSrcBounds"

    invoke-static {p1, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "launchDestBounds"

    invoke-static {v2, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "launchClipInsets"

    invoke-static {v3, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "srcShrinkCropBounds"

    invoke-static {v4, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "srcFullCropBounds"

    invoke-static {v5, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "destShrinkCropBounds"

    invoke-static {v6, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "destFullCropBounds"

    invoke-static {v7, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "destShrinkBgCropBounds"

    invoke-static {v8, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "destFullBgCropBounds"

    invoke-static {v9, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "destStageCropBounds"

    invoke-static {v10, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "shrinkCornerRadius"

    invoke-static {v11, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "fullCornerRadii"

    invoke-static {v12, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchSrcBounds:Ljava/util/List;

    .line 4
    iput-object v2, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchDestBounds:Ljava/util/List;

    .line 5
    iput-object v3, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchClipInsets:Ljava/util/List;

    .line 6
    iput-object v4, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    .line 7
    iput-object v5, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    .line 8
    iput-object v6, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    .line 9
    iput-object v7, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    .line 10
    iput-object v8, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    .line 11
    iput-object v9, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    .line 12
    iput-object v10, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destStageCropBounds:Landroid/graphics/RectF;

    .line 13
    iput-object v11, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    .line 14
    iput-object v12, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    move/from16 v1, p13

    .line 15
    iput v1, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    move/from16 v1, p14

    .line 16
    iput v1, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    move/from16 v1, p15

    .line 17
    iput v1, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFFILkotlin/jvm/internal/f;)V
    .locals 17

    move/from16 v0, p16

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x3

    if-eqz v1, :cond_0

    .line 18
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    :cond_1
    and-int/lit8 v4, v0, 0x2

    if-eqz v4, :cond_2

    .line 19
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_3

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    move-object/from16 v4, p2

    :cond_3
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_4

    .line 20
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v2, :cond_5

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_4
    move-object/from16 v5, p3

    :cond_5
    and-int/lit8 v6, v0, 0x8

    if-eqz v6, :cond_6

    .line 21
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v2, :cond_7

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_6
    move-object/from16 v6, p4

    :cond_7
    and-int/lit8 v7, v0, 0x10

    if-eqz v7, :cond_8

    .line 22
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v2, :cond_9

    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_8
    move-object/from16 v7, p5

    :cond_9
    and-int/lit8 v8, v0, 0x20

    if-eqz v8, :cond_a

    .line 23
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v2, :cond_b

    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_a
    move-object/from16 v8, p6

    :cond_b
    and-int/lit8 v9, v0, 0x40

    if-eqz v9, :cond_c

    .line 24
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v10, 0x0

    :goto_6
    if-ge v10, v2, :cond_d

    new-instance v11, Landroid/graphics/RectF;

    invoke-direct {v11}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    :cond_c
    move-object/from16 v9, p7

    :cond_d
    and-int/lit16 v10, v0, 0x80

    if-eqz v10, :cond_e

    .line 25
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v11, 0x0

    :goto_7
    if-ge v11, v2, :cond_f

    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v12}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_e
    move-object/from16 v10, p8

    :cond_f
    and-int/lit16 v11, v0, 0x100

    if-eqz v11, :cond_10

    .line 26
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v12, 0x0

    :goto_8
    if-ge v12, v2, :cond_11

    new-instance v13, Landroid/graphics/RectF;

    invoke-direct {v13}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    :cond_10
    move-object/from16 v11, p9

    :cond_11
    and-int/lit16 v12, v0, 0x200

    if-eqz v12, :cond_12

    .line 27
    new-instance v12, Landroid/graphics/RectF;

    invoke-direct {v12}, Landroid/graphics/RectF;-><init>()V

    goto :goto_9

    :cond_12
    move-object/from16 v12, p10

    :goto_9
    and-int/lit16 v13, v0, 0x400

    if-eqz v13, :cond_13

    .line 28
    sget-object v13, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo$10;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo$10;

    goto :goto_a

    :cond_13
    move-object/from16 v13, p11

    :goto_a
    and-int/lit16 v14, v0, 0x800

    if-eqz v14, :cond_16

    .line 29
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_15

    const/16 v2, 0x8

    new-array v15, v2, [F

    move-object/from16 p11, v13

    const/4 v13, 0x0

    :goto_c
    const/16 v16, 0x0

    if-ge v13, v2, :cond_14

    aput v16, v15, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_c

    :cond_14
    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v13, p11

    const/4 v2, 0x3

    goto :goto_b

    :cond_15
    move-object/from16 p11, v13

    const/16 v16, 0x0

    goto :goto_d

    :cond_16
    move-object/from16 p11, v13

    const/16 v16, 0x0

    move-object/from16 v14, p12

    :goto_d
    and-int/lit16 v2, v0, 0x1000

    if-eqz v2, :cond_17

    move/from16 v2, v16

    goto :goto_e

    :cond_17
    move/from16 v2, p13

    :goto_e
    and-int/lit16 v3, v0, 0x2000

    if-eqz v3, :cond_18

    move/from16 v3, v16

    goto :goto_f

    :cond_18
    move/from16 v3, p14

    :goto_f
    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_19

    goto :goto_10

    :cond_19
    move/from16 v16, p15

    :goto_10
    move-object/from16 p1, v1

    move-object/from16 p2, v4

    move-object/from16 p3, v5

    move-object/from16 p4, v6

    move-object/from16 p5, v7

    move-object/from16 p6, v8

    move-object/from16 p7, v9

    move-object/from16 p8, v10

    move-object/from16 p9, v11

    move-object/from16 p10, v12

    move-object/from16 p12, v14

    move/from16 p13, v2

    move/from16 p14, v3

    move/from16 p15, v16

    .line 30
    invoke-direct/range {p0 .. p15}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFFILjava/lang/Object;)Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p16

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchSrcBounds:Ljava/util/List;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchDestBounds:Ljava/util/List;

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchClipInsets:Ljava/util/List;

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget-object v11, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destStageCropBounds:Landroid/graphics/RectF;

    goto :goto_9

    :cond_9
    move-object/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget-object v12, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    goto :goto_a

    :cond_a
    move-object/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget v14, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    goto :goto_c

    :cond_c
    move/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget v15, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    goto :goto_d

    :cond_d
    move/from16 v15, p14

    :goto_d
    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_e

    iget v1, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    goto :goto_e

    :cond_e
    move/from16 v1, p15

    :goto_e
    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v12

    move-object/from16 p12, v13

    move/from16 p13, v14

    move/from16 p14, v15

    move/from16 p15, v1

    invoke-virtual/range {p0 .. p15}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->copy(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFF)Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-result-object v0

    return-object v0
.end method

.method private final currentProgress(F)F
    .locals 5

    iget v0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    if-eqz v0, :cond_6

    invoke-static {p1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v3

    :goto_2
    if-eqz v0, :cond_6

    cmpg-float v0, p1, v1

    if-nez v0, :cond_3

    move v0, v2

    goto :goto_3

    :cond_3
    move v0, v3

    :goto_3
    if-nez v0, :cond_6

    iget v0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    cmpg-float v4, v0, p0

    if-nez v4, :cond_4

    goto :goto_4

    :cond_4
    move v2, v3

    :goto_4
    if-eqz v2, :cond_5

    goto :goto_5

    :cond_5
    sub-float v2, p1, p0

    mul-float/2addr v2, v0

    sub-float/2addr v0, p0

    mul-float/2addr v0, p1

    div-float/2addr v2, v0

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {v2, v1, p0}, Lk9/c;->n(FFF)F

    move-result p0

    return p0

    :cond_6
    :goto_5
    return v1
.end method

.method private final getSrcCropBounds(F)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->currentProgress(F)F

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    invoke-virtual {v0, p1, v1, p0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FLjava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchSrcBounds:Ljava/util/List;

    return-object p0
.end method

.method public final component10()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destStageCropBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final component11()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    return-object p0
.end method

.method public final component12()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    return-object p0
.end method

.method public final component13()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    return p0
.end method

.method public final component14()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    return p0
.end method

.method public final component15()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    return p0
.end method

.method public final component2()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchDestBounds:Ljava/util/List;

    return-object p0
.end method

.method public final component3()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchClipInsets:Ljava/util/List;

    return-object p0
.end method

.method public final component4()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final component5()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final component6()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final component7()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final component8()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final component9()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final copy(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFF)Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Landroid/graphics/RectF;",
            "Lum/a;",
            "Ljava/util/List<",
            "[F>;FFF)",
            "Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;"
        }
    .end annotation

    const-string v0, "launchSrcBounds"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "launchDestBounds"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "launchClipInsets"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "srcShrinkCropBounds"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "srcFullCropBounds"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "destShrinkCropBounds"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "destFullCropBounds"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "destShrinkBgCropBounds"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "destFullBgCropBounds"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "destStageCropBounds"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shrinkCornerRadius"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fullCornerRadii"

    move-object/from16 v13, p12

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-object v1, v0

    move/from16 v14, p13

    move/from16 v15, p14

    move/from16 v16, p15

    invoke-direct/range {v1 .. v16}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFF)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchSrcBounds:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchSrcBounds:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchDestBounds:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchDestBounds:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchClipInsets:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchClipInsets:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destStageCropBounds:Landroid/graphics/RectF;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destStageCropBounds:Landroid/graphics/RectF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    return v2

    :cond_b
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    return v2

    :cond_c
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v2

    :cond_d
    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    iget v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_e

    return v2

    :cond_e
    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    iget v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_f

    return v2

    :cond_f
    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    iget p1, p1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_10

    return v2

    :cond_10
    return v0
.end method

.method public final getAlpha(F)I
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->currentProgress(F)F

    move-result p0

    const/4 p1, 0x0

    const/16 v1, 0xff

    invoke-virtual {v0, p0, p1, v1}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FII)I

    move-result p0

    return p0
.end method

.method public final getColor(FII)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->currentProgress(F)F

    move-result p0

    invoke-static {p0, p2, p3}, Lr0/a;->d(FII)I

    move-result p0

    return p0
.end method

.method public final getCornerRadii(F)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->currentProgress(F)F

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    invoke-virtual {v0, p1, v1, p0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFLjava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getCornerRadius(F)F
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->currentProgress(F)F

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    invoke-virtual {v0, p1, v1, p0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result p0

    return p0
.end method

.method public final getDestBgCropBounds(F)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->currentProgress(F)F

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    invoke-virtual {v0, p1, v1, p0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FLjava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getDestCropBounds(F)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->currentProgress(F)F

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    invoke-virtual {v0, p1, v1, p0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FLjava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getDestFullBgCropBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getDestFullCropBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getDestShrinkBgCropBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getDestShrinkCropBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getDestStageCropBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destStageCropBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getFullCornerRadii()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    return-object p0
.end method

.method public final getFullProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    return p0
.end method

.method public final getLaunchClipInsets()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchClipInsets:Ljava/util/List;

    return-object p0
.end method

.method public final getLaunchDestBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchDestBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getLaunchSrcBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchSrcBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getPositionMatrix(F)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)",
            "Ljava/util/List<",
            "Landroid/graphics/Matrix;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestCropBounds(F)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getSrcCropBounds(F)Ljava/util/List;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    if-ltz v1, :cond_0

    check-cast v2, Landroid/graphics/RectF;

    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    sget-object v5, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v4, v2, v1, v5}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    invoke-interface {p1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v1, v3

    goto :goto_0

    :cond_0
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_1
    return-object p1
.end method

.method public final getShrinkCornerRadius()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    return-object p0
.end method

.method public final getShrinkProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    return p0
.end method

.method public final getSrcFullCropBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getSrcShrinkCropBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getStageCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchSrcBounds:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchDestBounds:Ljava/util/List;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchClipInsets:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destStageCropBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchSrcBounds:Ljava/util/List;

    iget-object v2, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchDestBounds:Ljava/util/List;

    iget-object v3, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->launchClipInsets:Ljava/util/List;

    iget-object v4, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcShrinkCropBounds:Ljava/util/List;

    iget-object v5, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->srcFullCropBounds:Ljava/util/List;

    iget-object v6, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkCropBounds:Ljava/util/List;

    iget-object v7, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullCropBounds:Ljava/util/List;

    iget-object v8, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destShrinkBgCropBounds:Ljava/util/List;

    iget-object v9, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destFullBgCropBounds:Ljava/util/List;

    iget-object v10, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->destStageCropBounds:Landroid/graphics/RectF;

    iget-object v11, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkCornerRadius:Lum/a;

    iget-object v12, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullCornerRadii:Ljava/util/List;

    iget v13, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->stageCornerRadius:F

    iget v14, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->shrinkProgress:F

    iget v0, v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->fullProgress:F

    new-instance v15, Ljava/lang/StringBuilder;

    move/from16 p0, v0

    const-string v0, "SceneStateInfo(launchSrcBounds="

    invoke-direct {v15, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", launchDestBounds="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", launchClipInsets="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", srcShrinkCropBounds="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", srcFullCropBounds="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", destShrinkCropBounds="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", destFullCropBounds="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", destShrinkBgCropBounds="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", destFullBgCropBounds="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", destStageCropBounds="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", shrinkCornerRadius="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", fullCornerRadii="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", stageCornerRadius="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", shrinkProgress="

    const-string v1, ", fullProgress="

    invoke-static {v15, v13, v0, v14, v1}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    move/from16 v0, p0

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
