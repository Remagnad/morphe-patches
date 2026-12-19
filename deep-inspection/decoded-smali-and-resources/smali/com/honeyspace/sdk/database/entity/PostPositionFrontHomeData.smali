.class public final Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData$Companion;

.field public static final ITEM_TYPE_APP:I = 0x0

.field public static final ITEM_TYPE_SHORTCUT:I = 0x2

.field public static final ITEM_TYPE_WIDGET:I = 0x1


# instance fields
.field private cellX:I

.field private cellY:I

.field private final componentName:Ljava/lang/String;

.field private final folderName:Ljava/lang/String;

.field private isNewPageNeeded:Z

.field private final isPreloadedFolder:Z

.field private final isReplaceable:Z

.field private final itemType:I

.field private pageIndex:I

.field private resultState:Z

.field private shortcutIcon:[B

.field private shortcutTitle:Ljava/lang/String;

.field private spanX:I

.field private spanY:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->Companion:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZ)V
    .locals 1

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->componentName:Ljava/lang/String;

    .line 3
    iput p2, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->itemType:I

    .line 4
    iput-boolean p3, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder:Z

    .line 5
    iput-object p4, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->folderName:Ljava/lang/String;

    .line 6
    iput-boolean p5, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    .line 7
    iput-boolean p6, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable:Z

    .line 8
    iput p7, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    .line 9
    iput p8, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    .line 10
    iput p9, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    .line 11
    iput p10, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    .line 12
    iput p11, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    .line 13
    iput-object p12, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    .line 14
    iput-object p13, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    .line 15
    iput-boolean p14, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V
    .locals 18

    move/from16 v0, p15

    and-int/lit8 v1, v0, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move v6, v2

    goto :goto_0

    :cond_0
    move/from16 v6, p3

    :goto_0
    and-int/lit8 v1, v0, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    move-object v7, v3

    goto :goto_1

    :cond_1
    move-object/from16 v7, p4

    :goto_1
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_2

    move v8, v2

    goto :goto_2

    :cond_2
    move/from16 v8, p5

    :goto_2
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_3

    move v9, v2

    goto :goto_3

    :cond_3
    move/from16 v9, p6

    :goto_3
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_4

    move v11, v2

    goto :goto_4

    :cond_4
    move/from16 v11, p8

    :goto_4
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_5

    move v12, v2

    goto :goto_5

    :cond_5
    move/from16 v12, p9

    :goto_5
    and-int/lit16 v1, v0, 0x200

    const/4 v4, -0x1

    if-eqz v1, :cond_6

    move v13, v4

    goto :goto_6

    :cond_6
    move/from16 v13, p10

    :goto_6
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_7

    move v14, v4

    goto :goto_7

    :cond_7
    move/from16 v14, p11

    :goto_7
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_8

    move-object v15, v3

    goto :goto_8

    :cond_8
    move-object/from16 v15, p12

    :goto_8
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_9

    move-object/from16 v16, v3

    goto :goto_9

    :cond_9
    move-object/from16 v16, p13

    :goto_9
    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_a

    move/from16 v17, v2

    goto :goto_a

    :cond_a
    move/from16 v17, p14

    :goto_a
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move/from16 v10, p7

    .line 16
    invoke-direct/range {v3 .. v17}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILjava/lang/Object;)Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;
    .locals 15

    move-object v0, p0

    move/from16 v1, p15

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->componentName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->itemType:I

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-boolean v4, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder:Z

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->folderName:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-boolean v6, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-boolean v7, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable:Z

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-object v14, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    goto :goto_c

    :cond_c
    move-object/from16 v14, p13

    :goto_c
    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_d

    iget-boolean v1, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    goto :goto_d

    :cond_d
    move/from16 v1, p14

    :goto_d
    move-object/from16 p1, v2

    move/from16 p2, v3

    move/from16 p3, v4

    move-object/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move/from16 p14, v1

    invoke-virtual/range {p0 .. p14}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->copy(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZ)Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->componentName:Ljava/lang/String;

    return-object p0
.end method

.method public final component10()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    return p0
.end method

.method public final component11()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    return p0
.end method

.method public final component12()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    return-object p0
.end method

.method public final component13()[B
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    return-object p0
.end method

.method public final component14()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->itemType:I

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder:Z

    return p0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->folderName:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    return p0
.end method

.method public final component6()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable:Z

    return p0
.end method

.method public final component7()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    return p0
.end method

.method public final component8()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    return p0
.end method

.method public final component9()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    return p0
.end method

.method public final copy(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZ)Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;
    .locals 16

    const-string v0, "componentName"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    move-object v1, v0

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move/from16 v15, p14

    invoke-direct/range {v1 .. v15}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->componentName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->componentName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->itemType:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->itemType:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->folderName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->folderName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable:Z

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    if-eq v1, v3, :cond_b

    return v2

    :cond_b
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    if-eq v1, v3, :cond_c

    return v2

    :cond_c
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v2

    :cond_d
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    return v2

    :cond_e
    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    if-eq p0, p1, :cond_f

    return v2

    :cond_f
    return v0
.end method

.method public final getCellX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    return p0
.end method

.method public final getCellY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    return p0
.end method

.method public final getComponentName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->componentName:Ljava/lang/String;

    return-object p0
.end method

.method public final getFolderName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->folderName:Ljava/lang/String;

    return-object p0
.end method

.method public final getItemType()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->itemType:I

    return p0
.end method

.method public final getPageIndex()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    return p0
.end method

.method public final getResultState()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    return p0
.end method

.method public final getShortcutIcon()[B
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    return-object p0
.end method

.method public final getShortcutTitle()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    return-object p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    return p0
.end method

.method public hashCode()I
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->componentName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->itemType:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->folderName:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    if-eqz v1, :cond_2

    move v1, v2

    :cond_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable:Z

    if-eqz v1, :cond_3

    move v1, v2

    :cond_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    const/16 v4, 0x1f

    invoke-static {v1, v0, v4}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    invoke-static {v1, v0, v4}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    invoke-static {v1, v0, v4}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    invoke-static {v1, v0, v4}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    invoke-static {v1, v0, v4}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    if-nez v1, :cond_4

    move v1, v3

    goto :goto_1

    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v3

    :goto_2
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    if-eqz p0, :cond_6

    goto :goto_3

    :cond_6
    move v2, p0

    :goto_3
    add-int/2addr v0, v2

    return v0
.end method

.method public final isNewPageNeeded()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    return p0
.end method

.method public final isPreloadedFolder()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder:Z

    return p0
.end method

.method public final isReplaceable()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable:Z

    return p0
.end method

.method public final setCellX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    return-void
.end method

.method public final setCellY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    return-void
.end method

.method public final setNewPageNeeded(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    return-void
.end method

.method public final setPageIndex(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    return-void
.end method

.method public final setResultState(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    return-void
.end method

.method public final setShortcutIcon([B)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    return-void
.end method

.method public final setShortcutTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    return-void
.end method

.method public final setSpanX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    return-void
.end method

.method public final setSpanY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->componentName:Ljava/lang/String;

    iget v2, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->itemType:I

    iget-boolean v3, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isPreloadedFolder:Z

    iget-object v4, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->folderName:Ljava/lang/String;

    iget-boolean v5, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isNewPageNeeded:Z

    iget-boolean v6, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->isReplaceable:Z

    iget v7, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->pageIndex:I

    iget v8, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellX:I

    iget v9, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->cellY:I

    iget v10, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanX:I

    iget v11, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->spanY:I

    iget-object v12, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutTitle:Ljava/lang/String;

    iget-object v13, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->shortcutIcon:[B

    invoke-static {v13}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v13

    iget-boolean v0, v0, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->resultState:Z

    const-string v14, "PostPositionFrontHomeData(componentName="

    const-string v15, ", itemType="

    move/from16 p0, v0

    const-string v0, ", isPreloadedFolder="

    invoke-static {v14, v1, v15, v2, v0}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", folderName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isNewPageNeeded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isReplaceable="

    const-string v2, ", pageIndex="

    invoke-static {v0, v5, v1, v6, v2}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v1, ", cellX="

    const-string v2, ", cellY="

    invoke-static {v0, v7, v1, v8, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v1, ", spanX="

    const-string v2, ", spanY="

    invoke-static {v0, v9, v1, v10, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", shortcutTitle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", shortcutIcon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", resultState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
