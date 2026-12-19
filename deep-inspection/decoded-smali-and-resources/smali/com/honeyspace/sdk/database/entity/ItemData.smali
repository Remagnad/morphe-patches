.class public final Lcom/honeyspace/sdk/database/entity/ItemData;
.super Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;
.source "SourceFile"


# instance fields
.field private alpha:F

.field private angle:F

.field private appWidgetId:I

.field private color:I

.field private component:Ljava/lang/String;

.field private containerId:I

.field private containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

.field private extendStyle:I

.field private hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

.field private icon:Landroid/graphics/Bitmap;

.field private iconPackage:Ljava/lang/String;

.field private iconResource:Ljava/lang/String;

.field private final id:I

.field private intent:Ljava/lang/String;

.field private options:I

.field private positionData:Lcom/honeyspace/sdk/HoneyPositionData;

.field private positionX:I

.field private positionY:I

.field private profileId:I

.field private rank:I

.field private refPackageName:Ljava/lang/String;

.field private restored:I

.field private scale:F

.field private spanX:I

.field private spanY:I

.field private title:Ljava/lang/String;

.field private final type:Lcom/honeyspace/sdk/database/field/ItemType;


# direct methods
.method public constructor <init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)V
    .locals 6

    move-object v0, p0

    move-object v1, p2

    move-object/from16 v2, p14

    move-object/from16 v3, p18

    move-object/from16 v4, p21

    const-string v5, "type"

    invoke-static {p2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "hidden"

    invoke-static {v2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "positionData"

    invoke-static {v3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "containerType"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;-><init>()V

    move v5, p1

    .line 9
    iput v5, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    .line 10
    iput-object v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    move-object v1, p3

    .line 11
    iput-object v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    move-object v1, p4

    .line 12
    iput-object v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    move-object v1, p5

    .line 13
    iput-object v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    move v1, p6

    .line 14
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    move-object v1, p7

    .line 15
    iput-object v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->icon:Landroid/graphics/Bitmap;

    move-object v1, p8

    .line 16
    iput-object v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconPackage:Ljava/lang/String;

    move-object v1, p9

    .line 17
    iput-object v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconResource:Ljava/lang/String;

    move/from16 v1, p10

    .line 18
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->options:I

    move/from16 v1, p11

    .line 19
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->color:I

    move/from16 v1, p12

    .line 20
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    move/from16 v1, p13

    .line 21
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    .line 22
    iput-object v2, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    move/from16 v1, p15

    .line 23
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    move/from16 v1, p16

    .line 24
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    move/from16 v1, p17

    .line 25
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    .line 26
    iput-object v3, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionData:Lcom/honeyspace/sdk/HoneyPositionData;

    move/from16 v1, p19

    .line 27
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    move/from16 v1, p20

    .line 28
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    .line 29
    iput-object v4, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    move/from16 v1, p22

    .line 30
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    move/from16 v1, p23

    .line 31
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->alpha:F

    move/from16 v1, p24

    .line 32
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->scale:F

    move/from16 v1, p25

    .line 33
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->angle:F

    move-object/from16 v1, p26

    .line 34
    iput-object v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->refPackageName:Ljava/lang/String;

    move/from16 v1, p27

    .line 35
    iput v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->extendStyle:I

    return-void
.end method

.method public synthetic constructor <init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V
    .locals 40

    move/from16 v0, p28

    and-int/lit8 v1, v0, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v6, v2

    goto :goto_0

    :cond_0
    move-object/from16 v6, p3

    :goto_0
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_1

    move-object v7, v2

    goto :goto_1

    :cond_1
    move-object/from16 v7, p4

    :goto_1
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_2

    move-object v8, v2

    goto :goto_2

    :cond_2
    move-object/from16 v8, p5

    :goto_2
    and-int/lit8 v1, v0, 0x20

    const/4 v3, -0x1

    if-eqz v1, :cond_3

    move v9, v3

    goto :goto_3

    :cond_3
    move/from16 v9, p6

    :goto_3
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_4

    move-object v10, v2

    goto :goto_4

    :cond_4
    move-object/from16 v10, p7

    :goto_4
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_5

    move-object v11, v2

    goto :goto_5

    :cond_5
    move-object/from16 v11, p8

    :goto_5
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_6

    move-object v12, v2

    goto :goto_6

    :cond_6
    move-object/from16 v12, p9

    :goto_6
    and-int/lit16 v1, v0, 0x200

    const/4 v4, 0x0

    if-eqz v1, :cond_7

    move v13, v4

    goto :goto_7

    :cond_7
    move/from16 v13, p10

    :goto_7
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_8

    move v14, v3

    goto :goto_8

    :cond_8
    move/from16 v14, p11

    :goto_8
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_9

    .line 1
    sget-object v1, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    .line 2
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v5

    const-string v15, "myUserHandle()"

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-virtual {v1, v5}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result v1

    move v15, v1

    goto :goto_9

    :cond_9
    move/from16 v15, p12

    :goto_9
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_a

    move/from16 v16, v4

    goto :goto_a

    :cond_a
    move/from16 v16, p13

    :goto_a
    and-int/lit16 v1, v0, 0x2000

    if-eqz v1, :cond_b

    .line 4
    sget-object v1, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    move-object/from16 v17, v1

    goto :goto_b

    :cond_b
    move-object/from16 v17, p14

    :goto_b
    and-int/lit16 v1, v0, 0x4000

    if-eqz v1, :cond_c

    move/from16 v18, v3

    goto :goto_c

    :cond_c
    move/from16 v18, p15

    :goto_c
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_d

    move/from16 v19, v3

    goto :goto_d

    :cond_d
    move/from16 v19, p16

    :goto_d
    const/high16 v1, 0x10000

    and-int/2addr v1, v0

    if-eqz v1, :cond_e

    move/from16 v20, v3

    goto :goto_e

    :cond_e
    move/from16 v20, p17

    :goto_e
    const/high16 v1, 0x20000

    and-int/2addr v1, v0

    if-eqz v1, :cond_f

    .line 5
    new-instance v1, Lcom/honeyspace/sdk/HoneyPositionData;

    move-object/from16 v21, v1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const v38, 0xffff

    const/16 v39, 0x0

    invoke-direct/range {v21 .. v39}, Lcom/honeyspace/sdk/HoneyPositionData;-><init>(FFFFFFFFFFFFFFFFILkotlin/jvm/internal/f;)V

    goto :goto_f

    :cond_f
    move-object/from16 v21, p18

    :goto_f
    const/high16 v1, 0x40000

    and-int/2addr v1, v0

    if-eqz v1, :cond_10

    move/from16 v22, v3

    goto :goto_10

    :cond_10
    move/from16 v22, p19

    :goto_10
    const/high16 v1, 0x80000

    and-int/2addr v1, v0

    if-eqz v1, :cond_11

    move/from16 v23, v3

    goto :goto_11

    :cond_11
    move/from16 v23, p20

    :goto_11
    const/high16 v1, 0x100000

    and-int/2addr v1, v0

    if-eqz v1, :cond_12

    .line 6
    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object/from16 v24, v1

    goto :goto_12

    :cond_12
    move-object/from16 v24, p21

    :goto_12
    const/high16 v1, 0x400000

    and-int/2addr v1, v0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v1, :cond_13

    move/from16 v26, v3

    goto :goto_13

    :cond_13
    move/from16 v26, p23

    :goto_13
    const/high16 v1, 0x800000

    and-int/2addr v1, v0

    if-eqz v1, :cond_14

    move/from16 v27, v3

    goto :goto_14

    :cond_14
    move/from16 v27, p24

    :goto_14
    const/high16 v1, 0x1000000

    and-int/2addr v1, v0

    if-eqz v1, :cond_15

    const/4 v1, 0x0

    move/from16 v28, v1

    goto :goto_15

    :cond_15
    move/from16 v28, p25

    :goto_15
    const/high16 v1, 0x2000000

    and-int/2addr v1, v0

    if-eqz v1, :cond_16

    move-object/from16 v29, v2

    goto :goto_16

    :cond_16
    move-object/from16 v29, p26

    :goto_16
    const/high16 v1, 0x4000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_17

    move/from16 v30, v4

    goto :goto_17

    :cond_17
    move/from16 v30, p27

    :goto_17
    move-object/from16 v3, p0

    move/from16 v4, p1

    move-object/from16 v5, p2

    move/from16 v25, p22

    .line 7
    invoke-direct/range {v3 .. v30}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)V

    return-void
.end method

.method private final addToStringBuilder(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 0

    const-string p0, " / "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/database/entity/ItemData;ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILjava/lang/Object;)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p28

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    goto :goto_0

    :cond_0
    move/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->icon:Landroid/graphics/Bitmap;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconPackage:Ljava/lang/String;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconResource:Ljava/lang/String;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->options:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->color:I

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget v13, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    goto :goto_b

    :cond_b
    move/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget v14, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    goto :goto_c

    :cond_c
    move/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget-object v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    goto :goto_d

    :cond_d
    move-object/from16 v15, p14

    :goto_d
    move-object/from16 p14, v15

    and-int/lit16 v15, v1, 0x4000

    if-eqz v15, :cond_e

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    goto :goto_e

    :cond_e
    move/from16 v15, p15

    :goto_e
    const v16, 0x8000

    and-int v16, v1, v16

    move/from16 p15, v15

    if-eqz v16, :cond_f

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    goto :goto_f

    :cond_f
    move/from16 v15, p16

    :goto_f
    const/high16 v16, 0x10000

    and-int v16, v1, v16

    move/from16 p16, v15

    if-eqz v16, :cond_10

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    goto :goto_10

    :cond_10
    move/from16 v15, p17

    :goto_10
    const/high16 v16, 0x20000

    and-int v16, v1, v16

    move/from16 p17, v15

    if-eqz v16, :cond_11

    iget-object v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionData:Lcom/honeyspace/sdk/HoneyPositionData;

    goto :goto_11

    :cond_11
    move-object/from16 v15, p18

    :goto_11
    const/high16 v16, 0x40000

    and-int v16, v1, v16

    move-object/from16 p18, v15

    if-eqz v16, :cond_12

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    goto :goto_12

    :cond_12
    move/from16 v15, p19

    :goto_12
    const/high16 v16, 0x80000

    and-int v16, v1, v16

    move/from16 p19, v15

    if-eqz v16, :cond_13

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    goto :goto_13

    :cond_13
    move/from16 v15, p20

    :goto_13
    const/high16 v16, 0x100000

    and-int v16, v1, v16

    move/from16 p20, v15

    if-eqz v16, :cond_14

    iget-object v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    goto :goto_14

    :cond_14
    move-object/from16 v15, p21

    :goto_14
    const/high16 v16, 0x200000

    and-int v16, v1, v16

    move-object/from16 p21, v15

    if-eqz v16, :cond_15

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    goto :goto_15

    :cond_15
    move/from16 v15, p22

    :goto_15
    const/high16 v16, 0x400000

    and-int v16, v1, v16

    move/from16 p22, v15

    if-eqz v16, :cond_16

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->alpha:F

    goto :goto_16

    :cond_16
    move/from16 v15, p23

    :goto_16
    const/high16 v16, 0x800000

    and-int v16, v1, v16

    move/from16 p23, v15

    if-eqz v16, :cond_17

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->scale:F

    goto :goto_17

    :cond_17
    move/from16 v15, p24

    :goto_17
    const/high16 v16, 0x1000000

    and-int v16, v1, v16

    move/from16 p24, v15

    if-eqz v16, :cond_18

    iget v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->angle:F

    goto :goto_18

    :cond_18
    move/from16 v15, p25

    :goto_18
    const/high16 v16, 0x2000000

    and-int v16, v1, v16

    move/from16 p25, v15

    if-eqz v16, :cond_19

    iget-object v15, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->refPackageName:Ljava/lang/String;

    goto :goto_19

    :cond_19
    move-object/from16 v15, p26

    :goto_19
    const/high16 v16, 0x4000000

    and-int v1, v1, v16

    if-eqz v1, :cond_1a

    iget v1, v0, Lcom/honeyspace/sdk/database/entity/ItemData;->extendStyle:I

    goto :goto_1a

    :cond_1a
    move/from16 v1, p27

    :goto_1a
    move/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v13

    move/from16 p13, v14

    move-object/from16 p26, v15

    move/from16 p27, v1

    invoke-virtual/range {p0 .. p27}, Lcom/honeyspace/sdk/database/entity/ItemData;->copy(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    return p0
.end method

.method public final component10()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->options:I

    return p0
.end method

.method public final component11()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->color:I

    return p0
.end method

.method public final component12()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    return p0
.end method

.method public final component13()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    return p0
.end method

.method public final component14()Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    return-object p0
.end method

.method public final component15()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    return p0
.end method

.method public final component16()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    return p0
.end method

.method public final component17()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    return p0
.end method

.method public final component18()Lcom/honeyspace/sdk/HoneyPositionData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionData:Lcom/honeyspace/sdk/HoneyPositionData;

    return-object p0
.end method

.method public final component19()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    return p0
.end method

.method public final component2()Lcom/honeyspace/sdk/database/field/ItemType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    return-object p0
.end method

.method public final component20()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    return p0
.end method

.method public final component21()Lcom/honeyspace/sdk/database/field/ContainerType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    return-object p0
.end method

.method public final component22()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    return p0
.end method

.method public final component23()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->alpha:F

    return p0
.end method

.method public final component24()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->scale:F

    return p0
.end method

.method public final component25()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->angle:F

    return p0
.end method

.method public final component26()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->refPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public final component27()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->extendStyle:I

    return p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    return-object p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    return p0
.end method

.method public final component7()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->icon:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final component8()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconPackage:Ljava/lang/String;

    return-object p0
.end method

.method public final component9()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconResource:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 29

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move-object/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    move-object/from16 v18, p18

    move/from16 v19, p19

    move/from16 v20, p20

    move-object/from16 v21, p21

    move/from16 v22, p22

    move/from16 v23, p23

    move/from16 v24, p24

    move/from16 v25, p25

    move-object/from16 v26, p26

    move/from16 v27, p27

    const-string v0, "type"

    move/from16 p0, v1

    move-object/from16 v1, p2

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hidden"

    move-object/from16 v1, p14

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "positionData"

    move-object/from16 v1, p18

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "containerType"

    move-object/from16 v1, p21

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v28, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v0, v28

    move/from16 v1, p0

    invoke-direct/range {v0 .. v27}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)V

    return-object v28
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->icon:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->icon:Landroid/graphics/Bitmap;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconPackage:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->iconPackage:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconResource:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->iconResource:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->options:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->options:I

    if-eq v1, v3, :cond_b

    return v2

    :cond_b
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->color:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->color:I

    if-eq v1, v3, :cond_c

    return v2

    :cond_c
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    if-eq v1, v3, :cond_d

    return v2

    :cond_d
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    if-eq v1, v3, :cond_e

    return v2

    :cond_e
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v1, v3, :cond_f

    return v2

    :cond_f
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    if-eq v1, v3, :cond_10

    return v2

    :cond_10
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    if-eq v1, v3, :cond_11

    return v2

    :cond_11
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    if-eq v1, v3, :cond_12

    return v2

    :cond_12
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionData:Lcom/honeyspace/sdk/HoneyPositionData;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->positionData:Lcom/honeyspace/sdk/HoneyPositionData;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    if-eq v1, v3, :cond_14

    return v2

    :cond_14
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    if-eq v1, v3, :cond_15

    return v2

    :cond_15
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq v1, v3, :cond_16

    return v2

    :cond_16
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    if-eq v1, v3, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->alpha:F

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->alpha:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_18

    return v2

    :cond_18
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->scale:F

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->scale:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_19

    return v2

    :cond_19
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->angle:F

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->angle:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_1a

    return v2

    :cond_1a
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->refPackageName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->refPackageName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    return v2

    :cond_1b
    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->extendStyle:I

    iget p1, p1, Lcom/honeyspace/sdk/database/entity/ItemData;->extendStyle:I

    if-eq p0, p1, :cond_1c

    return v2

    :cond_1c
    return v0
.end method

.method public final flattenToShortString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->addToStringBuilder(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->addToStringBuilder(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->addToStringBuilder(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->addToStringBuilder(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->addToStringBuilder(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->addToStringBuilder(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "builder.toString()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getAlpha()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->alpha:F

    return p0
.end method

.method public final getAngle()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->angle:F

    return p0
.end method

.method public final getAppWidgetId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    return p0
.end method

.method public final getColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->color:I

    return p0
.end method

.method public final getComponent()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    return-object p0
.end method

.method public final getContainerId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    return p0
.end method

.method public final getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    return-object p0
.end method

.method public final getExtendStyle()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->extendStyle:I

    return p0
.end method

.method public final getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    return-object p0
.end method

.method public final getIcon()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->icon:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getIconPackage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconPackage:Ljava/lang/String;

    return-object p0
.end method

.method public final getIconResource()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconResource:Ljava/lang/String;

    return-object p0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    return p0
.end method

.method public final getIntent()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    return-object p0
.end method

.method public final getOptions()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->options:I

    return p0
.end method

.method public final getPositionData()Lcom/honeyspace/sdk/HoneyPositionData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionData:Lcom/honeyspace/sdk/HoneyPositionData;

    return-object p0
.end method

.method public final getPositionX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    return p0
.end method

.method public final getPositionY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    return p0
.end method

.method public final getProfileId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    return p0
.end method

.method public final getRank()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    return p0
.end method

.method public final getRefPackageName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->refPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public final getRestored()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    return p0
.end method

.method public final getScale()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->scale:F

    return p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    return p0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    return-object p0
.end method

.method public final getType()Lcom/honeyspace/sdk/database/field/ItemType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    if-nez v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_1
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    if-nez v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_2
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    const/16 v3, 0x1f

    invoke-static {v0, v1, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->icon:Landroid/graphics/Bitmap;

    if-nez v1, :cond_3

    move v1, v2

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconPackage:Ljava/lang/String;

    if-nez v1, :cond_4

    move v1, v2

    goto :goto_4

    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_4
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconResource:Ljava/lang/String;

    if-nez v1, :cond_5

    move v1, v2

    goto :goto_5

    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_5
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->options:I

    const/16 v3, 0x1f

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->color:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    invoke-static {v0, v1, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionData:Lcom/honeyspace/sdk/HoneyPositionData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyPositionData;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    invoke-static {v0, v1, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    invoke-static {v0, v1, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->alpha:F

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->scale:F

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->angle:F

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->refPackageName:Ljava/lang/String;

    if-nez v1, :cond_6

    goto :goto_6

    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_6
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->extendStyle:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setAlpha(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->alpha:F

    return-void
.end method

.method public final setAngle(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->angle:F

    return-void
.end method

.method public final setAppWidgetId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->appWidgetId:I

    return-void
.end method

.method public final setColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->color:I

    return-void
.end method

.method public final setComponent(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    return-void
.end method

.method public final setContainerId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    return-void
.end method

.method public final setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    return-void
.end method

.method public final setExtendStyle(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->extendStyle:I

    return-void
.end method

.method public final setHidden(Lcom/honeyspace/sdk/database/field/HiddenType;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    return-void
.end method

.method public final setIcon(Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->icon:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final setIconPackage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconPackage:Ljava/lang/String;

    return-void
.end method

.method public final setIconResource(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->iconResource:Ljava/lang/String;

    return-void
.end method

.method public final setIntent(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    return-void
.end method

.method public final setOptions(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->options:I

    return-void
.end method

.method public final setPosition(II)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    iput p2, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    return-void
.end method

.method public final setPositionData(Lcom/honeyspace/sdk/HoneyPositionData;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionData:Lcom/honeyspace/sdk/HoneyPositionData;

    return-void
.end method

.method public final setPositionX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    return-void
.end method

.method public final setPositionY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    return-void
.end method

.method public final setProfileId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    return-void
.end method

.method public final setRank(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    return-void
.end method

.method public final setRefPackageName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->refPackageName:Ljava/lang/String;

    return-void
.end method

.method public final setRestored(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    return-void
.end method

.method public final setScale(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->scale:F

    return-void
.end method

.method public final setSpan(II)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    iput p2, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    return-void
.end method

.method public final setSpanX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanX:I

    return-void
.end method

.method public final setSpanY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->spanY:I

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 15

    iget v0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->id:I

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->type:Lcom/honeyspace/sdk/database/field/ItemType;

    iget-object v3, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget v4, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->containerId:I

    iget v5, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionX:I

    iget v6, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->positionY:I

    iget v7, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->rank:I

    iget-object v8, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->component:Ljava/lang/String;

    iget v9, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->profileId:I

    iget-object v10, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->intent:Ljava/lang/String;

    iget v11, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->restored:I

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemData;->hidden:Lcom/honeyspace/sdk/database/field/HiddenType;

    const-string v12, "id="

    const-string v13, ", title="

    const-string v14, ", type="

    invoke-static {v12, v0, v13, v1, v14}, Li4/e;->l(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", containerType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", containerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", x="

    const-string v2, ", y="

    invoke-static {v0, v4, v1, v5, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v1, ", rank="

    const-string v2, ", component="

    invoke-static {v0, v6, v1, v7, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v1, ", profileId="

    const-string v2, ", intent="

    invoke-static {v0, v8, v1, v9, v2}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, ", restored="

    const-string v2, ", hidden="

    invoke-static {v0, v10, v1, v11, v2}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
