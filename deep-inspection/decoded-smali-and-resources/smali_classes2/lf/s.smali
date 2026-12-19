.class public final Llf/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/common/di/HoneySpaceType;

.field public final i:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final j:Ljava/lang/String;

.field public final k:Lmm/j;

.field public l:Landroid/graphics/Point;

.field public final m:Llf/r;

.field public final n:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final o:Lkotlinx/coroutines/flow/StateFlow;

.field public p:Lcom/honeyspace/sdk/source/entity/IconStyle;

.field public q:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceType;IILcom/honeyspace/common/utils/CoverSyncHelper;ZLcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llf/s;->e:Landroid/content/Context;

    iput-object p2, p0, Llf/s;->h:Lcom/honeyspace/common/di/HoneySpaceType;

    iput-object p5, p0, Llf/s;->i:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const-string v0, "WorkspaceLayoutStyle"

    iput-object v0, p0, Llf/s;->j:Ljava/lang/String;

    new-instance v0, Lgf/a;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Llf/s;->k:Lmm/j;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, p3, p4}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Llf/s;->l:Landroid/graphics/Point;

    sget-object p3, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    if-ne p2, p3, :cond_0

    new-instance p2, Llf/c;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Llf/c;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-virtual {p5}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, Llf/k;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Llf/k;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Llf/h;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Llf/h;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_2
    new-instance p2, Llf/f;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Llf/f;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p2

    if-eqz p2, :cond_5

    if-eqz p6, :cond_4

    new-instance p2, Llf/u;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3, p7}, Llf/u;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    goto :goto_0

    :cond_4
    new-instance p2, Llf/z;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Llf/z;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_5
    new-instance p2, Llf/w;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Llf/w;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    :goto_0
    iput-object p2, p0, Llf/s;->m:Llf/r;

    invoke-virtual {p0}, Llf/s;->a()Llf/b;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Llf/s;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    invoke-virtual {p0}, Llf/s;->b()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    iput-object p1, p0, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method


# virtual methods
.method public final a()Llf/b;
    .locals 5

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    iget-object v4, p0, Llf/s;->e:Landroid/content/Context;

    if-eqz v1, :cond_2

    iget-object v0, p0, Llf/s;->i:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v4}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Llf/i;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    iget-object p0, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-direct {v0, v4, v1, p0}, Llf/i;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Point;)V

    goto :goto_0

    :cond_0
    invoke-static {v4}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Llf/d;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    iget-object p0, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-direct {v0, v4, v1, p0, v2}, Llf/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Point;I)V

    goto :goto_0

    :cond_1
    new-instance v0, Llf/d;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    iget-object p0, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-direct {v0, v4, v1, p0, v3}, Llf/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Point;I)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Llf/v;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    iget-object p0, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-direct {v0, v4, v1, p0, v2}, Llf/v;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Point;I)V

    goto :goto_0

    :cond_3
    new-instance v0, Llf/v;

    invoke-virtual {p0}, Llf/s;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    iget-object p0, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-direct {v0, v4, v1, p0, v3}, Llf/v;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Point;I)V

    :goto_0
    return-object v0
.end method

.method public final b()Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 6

    iget-object v0, p0, Llf/s;->h:Lcom/honeyspace/common/di/HoneySpaceType;

    sget-object v1, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    const/4 v2, 0x0

    iget-object v3, p0, Llf/s;->e:Landroid/content/Context;

    if-ne v0, v1, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;

    invoke-direct {v0, v3}, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    goto/16 :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    invoke-direct {v0, v3}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFlipModel()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;

    invoke-direct {v0, v3}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Llf/s;->i:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {v3}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;

    invoke-direct {v0, v3}, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/graphics/Point;

    iget-object v3, p0, Llf/s;->l:Landroid/graphics/Point;

    iget v4, v3, Landroid/graphics/Point;->x:I

    mul-int/lit8 v4, v4, 0x2

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-direct {v1, v4, v3}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    goto :goto_0

    :cond_3
    invoke-static {v3}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;

    invoke-direct {v0, v3}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    goto :goto_0

    :cond_4
    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;

    invoke-direct {v0, v3}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    goto :goto_0

    :cond_5
    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;

    invoke-direct {v0, v3}, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Llf/s;->l:Landroid/graphics/Point;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    :goto_0
    new-instance v1, Landroid/graphics/Point;

    iget-object v2, p0, Llf/s;->m:Llf/r;

    invoke-virtual {v2}, Llf/r;->l()I

    move-result v3

    iget-object v4, p0, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Llf/b;

    invoke-virtual {v5}, Llf/b;->a()I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {v2}, Llf/r;->m()I

    move-result v2

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/b;

    invoke-virtual {v3}, Llf/b;->b()I

    move-result v3

    add-int/2addr v3, v2

    invoke-direct {v1, v5, v3}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconPadding(Landroid/graphics/Point;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setApplyThemeLabel(Z)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Llf/s;->q:Ljava/lang/Integer;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "iconSize: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0
.end method

.method public final c()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Llf/s;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llf/s;->j:Ljava/lang/String;

    return-object p0
.end method
