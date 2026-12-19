.class public final Lcom/honeyspace/common/performance/PerformancePolicy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/performance/PerformancePolicy$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/performance/PerformancePolicy$Companion;

.field private static final DEFAULT_FRAME_COUNT_THRESHOLD:I = 0x3c

.field public static final DISABLED:Ljava/lang/String; = "disable"

.field public static final ENABLED:Ljava/lang/String; = "enable"

.field private static final KEY_BINDER_OPTION:Ljava/lang/String; = "debug.honeyspace.performance.binder_option"

.field private static final KEY_FRAME_THRESHOLD:Ljava/lang/String; = "debug.honeyspace.performance.frame_threshold"

.field private static final KEY_LEVEL:Ljava/lang/String; = "debug.honeyspace.performance.level"

.field public static final TRACE_ALL:Ljava/lang/String; = "all"

.field public static final TRACE_SUMMARY:Ljava/lang/String; = "summary"


# instance fields
.field private binderOption:Ljava/lang/String;

.field private frameThreshold:I

.field private level:Lcom/honeyspace/common/performance/Level;

.field private settingEnabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/performance/PerformancePolicy$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/performance/PerformancePolicy$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/performance/PerformancePolicy;->Companion:Lcom/honeyspace/common/performance/PerformancePolicy$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "globalSettingsDataSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/honeyspace/common/performance/Level;->LOG:Lcom/honeyspace/common/performance/Level;

    iput-object v0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->level:Lcom/honeyspace/common/performance/Level;

    const/16 v0, 0x3c

    iput v0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->frameThreshold:I

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getHONEY_SPACE_PERFORMANCE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->settingEnabled:Lkotlinx/coroutines/flow/StateFlow;

    const-string p1, "summary"

    iput-object p1, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->binderOption:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getBinderOption$common_release()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->binderOption:Ljava/lang/String;

    return-object p0
.end method

.method public final getFrameThreshold$common_release()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->frameThreshold:I

    return p0
.end method

.method public final getLevel$common_release()Lcom/honeyspace/common/performance/Level;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->level:Lcom/honeyspace/common/performance/Level;

    return-object p0
.end method

.method public final getSettingEnabled$common_release()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->settingEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final isEnabled()Z
    .locals 2

    sget-object v0, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getDebugLevel()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->settingEnabled:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "enable"

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public final setBinderOption$common_release(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->binderOption:Ljava/lang/String;

    return-void
.end method

.method public final setFrameThreshold$common_release(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->frameThreshold:I

    return-void
.end method

.method public final setLevel$common_release(Lcom/honeyspace/common/performance/Level;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->level:Lcom/honeyspace/common/performance/Level;

    return-void
.end method

.method public final setSettingEnabled$common_release(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->settingEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final updateProperties()V
    .locals 4

    const-string v0, "debug.honeyspace.performance.frame_threshold"

    const/16 v1, 0x3c

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->frameThreshold:I

    const-string v0, "debug.honeyspace.performance.binder_option"

    const-string v1, "summary"

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "get(KEY_BINDER_OPTION, TRACE_SUMMARY)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->binderOption:Ljava/lang/String;

    sget-object v0, Lcom/honeyspace/common/performance/Level;->LOG:Lcom/honeyspace/common/performance/Level;

    invoke-virtual {v0}, Lcom/honeyspace/common/performance/Level;->getType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "debug.honeyspace.performance.level"

    invoke-static {v2, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/common/performance/Level;->EXCEPTION:Lcom/honeyspace/common/performance/Level;

    invoke-virtual {v2}, Lcom/honeyspace/common/performance/Level;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v0, v2

    :cond_0
    iput-object v0, p0, Lcom/honeyspace/common/performance/PerformancePolicy;->level:Lcom/honeyspace/common/performance/Level;

    return-void
.end method
