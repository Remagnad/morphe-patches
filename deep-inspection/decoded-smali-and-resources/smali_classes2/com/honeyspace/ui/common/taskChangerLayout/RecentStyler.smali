.class public final Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final displayStyleRepository:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

.field private final gesture:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;",
            ">;"
        }
    .end annotation
.end field

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final gridStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

.field private final honeySpaceUtility:Lcom/honeyspace/common/utils/HoneySpaceUtility;

.field private final immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final listStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

.field private final portDisplayStyle:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;",
            ">;"
        }
    .end annotation
.end field

.field private final recent:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;",
            ">;"
        }
    .end annotation
.end field

.field private final slimStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

.field private final stackStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

.field private final tag:Ljava/lang/String;

.field private final taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

.field private final verticalStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/common/utils/HoneySpaceUtility;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 40
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    const-string v11, "listStyle"

    invoke-static {v1, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "gridStyle"

    invoke-static {v2, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "stackStyle"

    invoke-static {v3, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "verticalStyle"

    invoke-static {v4, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "slimStyle"

    invoke-static {v5, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "honeySpaceUtility"

    invoke-static {v6, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "globalSettingsDataSource"

    invoke-static {v7, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "immediateDispatcher"

    invoke-static {v8, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "taskChangerRepository"

    invoke-static {v9, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "displayStyleRepository"

    invoke-static {v10, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "applicationScope"

    move-object/from16 v12, p11

    invoke-static {v12, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->listStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iput-object v2, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->gridStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iput-object v3, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->stackStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iput-object v4, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->verticalStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iput-object v5, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->slimStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iput-object v6, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->honeySpaceUtility:Lcom/honeyspace/common/utils/HoneySpaceUtility;

    iput-object v7, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v8, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v9, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iput-object v10, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->displayStyleRepository:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    const-string v1, "RecentStyler"

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->tag:Ljava/lang/String;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-object v13, v1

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

    const v38, 0xffffff

    const/16 v39, 0x0

    invoke-direct/range {v13 .. v39}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;FILkotlin/jvm/internal/f;)V

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->recent:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-object v13, v1

    invoke-direct/range {v13 .. v39}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;FILkotlin/jvm/internal/f;)V

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->gesture:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-direct {v1, v3, v3, v2, v3}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;-><init>(Landroid/graphics/Rect;Landroid/graphics/Insets;ILkotlin/jvm/internal/f;)V

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->portDisplayStyle:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1;

    invoke-direct {v4, v0, v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    move-object/from16 p0, p11

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, v4

    move/from16 p4, v0

    move-object/from16 p5, v3

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getDisplayStyleRepository$p(Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;)Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->displayStyleRepository:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    return-object p0
.end method

.method public static final synthetic access$getRecentStyleData(Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Landroid/content/Context;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecentStyleData(Landroid/content/Context;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$isPort(Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Landroid/graphics/Rect;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->isPort(Landroid/graphics/Rect;)Z

    move-result p0

    return p0
.end method

.method private final getBottomTaskCount(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)I
    .locals 0

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getBottomTaskCount()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private final getCircularListGap(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;)I
    .locals 0

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getCircularListGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private final getCurveEffectScale(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)F
    .locals 0

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getCurveEffect()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    return p0
.end method

.method private final getDeviceRadius(Landroid/content/Context;)F
    .locals 0

    invoke-static {p1}, Lcom/android/systemui/shared/system/QuickStepContract;->getWindowCornerRadius(Landroid/content/Context;)F

    move-result p0

    return p0
.end method

.method private final getDisplayType(Landroid/content/Context;)I
    .locals 1

    sget-object p0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isUnFolded(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isUnFolded(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x2

    goto :goto_0

    :cond_2
    const/4 p0, 0x3

    :goto_0
    return p0
.end method

.method private final getGridExtraLowGap(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)F
    .locals 0

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getGridExtraLowGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    return p0
.end method

.method private final getIconGravity(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Z)I
    .locals 0

    invoke-interface {p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getIconGravity(Z)I

    move-result p0

    return p0
.end method

.method private final getIconSize(Landroid/content/Context;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;ZZZ)I
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;->Companion:Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;

    invoke-virtual {v0, p1, p4, p5, p6}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;->getLayoutInfo(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;ZZ)Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;

    move-result-object p4

    invoke-virtual {p4}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getIconStyleInfo()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p4

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p4

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    const-string p6, "context.resources"

    invoke-static {p5, p6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSideIconRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result v0

    invoke-direct {p0, p5, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p5

    invoke-static {p5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p5

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p7, p5, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Number;

    invoke-virtual {p5}, Ljava/lang/Number;->floatValue()F

    move-result p5

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, p6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getIconRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    int-to-float p1, p4

    mul-float/2addr p1, p0

    mul-float/2addr p1, p5

    float-to-int p0, p1

    return p0
.end method

.method private final getIconStartMargin(Landroid/content/Context;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILandroid/graphics/RectF;)I
    .locals 1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "context.resources"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getIconStartMargin()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result p1

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private final getMWRadius(Landroid/content/res/Resources;)Lmm/f;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/Resources;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    sget p0, Lcom/honeyspace/ui/common/R$dimen;->task_scene_stage_mw_out_corner_radius:I

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->task_scene_stage_mw_divider_corner_radius:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    new-instance v0, Lmm/f;

    invoke-direct {v0, p0, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private final getMiniModeSceneScale(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IZ)F
    .locals 0

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getMiniModeScale()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p4, p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method private final getPageSideMargin(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;)I
    .locals 0

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getPageSideMargin()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private final getPageSpacing(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/RectF;F)I
    .locals 1

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getUxPageSpacing()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p3

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    invoke-virtual {p5}, Landroid/graphics/RectF;->width()F

    move-result p3

    invoke-interface {p2, p0, p6, p1, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getPageSpacing(FFIF)I

    move-result p0

    return p0
.end method

.method private final getRecentStyleData(Landroid/content/Context;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;
    .locals 43

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getDisplayType(Landroid/content/Context;)I

    move-result v13

    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getTaskChangerLayout()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    if-eq v0, v1, :cond_1

    const/4 v3, 0x4

    if-eq v0, v3, :cond_0

    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->listStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    goto :goto_0

    :cond_0
    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->slimStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    goto :goto_0

    :cond_1
    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->verticalStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    goto :goto_0

    :cond_2
    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->stackStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    goto :goto_0

    :cond_3
    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->gridStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    :goto_0
    move-object v14, v0

    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getMiniModeEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getAppLabelEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_5

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->isVerticalStyle()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->isSlimStyle()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    move v15, v3

    goto :goto_2

    :cond_5
    :goto_1
    move v15, v2

    :goto_2
    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getSearchButtonEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getSuggestedAppsEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getWindowBounds(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    if-ne v13, v1, :cond_6

    move v0, v2

    goto :goto_3

    :cond_6
    move v0, v3

    :goto_3
    iget-object v4, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->portDisplayStyle:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;

    if-eqz v0, :cond_a

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Landroid/view/Display;->getRotation()I

    move-result v3

    :cond_7
    if-eq v3, v2, :cond_9

    if-eq v3, v1, :cond_8

    goto :goto_4

    :cond_8
    iget v1, v0, Landroid/graphics/Insets;->bottom:I

    iget v2, v0, Landroid/graphics/Insets;->left:I

    iget v3, v0, Landroid/graphics/Insets;->top:I

    iget v0, v0, Landroid/graphics/Insets;->right:I

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v0

    goto :goto_4

    :cond_9
    iget v1, v0, Landroid/graphics/Insets;->top:I

    iget v2, v0, Landroid/graphics/Insets;->right:I

    iget v3, v0, Landroid/graphics/Insets;->bottom:I

    iget v0, v0, Landroid/graphics/Insets;->left:I

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v0

    :goto_4
    const-string v1, "portDisplayStyle.insetsI\u2026      }\n                }"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->setInsetsIgnoreCutout(Landroid/graphics/Insets;)V

    :cond_a
    const-string v0, "res"

    invoke-static {v12, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v12, v14, v13, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getMiniModeSceneScale(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IZ)F

    move-result v0

    invoke-direct {v10, v12, v14, v13, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneScale(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IF)Landroid/graphics/PointF;

    move-result-object v5

    move-object/from16 v21, v5

    invoke-direct {v10, v6, v12, v14, v13}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneStartMargin(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)I

    move-result v4

    move/from16 v33, v4

    invoke-direct {v10, v6, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneSize(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v3

    invoke-direct {v10, v6, v3, v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneLeft(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/RectF;I)F

    move-result v16

    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v14

    move-object/from16 v17, v3

    move v3, v13

    move-object/from16 v40, v12

    move v12, v4

    move-object v4, v6

    move-object/from16 v41, v5

    move/from16 v5, v16

    move-object/from16 v42, v6

    move-object/from16 v6, v17

    invoke-direct/range {v0 .. v9}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneCoordinate(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;FLandroid/graphics/RectF;ZZZ)Landroid/graphics/RectF;

    move-result-object v8

    move-object/from16 v22, v8

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->isNewDex()Z

    move-result v5

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->isEasyMode()Z

    move-result v6

    move-object/from16 v1, p1

    move-object/from16 v4, v42

    move v7, v15

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getIconSize(Landroid/content/Context;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;ZZZ)I

    move-result v0

    move/from16 v18, v0

    invoke-direct {v10, v14, v15}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getIconGravity(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Z)I

    move-result v19

    invoke-direct {v10, v11, v14, v13, v8}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getIconStartMargin(Landroid/content/Context;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILandroid/graphics/RectF;)I

    move-result v20

    invoke-direct {v10, v14, v0, v15}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneTopMargin(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IZ)I

    move-result v0

    move/from16 v23, v0

    invoke-direct {v10, v8, v12, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getTaskViewCoordinate(Landroid/graphics/RectF;II)Landroid/graphics/RectF;

    move-result-object v24

    move-object/from16 v0, v41

    move-object/from16 v7, v42

    invoke-direct {v10, v7, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneFullyScale(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v25

    move-object/from16 v9, v40

    invoke-direct {v10, v9, v14, v13}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGridExtraLowGap(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)F

    move-result v26

    invoke-direct {v10, v9, v14}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneRadius(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;)F

    move-result v27

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getDeviceRadius(Landroid/content/Context;)F

    move-result v28

    invoke-direct {v10, v9}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getMWRadius(Landroid/content/res/Resources;)Lmm/f;

    move-result-object v29

    invoke-direct {v10, v9, v14, v13}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getCurveEffectScale(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)F

    move-result v6

    move/from16 v30, v6

    move-object/from16 v0, p0

    move-object v1, v9

    move-object v4, v7

    move-object v5, v8

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getPageSpacing(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/RectF;F)I

    move-result v31

    invoke-direct {v10, v9, v14, v13, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getPageSideMargin(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;)I

    move-result v32

    invoke-direct {v10, v9, v14, v13, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getCircularListGap(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;)I

    move-result v34

    invoke-direct {v10, v9, v14, v13}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getTopTaskCount(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)I

    move-result v35

    invoke-direct {v10, v9, v14, v13}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getBottomTaskCount(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)I

    move-result v36

    invoke-direct {v10, v11, v8}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getTaskLockIconSize(Landroid/content/Context;Landroid/graphics/RectF;)I

    move-result v37

    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->listStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v10, v9, v0, v13, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneScale(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IF)Landroid/graphics/PointF;

    move-result-object v0

    move-object/from16 v38, v0

    invoke-direct {v10, v7, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneSize(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v39

    iget-object v0, v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->listStyle:Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    invoke-direct {v10, v9, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneRadius(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;)F

    move-result v40

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-object/from16 v16, v0

    move-object/from16 v17, v7

    invoke-direct/range {v16 .. v40}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;IIILandroid/graphics/PointF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/PointF;FFFLmm/f;FIIIIIIILandroid/graphics/PointF;Landroid/graphics/RectF;F)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "context = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", styleData = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0
.end method

.method private final getSceneCoordinate(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;ILcom/honeyspace/common/ui/window/WindowBounds;FLandroid/graphics/RectF;ZZZ)Landroid/graphics/RectF;
    .locals 9

    move v0, p5

    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getSceneTop(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IZZZ)F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float/2addr v1, v2

    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {p6}, Landroid/graphics/RectF;->width()F

    move-result v3

    add-float/2addr v3, v0

    invoke-virtual {p6}, Landroid/graphics/RectF;->height()F

    move-result v4

    add-float/2addr v4, v1

    invoke-direct {v2, p5, v1, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v2
.end method

.method private final getSceneFullyScale(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 4

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    iget p1, p2, Landroid/graphics/PointF;->x:F

    const/4 v1, 0x0

    cmpg-float p1, p1, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_0
    if-nez p1, :cond_3

    iget p1, p2, Landroid/graphics/PointF;->y:F

    cmpg-float p1, p1, v1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    new-instance p1, Landroid/graphics/PointF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/PointF;->x:F

    div-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    div-float/2addr v0, p0

    iget p0, p2, Landroid/graphics/PointF;->y:F

    div-float/2addr v0, p0

    invoke-direct {p1, v1, v0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p1

    :cond_3
    :goto_2
    new-instance p0, Landroid/graphics/PointF;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0
.end method

.method private final getSceneLeft(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/RectF;I)F
    .locals 0

    new-instance p0, Landroid/graphics/RectF;

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p1

    sub-float/2addr p0, p1

    int-to-float p1, p3

    add-float/2addr p0, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    return p0
.end method

.method private final getSceneRadius(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;)F
    .locals 0

    invoke-interface {p2, p1}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSceneRadius(Landroid/content/res/Resources;)F

    move-result p0

    return p0
.end method

.method private final getSceneScale(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IF)Landroid/graphics/PointF;
    .locals 2

    new-instance v0, Landroid/graphics/PointF;

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSceneScaleX()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result v1

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSceneScaleY()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    mul-float/2addr p0, p4

    invoke-direct {v0, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method private final getSceneSize(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/PointF;)Landroid/graphics/RectF;
    .locals 2

    new-instance p0, Landroid/graphics/RectF;

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object p0

    new-instance p1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, p2, Landroid/graphics/PointF;->x:F

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    iget p2, p2, Landroid/graphics/PointF;->y:F

    mul-float/2addr p0, p2

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, v0, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method private final getSceneStartMargin(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)I
    .locals 0

    invoke-interface {p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSceneStart()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p3

    invoke-virtual {p3, p4}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p3

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private final getSceneTop(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IZZZ)F
    .locals 3

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSceneTop()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result v0

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getMiniModeTopMarginRatio()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v1

    invoke-virtual {v1, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result v1

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSuggestedAppsGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object v2

    invoke-virtual {v2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result v2

    invoke-direct {p0, p1, v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result v2

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSearchButtonGap()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p4, p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    add-float/2addr p1, v0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-static {p5, p2, p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->floatValue()F

    move-result p3

    add-float/2addr p3, p1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {p6, p2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    sub-float/2addr p3, p0

    return p3
.end method

.method private final getSceneTopMargin(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;IZ)I
    .locals 0

    invoke-interface {p1, p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getSceneTopMargin(IZ)I

    move-result p0

    return p0
.end method

.method private final getTaskLockIconSize(Landroid/content/Context;Landroid/graphics/RectF;)I
    .locals 1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->small_task_lock_button_size:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->task_lock_button_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Float;->min(FF)F

    move-result p2

    mul-int/lit8 v0, p1, 0x2

    int-to-float v0, v0

    cmpg-float p2, p2, v0

    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    move p0, p1

    :goto_0
    return p0
.end method

.method private final getTaskViewCoordinate(Landroid/graphics/RectF;II)Landroid/graphics/RectF;
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->isVerticalStyle()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->isSlimStyle()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iget p1, p0, Landroid/graphics/RectF;->top:F

    int-to-float p2, p3

    sub-float/2addr p1, p2

    iput p1, p0, Landroid/graphics/RectF;->top:F

    return-object p0

    :cond_1
    :goto_0
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iget p1, p0, Landroid/graphics/RectF;->left:F

    int-to-float p2, p2

    sub-float/2addr p1, p2

    iput p1, p0, Landroid/graphics/RectF;->left:F

    return-object p0
.end method

.method private final getTopTaskCount(Landroid/content/res/Resources;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;I)I
    .locals 0

    invoke-interface {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;->getTopTaskCount()Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutInfo;->resInfo(I)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getValue(Landroid/content/res/Resources;I)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private final getValue(Landroid/content/res/Resources;I)F
    .locals 1

    new-instance p0, Landroid/util/TypedValue;

    invoke-direct {p0}, Landroid/util/TypedValue;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {p1, p2, p0, v0}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {p0}, Landroid/util/TypedValue;->getFloat()F

    move-result p0

    return p0
.end method

.method private final getWindowBounds(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->honeySpaceUtility:Lcom/honeyspace/common/utils/HoneySpaceUtility;

    invoke-interface {p0, p1}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method

.method private final isEasyMode()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getEASY_MODE_SWITCH()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private final isNewDex()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getSYSTEM_SETTINGS_NEW_DEX()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final isPort(Landroid/graphics/Rect;)Z
    .locals 0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-ge p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isSlimStyle()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getTaskChangerLayout()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isVerticalStyle()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->taskChangerRepository:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getTaskChangerLayout()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final collectRecentStyleChange(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Lum/c;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "dataFlow"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$collectRecentStyleChange$1;

    const/4 p0, 0x0

    invoke-direct {v4, p1, p3, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$collectRecentStyleChange$1;-><init>(Lkotlinx/coroutines/flow/MutableStateFlow;Lum/c;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, p2

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->gesture:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final getPortDisplayStyle()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->portDisplayStyle:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->recent:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    const-string v0, "dataFlow"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;

    const/4 v0, 0x0

    invoke-direct {v4, p1, p0, p3, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;-><init>(Lkotlinx/coroutines/flow/MutableStateFlow;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, p2

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
