.class public final Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private colorBackground:I

.field private final component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field private isSecuredContents:Z

.field private isSelected:Z

.field private item:Lcom/honeyspace/sdk/source/entity/IconItem;

.field private label:Ljava/lang/String;

.field private searchWord:Ljava/lang/String;

.field private taskId:I

.field private thumbnail:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZ)V
    .locals 1

    const-string v0, "component"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchWord"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    .line 3
    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    .line 4
    iput p3, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    .line 5
    iput-object p4, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    .line 6
    iput-object p5, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    .line 7
    iput-object p6, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    .line 8
    iput p7, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    .line 9
    iput-boolean p8, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    .line 10
    iput-boolean p9, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZILkotlin/jvm/internal/f;)V
    .locals 13

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v4, v2

    goto :goto_0

    :cond_0
    move-object v4, p1

    :goto_0
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_1

    const/4 v1, -0x1

    move v6, v1

    goto :goto_1

    :cond_1
    move/from16 v6, p3

    :goto_1
    and-int/lit8 v1, v0, 0x8

    const-string v3, ""

    if-eqz v1, :cond_2

    move-object v7, v3

    goto :goto_2

    :cond_2
    move-object/from16 v7, p4

    :goto_2
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_3

    move-object v8, v3

    goto :goto_3

    :cond_3
    move-object/from16 v8, p5

    :goto_3
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_4

    move-object v9, v2

    goto :goto_4

    :cond_4
    move-object/from16 v9, p6

    :goto_4
    and-int/lit8 v1, v0, 0x40

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    move v10, v2

    goto :goto_5

    :cond_5
    move/from16 v10, p7

    :goto_5
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_6

    move v11, v2

    goto :goto_6

    :cond_6
    move/from16 v11, p8

    :goto_6
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_7

    move v12, v2

    goto :goto_7

    :cond_7
    move/from16 v12, p9

    :goto_7
    move-object v3, p0

    move-object v5, p2

    .line 11
    invoke-direct/range {v3 .. v12}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZILjava/lang/Object;)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;
    .locals 10

    move-object v0, p0

    move/from16 v1, p10

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    goto :goto_2

    :cond_2
    move v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-boolean v9, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_8

    iget-boolean v1, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    goto :goto_8

    :cond_8
    move/from16 v1, p9

    :goto_8
    move-object p1, v2

    move-object p2, v3

    move p3, v4

    move-object p4, v5

    move-object p5, v6

    move-object/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v1

    invoke-virtual/range {p0 .. p9}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->copy(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZ)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public final component2()Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-object p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    return p0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    return-object p0
.end method

.method public final component6()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final component7()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    return p0
.end method

.method public final component8()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    return p0
.end method

.method public final component9()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    return p0
.end method

.method public final copy(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZ)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;
    .locals 11

    .line 1
    const-string v0, "component"

    move-object v3, p2

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchWord"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    move-object v1, v0

    move-object v2, p1

    move v4, p3

    move-object v5, p4

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v1 .. v10}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZ)V

    return-object v0
.end method

.method public final copy(Ljava/lang/String;)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;
    .locals 13

    const-string v0, "searchWord"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v3, 0x0

    .line 10
    iget v4, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    .line 11
    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    .line 12
    iget-object v7, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    const/4 v8, 0x0

    .line 13
    iget-boolean v9, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    .line 14
    iget-boolean v10, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    const/16 v11, 0x42

    const/4 v12, 0x0

    move-object v1, p0

    move-object v6, p1

    .line 15
    invoke-static/range {v1 .. v12}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->copy$default(Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZILjava/lang/Object;)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    move-result-object p0

    return-object p0
.end method

.method public final copy(Z)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;
    .locals 12

    .line 2
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v2, 0x0

    .line 3
    iget v3, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    .line 4
    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    .line 5
    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    .line 6
    iget-object v6, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    const/4 v7, 0x0

    .line 7
    iget-boolean v8, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    const/16 v10, 0x42

    const/4 v11, 0x0

    move-object v0, p0

    move v9, p1

    .line 8
    invoke-static/range {v0 .. v11}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->copy$default(Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZILjava/lang/Object;)Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object v3, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v3, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    iget v3, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    iget v3, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    iget-boolean v3, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    iget-boolean p1, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    if-eq p0, p1, :cond_a

    return v2

    :cond_a
    return v0
.end method

.method public final getColorBackground()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    return p0
.end method

.method public final getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-object p0
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final getSearchWord()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskId()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    return p0
.end method

.method public final getThumbnail()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    const/16 v3, 0x1f

    invoke-static {v0, v2, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    const/16 v3, 0x1f

    invoke-static {v2, v0, v3}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    move v1, v2

    :cond_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    if-eqz p0, :cond_4

    goto :goto_3

    :cond_4
    move v2, p0

    :goto_3
    add-int/2addr v0, v2

    return v0
.end method

.method public final isSecuredContents()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    return p0
.end method

.method public final isSelected()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    return p0
.end method

.method public final isValid()Z
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Ljava/lang/CharSequence;

    :cond_1
    if-eqz v1, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final setColorBackground(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    return-void
.end method

.method public final setItem(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-void
.end method

.method public final setLabel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    return-void
.end method

.method public final setSearchWord(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    return-void
.end method

.method public final setSecuredContents(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    return-void
.end method

.method public final setSelected(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    return-void
.end method

.method public final setTaskId(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    return-void
.end method

.method public final setThumbnail(Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->component:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget v2, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->taskId:I

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->label:Ljava/lang/String;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->searchWord:Ljava/lang/String;

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->thumbnail:Landroid/graphics/Bitmap;

    iget v6, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->colorBackground:I

    iget-boolean v7, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSecuredContents:Z

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isSelected:Z

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "FromRecentItem(item="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", component="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", taskId="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", label="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", searchWord="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", thumbnail="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", colorBackground="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isSecuredContents="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isSelected="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v8, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
