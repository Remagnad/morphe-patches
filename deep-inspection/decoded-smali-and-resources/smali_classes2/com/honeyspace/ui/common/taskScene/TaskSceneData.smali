.class public final Lcom/honeyspace/ui/common/taskScene/TaskSceneData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final appLocked:Z

.field private final appearance:I

.field private final insets:Landroid/graphics/Rect;

.field private final isRealSnapshot:Z

.field private final isTranslucent:Z

.field private final letterboxInsets:Landroid/graphics/Rect;

.field private final orientation:I

.field private final reducedResolution:Z

.field private final rotation:I

.field private final scale:F

.field private final snapshotId:J

.field private final thumbnail:Landroid/graphics/Bitmap;

.field private final windowingMode:I


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;IILandroid/graphics/Rect;Landroid/graphics/Rect;ZZZIIFJZ)V
    .locals 1

    const-string v0, "insets"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "letterboxInsets"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->thumbnail:Landroid/graphics/Bitmap;

    .line 3
    iput p2, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->orientation:I

    .line 4
    iput p3, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->rotation:I

    .line 5
    iput-object p4, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->insets:Landroid/graphics/Rect;

    .line 6
    iput-object p5, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->letterboxInsets:Landroid/graphics/Rect;

    .line 7
    iput-boolean p6, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->reducedResolution:Z

    .line 8
    iput-boolean p7, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isRealSnapshot:Z

    .line 9
    iput-boolean p8, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isTranslucent:Z

    .line 10
    iput p9, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->windowingMode:I

    .line 11
    iput p10, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appearance:I

    .line 12
    iput p11, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->scale:F

    .line 13
    iput-wide p12, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->snapshotId:J

    .line 14
    iput-boolean p14, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appLocked:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/systemui/shared/recents/model/ThumbnailData;)V
    .locals 17

    move-object/from16 v0, p1

    const-string v1, "thumbnailData"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    iget-object v3, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    .line 16
    iget v4, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->orientation:I

    .line 17
    iget v5, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->rotation:I

    .line 18
    iget-object v6, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->insets:Landroid/graphics/Rect;

    const-string v1, "thumbnailData.insets"

    invoke-static {v6, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    iget-object v7, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->letterboxInsets:Landroid/graphics/Rect;

    const-string v1, "thumbnailData.letterboxInsets"

    invoke-static {v7, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    iget-boolean v8, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->reducedResolution:Z

    .line 21
    iget-boolean v9, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->isRealSnapshot:Z

    .line 22
    iget-boolean v10, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->isTranslucent:Z

    .line 23
    iget v11, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->windowingMode:I

    .line 24
    iget v12, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->appearance:I

    .line 25
    iget v13, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->scale:F

    .line 26
    iget-wide v14, v0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->snapshotId:J

    const/16 v16, 0x0

    move-object/from16 v2, p0

    .line 27
    invoke-direct/range {v2 .. v16}, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;-><init>(Landroid/graphics/Bitmap;IILandroid/graphics/Rect;Landroid/graphics/Rect;ZZZIIFJZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/taskScene/TaskSceneData;Landroid/graphics/Bitmap;IILandroid/graphics/Rect;Landroid/graphics/Rect;ZZZIIFJZILjava/lang/Object;)Lcom/honeyspace/ui/common/taskScene/TaskSceneData;
    .locals 15

    move-object v0, p0

    move/from16 v1, p15

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->thumbnail:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->orientation:I

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->rotation:I

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->insets:Landroid/graphics/Rect;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->letterboxInsets:Landroid/graphics/Rect;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-boolean v7, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->reducedResolution:Z

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-boolean v8, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isRealSnapshot:Z

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-boolean v9, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isTranslucent:Z

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->windowingMode:I

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appearance:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->scale:F

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-wide v13, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->snapshotId:J

    goto :goto_b

    :cond_b
    move-wide/from16 v13, p12

    :goto_b
    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_c

    iget-boolean v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appLocked:Z

    goto :goto_c

    :cond_c
    move/from16 v1, p14

    :goto_c
    move-object/from16 p1, v2

    move/from16 p2, v3

    move/from16 p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move-wide/from16 p12, v13

    move/from16 p14, v1

    invoke-virtual/range {p0 .. p14}, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->copy(Landroid/graphics/Bitmap;IILandroid/graphics/Rect;Landroid/graphics/Rect;ZZZIIFJZ)Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->thumbnail:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final component10()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appearance:I

    return p0
.end method

.method public final component11()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->scale:F

    return p0
.end method

.method public final component12()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->snapshotId:J

    return-wide v0
.end method

.method public final component13()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appLocked:Z

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->orientation:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->rotation:I

    return p0
.end method

.method public final component4()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->insets:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final component5()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->letterboxInsets:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final component6()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->reducedResolution:Z

    return p0
.end method

.method public final component7()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isRealSnapshot:Z

    return p0
.end method

.method public final component8()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isTranslucent:Z

    return p0
.end method

.method public final component9()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->windowingMode:I

    return p0
.end method

.method public final copy(Landroid/graphics/Bitmap;IILandroid/graphics/Rect;Landroid/graphics/Rect;ZZZIIFJZ)Lcom/honeyspace/ui/common/taskScene/TaskSceneData;
    .locals 16

    const-string v0, "insets"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "letterboxInsets"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    move-object v1, v0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-wide/from16 v13, p12

    move/from16 v15, p14

    invoke-direct/range {v1 .. v15}, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;-><init>(Landroid/graphics/Bitmap;IILandroid/graphics/Rect;Landroid/graphics/Rect;ZZZIIFJZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->thumbnail:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->thumbnail:Landroid/graphics/Bitmap;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->orientation:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->orientation:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->rotation:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->rotation:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->insets:Landroid/graphics/Rect;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->insets:Landroid/graphics/Rect;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->letterboxInsets:Landroid/graphics/Rect;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->letterboxInsets:Landroid/graphics/Rect;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->reducedResolution:Z

    iget-boolean v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->reducedResolution:Z

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isRealSnapshot:Z

    iget-boolean v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isRealSnapshot:Z

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isTranslucent:Z

    iget-boolean v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isTranslucent:Z

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->windowingMode:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->windowingMode:I

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appearance:I

    iget v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appearance:I

    if-eq v1, v3, :cond_b

    return v2

    :cond_b
    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->scale:F

    iget v3, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->scale:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_c

    return v2

    :cond_c
    iget-wide v3, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->snapshotId:J

    iget-wide v5, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->snapshotId:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_d

    return v2

    :cond_d
    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appLocked:Z

    iget-boolean p1, p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appLocked:Z

    if-eq p0, p1, :cond_e

    return v2

    :cond_e
    return v0
.end method

.method public final getAppLocked()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appLocked:Z

    return p0
.end method

.method public final getAppearance()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appearance:I

    return p0
.end method

.method public final getInsets()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->insets:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getLetterboxInsets()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->letterboxInsets:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getOrientation()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->orientation:I

    return p0
.end method

.method public final getReducedResolution()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->reducedResolution:Z

    return p0
.end method

.method public final getRotation()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->rotation:I

    return p0
.end method

.method public final getScale()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->scale:F

    return p0
.end method

.method public final getSnapshotId()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->snapshotId:J

    return-wide v0
.end method

.method public final getThumbnail()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->thumbnail:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getWindowingMode()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->windowingMode:I

    return p0
.end method

.method public hashCode()I
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->thumbnail:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->orientation:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->rotation:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->insets:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->letterboxInsets:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->reducedResolution:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    move v1, v2

    :cond_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isRealSnapshot:Z

    if-eqz v1, :cond_2

    move v1, v2

    :cond_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isTranslucent:Z

    if-eqz v1, :cond_3

    move v1, v2

    :cond_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->windowingMode:I

    const/16 v3, 0x1f

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appearance:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->scale:F

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget-wide v3, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->snapshotId:J

    const/16 v1, 0x1f

    invoke-static {v3, v4, v0, v1}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appLocked:Z

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    move v2, p0

    :goto_1
    add-int/2addr v0, v2

    return v0
.end method

.method public final isRealSnapshot()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isRealSnapshot:Z

    return p0
.end method

.method public final isTranslucent()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isTranslucent:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 15

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->thumbnail:Landroid/graphics/Bitmap;

    iget v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->orientation:I

    iget v2, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->rotation:I

    iget-object v3, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->insets:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->letterboxInsets:Landroid/graphics/Rect;

    iget-boolean v5, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->reducedResolution:Z

    iget-boolean v6, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isRealSnapshot:Z

    iget-boolean v7, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->isTranslucent:Z

    iget v8, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->windowingMode:I

    iget v9, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appearance:I

    iget v10, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->scale:F

    iget-wide v11, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->snapshotId:J

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneData;->appLocked:Z

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "TaskSceneData(thumbnail="

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", orientation="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", rotation="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", insets="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", letterboxInsets="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", reducedResolution="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isRealSnapshot="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isTranslucent="

    const-string v1, ", windowingMode="

    invoke-static {v13, v6, v0, v7, v1}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v0, ", appearance="

    const-string v1, ", scale="

    invoke-static {v13, v8, v0, v9, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", snapshotId="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", appLocked="

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v13, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
