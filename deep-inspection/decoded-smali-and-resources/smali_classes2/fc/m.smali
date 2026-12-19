.class public final Lfc/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/graphics/Point;

.field public final c:Landroid/graphics/Point;

.field public final d:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public final e:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final f:Z

.field public final g:Z

.field public final h:Lfc/l;

.field public i:Lcom/honeyspace/sdk/source/entity/IconStyle;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/graphics/Point;Landroid/graphics/Point;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;ZLcom/honeyspace/sdk/source/DeviceStatusSource;ZZ)V
    .locals 6

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "combinedDexInfo"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfc/m;->a:Landroid/content/Context;

    iput-object p3, p0, Lfc/m;->b:Landroid/graphics/Point;

    iput-object p4, p0, Lfc/m;->c:Landroid/graphics/Point;

    iput-object p5, p0, Lfc/m;->d:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object p7, p0, Lfc/m;->e:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-boolean p8, p0, Lfc/m;->f:Z

    iput-boolean p9, p0, Lfc/m;->g:Z

    new-instance p3, Lr9/b;

    const/16 p4, 0x1d

    invoke-direct {p3, p4, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p3

    sget-object p4, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p9

    if-eqz p9, :cond_0

    new-instance p4, Lfc/n;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    move-object v2, p3

    check-cast v2, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p5}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDexSpace()Z

    move-result v5

    move-object v0, p4

    move-object v1, p1

    move v3, p2

    move v4, p6

    invoke-direct/range {v0 .. v5}, Lfc/n;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;IZZ)V

    goto :goto_0

    :cond_0
    invoke-virtual {p4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p5

    if-eqz p5, :cond_2

    if-nez p6, :cond_1

    invoke-interface {p7, p8}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isMainState(Z)Z

    move-result p5

    if-eqz p5, :cond_2

    :cond_1
    new-instance p4, Lfc/b;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-direct {p4, p1, p3, p6}, Lfc/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V

    goto :goto_0

    :cond_2
    invoke-virtual {p4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p4

    if-eqz p4, :cond_3

    invoke-interface {p7, p8}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result p4

    if-eqz p4, :cond_3

    new-instance p4, Lfc/a;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 p5, 0x0

    invoke-direct {p4, p1, p3, p5}, Lfc/a;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    goto :goto_0

    :cond_3
    new-instance p4, Lfc/a;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 p5, 0x1

    invoke-direct {p4, p1, p3, p5}, Lfc/a;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    :goto_0
    iput-object p4, p0, Lfc/m;->h:Lfc/l;

    new-instance p1, Landroid/graphics/Point;

    invoke-virtual {p0}, Lfc/m;->b()Landroid/graphics/Point;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Point;->x:I

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0}, Lfc/m;->b()Landroid/graphics/Point;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Point;->y:I

    invoke-direct {p1, p2, p3}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p0, p1}, Lfc/m;->a(Landroid/graphics/Point;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    iput-object p1, p0, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Point;)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 7

    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lfc/m;->b()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p0}, Lfc/m;->b()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    iget-object v1, p0, Lfc/m;->d:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDexSpace()Z

    move-result v2

    const/4 v3, 0x0

    iget-object v4, p0, Lfc/m;->a:Landroid/content/Context;

    if-eqz v2, :cond_0

    new-instance p1, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;

    invoke-direct {p1, v4}, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v3}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    goto/16 :goto_1

    :cond_0
    sget-object v2, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    new-instance p1, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    invoke-direct {p1, v4}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v3}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1, v6}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setHideLabel(Z)V

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFlipModel()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance p1, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;

    invoke-direct {p1, v4}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v3}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lfc/m;->e:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-boolean v2, p0, Lfc/m;->f:Z

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance p1, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;

    invoke-direct {p1, v4}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v3}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    goto :goto_0

    :cond_3
    iget-boolean v1, p0, Lfc/m;->g:Z

    if-eqz v1, :cond_4

    new-instance v0, Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lfc/m;->b()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0}, Lfc/m;->b()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-direct {v0, p1, v1}, Landroid/graphics/Point;-><init>(II)V

    new-instance p1, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;

    invoke-direct {p1, v4}, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v3}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    goto :goto_0

    :cond_4
    new-instance p1, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;

    invoke-direct {p1, v4}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v3}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    goto :goto_0

    :cond_5
    new-instance p1, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;

    invoke-direct {p1, v4}, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0, v3}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    :goto_0
    invoke-virtual {p1, v6}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setApplyThemeLabel(Z)V

    :cond_6
    :goto_1
    new-instance v0, Landroid/graphics/Point;

    iget-object p0, p0, Lfc/m;->h:Lfc/l;

    iget-object v1, p0, Lfc/l;->g:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object p0, p0, Lfc/l;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconPadding(Landroid/graphics/Point;)V

    return-object p1
.end method

.method public final b()Landroid/graphics/Point;
    .locals 2

    iget-boolean v0, p0, Lfc/m;->g:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lfc/m;->e:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-boolean v1, p0, Lfc/m;->f:Z

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lfc/m;->b:Landroid/graphics/Point;

    goto :goto_1

    :cond_1
    :goto_0
    iget-object p0, p0, Lfc/m;->c:Landroid/graphics/Point;

    :goto_1
    return-object p0
.end method
