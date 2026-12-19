.class public Lcom/honeyspace/gesture/region/AssistantTouchRegion;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/region/AssistantTouchRegion$Companion;
    }
.end annotation


# static fields
.field public static final CENTER_SIZE_RATIO:F = 0.3f

.field public static final CENTER_SIZE_RATIO_TASK_BAR:F = 0.35f

.field public static final Companion:Lcom/honeyspace/gesture/region/AssistantTouchRegion$Companion;


# instance fields
.field private final assistantWidth:I

.field private centerRegion:Landroid/graphics/RectF;

.field private final context:Landroid/content/Context;

.field private leftRegion:Landroid/graphics/RectF;

.field private rightRegion:Landroid/graphics/RectF;

.field private final searcleRegionHeightForTaskbar:I

.field private searcleRegionTop:F

.field private final tag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/region/AssistantTouchRegion$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/region/AssistantTouchRegion$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->Companion:Lcom/honeyspace/gesture/region/AssistantTouchRegion$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->context:Landroid/content/Context;

    const-string v0, "AssistantTouchRegion"

    iput-object v0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->tag:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07020d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->assistantWidth:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f07020e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->searcleRegionHeightForTaskbar:I

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->centerRegion:Landroid/graphics/RectF;

    return-void
.end method

.method private final calculateCenterRegion(Lcom/honeyspace/gesture/entity/DeviceState;)Landroid/graphics/RectF;
    .locals 9

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_SEARCLE()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v3, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v6

    int-to-float v2, v2

    iget v6, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->searcleRegionHeightForTaskbar:I

    int-to-float v6, v6

    sub-float v6, v2, v6

    iput v6, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->searcleRegionTop:F

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "searcleRegionTop: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    div-float/2addr v5, v4

    sub-float v4, v3, v5

    iput v4, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v5

    iput v3, v0, Landroid/graphics/RectF;->right:F

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getNavigationBarHeight()I

    move-result p1

    int-to-float p1, p1

    sub-float p1, v2, p1

    iput p1, v0, Landroid/graphics/RectF;->top:F

    iput v2, v0, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v1, p1, v2}, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->calculateCenterRegionForTaskBar(IFF)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    :goto_0
    return-object v0
.end method

.method private final calculateCenterRegionForTaskBar(IFF)V
    .locals 2

    int-to-float p1, p1

    const p2, 0x3eb33333    # 0.35f

    mul-float/2addr p2, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    div-float/2addr p2, v0

    sub-float v0, p1, p2

    add-float/2addr p1, p2

    sget-object p2, Lcom/honeyspace/common/utils/SearcleData;->Companion:Lcom/honeyspace/common/utils/SearcleData$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/SearcleData$Companion;->getRegion()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    new-instance v1, Landroid/graphics/RectF;

    iget p0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->searcleRegionTop:F

    invoke-direct {v1, v0, p0, p1, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {p2, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    return-void
.end method

.method private final getTaskbarEnabled()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    move v1, v0

    :cond_0
    return v1
.end method


# virtual methods
.method public final getRegionTypeIncludingAssistant(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->isSearcleRegion(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SEARCLE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->leftRegion:Landroid/graphics/RectF;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->ASSISTANT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->rightRegion:Landroid/graphics/RectF;

    if-eqz p0, :cond_3

    invoke-virtual {p0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->ASSISTANT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->GESTURE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    :goto_0
    return-object p0

    :cond_3
    const-string p0, "rightRegion"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string p0, "leftRegion"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isSearcleRegion(FF)Z
    .locals 2

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_SEARCLE()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->centerRegion:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->getTaskbarEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    iget p0, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->searcleRegionTop:F

    cmpl-float p0, p0, p2

    if-lez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method public final updateAssistantRegion(Landroid/graphics/RectF;Lcom/honeyspace/gesture/entity/DeviceState;)V
    .locals 4

    const-string v0, "touchRegion"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceState"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->calculateCenterRegion(Lcom/honeyspace/gesture/entity/DeviceState;)Landroid/graphics/RectF;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->centerRegion:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    iget v0, p1, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->assistantWidth:I

    int-to-float v2, v2

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p2, v0, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p2, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->leftRegion:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    iget v0, p1, Landroid/graphics/RectF;->right:F

    iget v1, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->assistantWidth:I

    int-to-float v1, v1

    sub-float v1, v0, v1

    iget v2, p1, Landroid/graphics/RectF;->top:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p2, v1, v2, v0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p2, p0, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->rightRegion:Landroid/graphics/RectF;

    return-void
.end method
