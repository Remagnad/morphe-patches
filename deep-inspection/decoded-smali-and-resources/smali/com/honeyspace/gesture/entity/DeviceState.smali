.class public final Lcom/honeyspace/gesture/entity/DeviceState;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/entity/DeviceState$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/entity/DeviceState$Companion;

.field private static final DEFAULT:Lcom/honeyspace/gesture/entity/DeviceState;


# instance fields
.field private displayCutout:Landroid/view/DisplayCutout;

.field private displayId:I

.field private displaySize:Landroid/graphics/Point;

.field private enableOverlayWindow:Z

.field private extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

.field private hint:Z

.field private isNavCanMove:Z

.field private isTablet:Z

.field private naviMode:Lcom/honeyspace/sdk/NaviMode;

.field private navigationBarHeight:I

.field private rotation:I

.field private transparentHint:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 20

    new-instance v0, Lcom/honeyspace/gesture/entity/DeviceState$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/entity/DeviceState$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/entity/DeviceState;->Companion:Lcom/honeyspace/gesture/entity/DeviceState$Companion;

    new-instance v0, Lcom/honeyspace/gesture/entity/DeviceState;

    sget-object v3, Lcom/honeyspace/sdk/NaviMode;->THREE_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    new-instance v9, Landroid/graphics/Point;

    const/4 v1, 0x0

    invoke-direct {v9, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v19, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    const/4 v14, -0x1

    const/4 v15, -0x1

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    const/16 v17, 0x0

    const/16 v18, -0x1

    move-object/from16 v13, v19

    move-object/from16 v16, v2

    invoke-direct/range {v13 .. v18}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;-><init>(IILandroid/graphics/Point;Landroid/view/DisplayCutout;I)V

    const/4 v14, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v14}, Lcom/honeyspace/gesture/entity/DeviceState;-><init>(Lcom/honeyspace/sdk/NaviMode;IZZIILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZLcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)V

    sput-object v0, Lcom/honeyspace/gesture/entity/DeviceState;->DEFAULT:Lcom/honeyspace/gesture/entity/DeviceState;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/sdk/NaviMode;IZZIILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZLcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)V
    .locals 1

    const-string v0, "naviMode"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displaySize"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extraDisplayInfo"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    iput p2, p0, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    iput-boolean p3, p0, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    iput-boolean p4, p0, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    iput p5, p0, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    iput p6, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    iput-object p7, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    iput-object p8, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    iput-boolean p9, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    iput-boolean p10, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    iput-object p11, p0, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    iput-boolean p12, p0, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    return-void
.end method

.method public static final synthetic access$getDEFAULT$cp()Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/entity/DeviceState;->DEFAULT:Lcom/honeyspace/gesture/entity/DeviceState;

    return-object v0
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/DeviceState;Lcom/honeyspace/sdk/NaviMode;IZZIILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZLcom/honeyspace/gesture/entity/ExtraDisplayInfo;ZILjava/lang/Object;)Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 13

    move-object v0, p0

    move/from16 v1, p13

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    goto :goto_1

    :cond_1
    move v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-boolean v4, v0, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-boolean v5, v0, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-boolean v10, v0, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget-boolean v11, v0, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget-object v12, v0, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    goto :goto_a

    :cond_a
    move-object/from16 v12, p11

    :goto_a
    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_b

    iget-boolean v1, v0, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    goto :goto_b

    :cond_b
    move/from16 v1, p12

    :goto_b
    move-object p1, v2

    move p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move-object/from16 p11, v12

    move/from16 p12, v1

    invoke-virtual/range {p0 .. p12}, Lcom/honeyspace/gesture/entity/DeviceState;->copy(Lcom/honeyspace/sdk/NaviMode;IZZIILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZLcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/NaviMode;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    return-object p0
.end method

.method public final component10()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    return p0
.end method

.method public final component11()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    return-object p0
.end method

.method public final component12()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    return p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    return p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    return p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    return p0
.end method

.method public final component7()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component8()Landroid/view/DisplayCutout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    return-object p0
.end method

.method public final component9()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    return p0
.end method

.method public final copy(Lcom/honeyspace/sdk/NaviMode;IZZIILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZLcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 14

    const-string v0, "naviMode"

    move-object v2, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displaySize"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extraDisplayInfo"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/gesture/entity/DeviceState;

    move-object v1, v0

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v13, p12

    invoke-direct/range {v1 .. v13}, Lcom/honeyspace/gesture/entity/DeviceState;-><init>(Lcom/honeyspace/sdk/NaviMode;IZZIILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZLcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/DeviceState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/DeviceState;

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    iget-boolean v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    iget-boolean v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    iget-boolean v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    iget-boolean v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    if-eq v1, v3, :cond_b

    return v2

    :cond_b
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    return v2

    :cond_c
    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    iget-boolean p1, p1, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    if-eq p0, p1, :cond_d

    return v2

    :cond_d
    return v0
.end method

.method public final getDisplayCutout()Landroid/view/DisplayCutout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    return-object p0
.end method

.method public final getDisplayId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    return p0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getEnableOverlayWindow()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    return p0
.end method

.method public final getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    return-object p0
.end method

.method public final getHint()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    return p0
.end method

.method public final getNaviMode()Lcom/honeyspace/sdk/NaviMode;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    return-object p0
.end method

.method public final getNavigationBarHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    return p0
.end method

.method public final getRotation()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    return p0
.end method

.method public final getTransparentHint()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    return p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    if-eqz v1, :cond_1

    move v1, v2

    :cond_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    const/16 v3, 0x1f

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/graphics/Point;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->hashCode()I

    move-result v0

    :goto_0
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    if-eqz v0, :cond_3

    move v0, v2

    :cond_3
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    if-eqz v0, :cond_4

    move v0, v2

    :cond_4
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    move v2, p0

    :goto_1
    add-int/2addr v0, v2

    return v0
.end method

.method public final isNavCanMove()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    return p0
.end method

.method public final isTablet()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    return p0
.end method

.method public final setDisplayCutout(Landroid/view/DisplayCutout;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    return-void
.end method

.method public final setDisplayId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    return-void
.end method

.method public final setDisplaySize(Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    return-void
.end method

.method public final setEnableOverlayWindow(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    return-void
.end method

.method public final setExtraDisplayInfo(Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    return-void
.end method

.method public final setHint(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    return-void
.end method

.method public final setNavCanMove(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    return-void
.end method

.method public final setNaviMode(Lcom/honeyspace/sdk/NaviMode;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    return-void
.end method

.method public final setNavigationBarHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    return-void
.end method

.method public final setRotation(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    return-void
.end method

.method public final setTablet(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    return-void
.end method

.method public final setTransparentHint(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 13

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    iget v1, p0, Lcom/honeyspace/gesture/entity/DeviceState;->navigationBarHeight:I

    iget-boolean v2, p0, Lcom/honeyspace/gesture/entity/DeviceState;->hint:Z

    iget-boolean v3, p0, Lcom/honeyspace/gesture/entity/DeviceState;->transparentHint:Z

    iget v4, p0, Lcom/honeyspace/gesture/entity/DeviceState;->rotation:I

    iget v5, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayId:I

    iget-object v6, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displaySize:Landroid/graphics/Point;

    iget-object v7, p0, Lcom/honeyspace/gesture/entity/DeviceState;->displayCutout:Landroid/view/DisplayCutout;

    iget-boolean v8, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isNavCanMove:Z

    iget-boolean v9, p0, Lcom/honeyspace/gesture/entity/DeviceState;->isTablet:Z

    iget-object v10, p0, Lcom/honeyspace/gesture/entity/DeviceState;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DeviceState;->enableOverlayWindow:Z

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "DeviceState(naviMode="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", navigationBarHeight="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", hint="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", transparentHint="

    const-string v1, ", rotation="

    invoke-static {v11, v2, v0, v3, v1}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v0, ", displayId="

    const-string v1, ", displaySize="

    invoke-static {v11, v4, v0, v5, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", displayCutout="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", isNavCanMove="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isTablet="

    const-string v1, ", extraDisplayInfo="

    invoke-static {v11, v8, v0, v9, v1}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", enableOverlayWindow="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v11, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
