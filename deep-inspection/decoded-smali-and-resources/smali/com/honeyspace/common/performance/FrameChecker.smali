.class public final Lcom/honeyspace/common/performance/FrameChecker;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/performance/FrameChecker$Companion;,
        Lcom/honeyspace/common/performance/FrameChecker$FrameDropException;,
        Lcom/honeyspace/common/performance/FrameChecker$WhenMappings;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/performance/FrameChecker$Companion;

.field public static final INVALID_TIME:J = -0x1L

.field public static final ONE_SECOND_MS:J = 0x3e8L

.field public static final REFRESH_MODE_ADAPTIVE:I = 0x1

.field public static final REFRESH_MODE_STANDARD:I = 0x0

.field public static final TIME_CONVERT_MS_TO_NS:J = 0xf4240L

.field public static final TIME_CONVERT_NS_TO_MS:D = 1.0E-6


# instance fields
.field private enabled:Z

.field private frameCount:I

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private level:Lcom/honeyspace/common/performance/Level;

.field private minFrame:I

.field private skipFirstFrame:Z

.field private startFrameTimeNanos:J

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/performance/FrameChecker$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/performance/FrameChecker$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/performance/FrameChecker;->Companion:Lcom/honeyspace/common/performance/FrameChecker$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "FrameChecker"

    iput-object v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->tag:Ljava/lang/String;

    sget-object v0, Lcom/honeyspace/common/performance/Level;->LOG:Lcom/honeyspace/common/performance/Level;

    iput-object v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->level:Lcom/honeyspace/common/performance/Level;

    const v0, 0x7fffffff

    iput v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->minFrame:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->startFrameTimeNanos:J

    return-void
.end method

.method private final changeRefreshModeToStandard()V
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/FrameChecker;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getREFRESH_RATE_KEY()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    const-string v0, "change refresh mode to standard"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final isAdaptiveMode()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/FrameChecker;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getREFRESH_RATE_KEY()Lcom/honeyspace/sdk/source/entity/SettingsKey;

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

.method private final postFrameCallback()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method private final printResult(I)V
    .locals 5

    iget-boolean v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->skipFirstFrame:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/honeyspace/common/performance/FrameChecker;->skipFirstFrame:Z

    return-void

    :cond_0
    iget v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->frameCount:I

    iget v1, p0, Lcom/honeyspace/common/performance/FrameChecker;->minFrame:I

    if-ge v0, v1, :cond_3

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const-string v2, "Frame is low: frameCount="

    const-string v3, ", time="

    const-string v4, "ms"

    invoke-static {v2, v0, v3, p1, v4}, Landroid/support/v4/media/e;->n(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->level:Lcom/honeyspace/common/performance/Level;

    sget-object v2, Lcom/honeyspace/common/performance/FrameChecker$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v2, v0

    if-eq v0, v1, :cond_2

    const/4 p0, 0x2

    if-eq v0, p0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Lcom/honeyspace/common/performance/FrameChecker$FrameDropException;

    invoke-direct {p0, p1}, Lcom/honeyspace/common/performance/FrameChecker$FrameDropException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private final removeFrameCallback()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method


# virtual methods
.method public final disable()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->enabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/performance/FrameChecker;->removeFrameCallback()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->enabled:Z

    return-void
.end method

.method public doFrame(J)V
    .locals 6

    iget-wide v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->startFrameTimeNanos:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iput-wide p1, p0, Lcom/honeyspace/common/performance/FrameChecker;->startFrameTimeNanos:J

    :cond_0
    iget v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->frameCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->frameCount:I

    iget-wide v0, p0, Lcom/honeyspace/common/performance/FrameChecker;->startFrameTimeNanos:J

    sub-long/2addr p1, v0

    long-to-double p1, p1

    const-wide v0, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    mul-double/2addr p1, v0

    double-to-int p1, p1

    int-to-long v0, p1

    const-wide/16 v4, 0x3e8

    cmp-long p2, v0, v4

    if-ltz p2, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/common/performance/FrameChecker;->printResult(I)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/honeyspace/common/performance/FrameChecker;->frameCount:I

    iput-wide v2, p0, Lcom/honeyspace/common/performance/FrameChecker;->startFrameTimeNanos:J

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/common/performance/FrameChecker;->removeFrameCallback()V

    invoke-direct {p0}, Lcom/honeyspace/common/performance/FrameChecker;->postFrameCallback()V

    return-void
.end method

.method public final enable(ILcom/honeyspace/common/performance/Level;)V
    .locals 1

    const-string v0, "level"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput p1, p0, Lcom/honeyspace/common/performance/FrameChecker;->minFrame:I

    iput-object p2, p0, Lcom/honeyspace/common/performance/FrameChecker;->level:Lcom/honeyspace/common/performance/Level;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/common/performance/FrameChecker;->enabled:Z

    iput-boolean p1, p0, Lcom/honeyspace/common/performance/FrameChecker;->skipFirstFrame:Z

    invoke-direct {p0}, Lcom/honeyspace/common/performance/FrameChecker;->isAdaptiveMode()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/common/performance/FrameChecker;->changeRefreshModeToStandard()V

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/performance/FrameChecker;->postFrameCallback()V

    return-void
.end method

.method public final getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/FrameChecker;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "globalSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/FrameChecker;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setGlobalSettingsDataSource(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/performance/FrameChecker;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-void
.end method
