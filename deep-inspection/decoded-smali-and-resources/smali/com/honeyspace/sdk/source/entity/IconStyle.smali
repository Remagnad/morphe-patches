.class public final Lcom/honeyspace/sdk/source/entity/IconStyle;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/IconStyle$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/entity/IconStyle$Companion;

.field public static final TEXT_ALIGN_HORIZONTAL:I = 0x1

.field public static final TEXT_ALIGN_VERTICAL:I


# instance fields
.field private adjustIconSize:Z

.field private applyThemeLabel:Z

.field private drawablePadding:I

.field private hideBadge:Z

.field private hideLabel:Z

.field private iconPadding:Landroid/graphics/Point;

.field private iconSize:I

.field private maxLine:I

.field private orientation:I

.field private shadowColor:I

.field private shadowDx:F

.field private shadowDy:F

.field private shadowRadius:F

.field private textColor:I

.field private textSize:F


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconStyle$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconStyle$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->Companion:Lcom/honeyspace/sdk/source/entity/IconStyle$Companion;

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

    invoke-direct/range {v0 .. v17}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(IZIIIIFZFFFILandroid/graphics/Point;ZZ)V
    .locals 3

    move-object v0, p0

    move-object/from16 v1, p13

    const-string v2, "iconPadding"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v2, p1

    .line 3
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    move v2, p2

    .line 4
    iput-boolean v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    move v2, p3

    .line 5
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    move v2, p4

    .line 6
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    move v2, p5

    .line 7
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    move v2, p6

    .line 8
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    move v2, p7

    .line 9
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    move v2, p8

    .line 10
    iput-boolean v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    move v2, p9

    .line 11
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    move v2, p10

    .line 12
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    move v2, p11

    .line 13
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    move v2, p12

    .line 14
    iput v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    .line 15
    iput-object v1, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    move/from16 v1, p14

    .line 16
    iput-boolean v1, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    move/from16 v1, p15

    .line 17
    iput-boolean v1, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    return-void
.end method

.method public synthetic constructor <init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V
    .locals 16

    move/from16 v0, p16

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const/16 v1, 0x64

    goto :goto_0

    :cond_0
    move/from16 v1, p1

    :goto_0
    and-int/lit8 v2, v0, 0x2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move/from16 v2, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    move v4, v3

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    const/4 v6, 0x1

    if-eqz v5, :cond_3

    move v5, v6

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v7, v0, 0x10

    if-eqz v7, :cond_4

    const/4 v7, -0x1

    goto :goto_4

    :cond_4
    move/from16 v7, p5

    :goto_4
    and-int/lit8 v8, v0, 0x20

    if-eqz v8, :cond_5

    move v8, v3

    goto :goto_5

    :cond_5
    move/from16 v8, p6

    :goto_5
    and-int/lit8 v9, v0, 0x40

    if-eqz v9, :cond_6

    const/high16 v9, 0x41500000    # 13.0f

    goto :goto_6

    :cond_6
    move/from16 v9, p7

    :goto_6
    and-int/lit16 v10, v0, 0x80

    if-eqz v10, :cond_7

    move v10, v3

    goto :goto_7

    :cond_7
    move/from16 v10, p8

    :goto_7
    and-int/lit16 v11, v0, 0x100

    const/4 v12, 0x0

    if-eqz v11, :cond_8

    move v11, v12

    goto :goto_8

    :cond_8
    move/from16 v11, p9

    :goto_8
    and-int/lit16 v13, v0, 0x200

    if-eqz v13, :cond_9

    move v13, v12

    goto :goto_9

    :cond_9
    move/from16 v13, p10

    :goto_9
    and-int/lit16 v14, v0, 0x400

    if-eqz v14, :cond_a

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v14, v0, 0x800

    if-eqz v14, :cond_b

    move v14, v3

    goto :goto_b

    :cond_b
    move/from16 v14, p12

    :goto_b
    and-int/lit16 v15, v0, 0x1000

    if-eqz v15, :cond_c

    .line 18
    new-instance v15, Landroid/graphics/Point;

    invoke-direct {v15, v3, v3}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_c

    :cond_c
    move-object/from16 v15, p13

    :goto_c
    and-int/lit16 v3, v0, 0x2000

    if-eqz v3, :cond_d

    goto :goto_d

    :cond_d
    move/from16 v6, p14

    :goto_d
    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    goto :goto_e

    :cond_e
    move/from16 v0, p15

    :goto_e
    move/from16 p1, v1

    move/from16 p2, v2

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v7

    move/from16 p6, v8

    move/from16 p7, v9

    move/from16 p8, v10

    move/from16 p9, v11

    move/from16 p10, v13

    move/from16 p11, v12

    move/from16 p12, v14

    move-object/from16 p13, v15

    move/from16 p14, v6

    move/from16 p15, v0

    .line 19
    invoke-direct/range {p0 .. p15}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZ)V

    return-void
.end method

.method public static synthetic applyHomeUpSetting$default(Lcom/honeyspace/sdk/source/entity/IconStyle;Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyHomeUpSetting(Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p16

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    goto :goto_0

    :cond_0
    move/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-boolean v3, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-boolean v9, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget v13, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    goto :goto_b

    :cond_b
    move/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-object v14, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    goto :goto_c

    :cond_c
    move-object/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget-boolean v15, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    goto :goto_d

    :cond_d
    move/from16 v15, p14

    :goto_d
    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_e

    iget-boolean v1, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    goto :goto_e

    :cond_e
    move/from16 v1, p15

    :goto_e
    move/from16 p1, v2

    move/from16 p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v13

    move-object/from16 p13, v14

    move/from16 p14, v15

    move/from16 p15, v1

    invoke-virtual/range {p0 .. p15}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy(IZIIIIFZFFFILandroid/graphics/Point;ZZ)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final applyHomeUpSetting(Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;Z)V
    .locals 2

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->getHideLabel()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->getShowHomeLabel()Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->getHideLabel()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->getShowAppsLabel()Z

    move-result p2

    if-nez p2, :cond_2

    :cond_1
    :goto_0
    move v0, v1

    :cond_2
    iput-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    int-to-float p2, p2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;->getSizeScale()F

    move-result p1

    mul-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    return-void
.end method

.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    return p0
.end method

.method public final component10()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    return p0
.end method

.method public final component11()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    return p0
.end method

.method public final component12()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    return p0
.end method

.method public final component13()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component14()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    return p0
.end method

.method public final component15()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    return p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    return p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    return p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    return p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    return p0
.end method

.method public final component7()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    return p0
.end method

.method public final component8()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    return p0
.end method

.method public final component9()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    return p0
.end method

.method public final copy(IZIIIIFZFFFILandroid/graphics/Point;ZZ)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 17

    const-string v0, "iconPadding"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v1, v0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v15, p14

    move/from16 v16, p15

    invoke-direct/range {v1 .. v16}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_8

    return v2

    :cond_8
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_b

    return v2

    :cond_b
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_c

    return v2

    :cond_c
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    if-eq v1, v3, :cond_d

    return v2

    :cond_d
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    return v2

    :cond_e
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    if-eq v1, v3, :cond_f

    return v2

    :cond_f
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    if-eq p0, p1, :cond_10

    return v2

    :cond_10
    return v0
.end method

.method public final getAdjustIconSize()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    return p0
.end method

.method public final getApplyThemeLabel()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    return p0
.end method

.method public final getDrawablePadding()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    return p0
.end method

.method public final getHideBadge()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    return p0
.end method

.method public final getHideLabel()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    return p0
.end method

.method public final getIconPadding()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getIconSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    return p0
.end method

.method public final getMaxLine()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    return p0
.end method

.method public final getOrientation()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    return p0
.end method

.method public final getShadowColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    return p0
.end method

.method public final getShadowDx()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    return p0
.end method

.method public final getShadowDy()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    return p0
.end method

.method public final getShadowRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    return p0
.end method

.method public final getTextColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    return p0
.end method

.method public final getTextSize()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    return p0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    const/16 v3, 0x1f

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    if-eqz v1, :cond_1

    move v1, v2

    :cond_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    const/16 v3, 0x1f

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    invoke-static {v1, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/graphics/Point;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    if-eqz v0, :cond_2

    move v0, v2

    :cond_2
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    move v2, p0

    :goto_0
    add-int/2addr v1, v2

    return v1
.end method

.method public final setAdjustIconSize(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    return-void
.end method

.method public final setApplyThemeLabel(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    return-void
.end method

.method public final setDrawablePadding(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    return-void
.end method

.method public final setHideBadge(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    return-void
.end method

.method public final setHideLabel(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    return-void
.end method

.method public final setIconPadding(Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    return-void
.end method

.method public final setIconSize(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    return-void
.end method

.method public final setMaxLine(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    return-void
.end method

.method public final setOrientation(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    return-void
.end method

.method public final setShadowColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    return-void
.end method

.method public final setShadowDx(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    return-void
.end method

.method public final setShadowDy(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    return-void
.end method

.method public final setShadowRadius(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    return-void
.end method

.method public final setTextColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    return-void
.end method

.method public final setTextSize(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    iget v1, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconSize:I

    iget-boolean v2, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideLabel:Z

    iget v3, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->orientation:I

    iget v4, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->maxLine:I

    iget v5, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textColor:I

    iget v6, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->drawablePadding:I

    iget v7, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->textSize:F

    iget-boolean v8, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->hideBadge:Z

    iget v9, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowRadius:F

    iget v10, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDx:F

    iget v11, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowDy:F

    iget v12, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->shadowColor:I

    iget-object v13, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->iconPadding:Landroid/graphics/Point;

    iget-boolean v14, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->adjustIconSize:Z

    iget-boolean v0, v0, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyThemeLabel:Z

    new-instance v15, Ljava/lang/StringBuilder;

    move/from16 p0, v0

    const-string v0, "IconStyle(iconSize="

    invoke-direct {v15, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", hideLabel="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", orientation="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", maxLine="

    const-string v1, ", textColor="

    invoke-static {v15, v3, v0, v4, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, ", drawablePadding="

    const-string v1, ", textSize="

    invoke-static {v15, v5, v0, v6, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", hideBadge="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", shadowRadius="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", shadowDx="

    const-string v1, ", shadowDy="

    invoke-static {v15, v9, v0, v10, v1}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", shadowColor="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", iconPadding="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", adjustIconSize="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", applyThemeLabel="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    move/from16 v1, p0

    invoke-static {v15, v1, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
