.class public final Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$WhenMappings;
    }
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field


# instance fields
.field private final context:Landroid/content/Context;

.field private final inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

.field private final navigationSettings:Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;

.field private final regionManager:Lcom/honeyspace/gesture/region/RegionManager;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

.field private final tag:Ljava/lang/String;

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field public vibrator:Lcom/honeyspace/gesture/utils/Vibrator;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 15

    const/16 v0, 0x29

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/q;

    const-class v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    const-string v3, "region"

    const-string v4, "<v#0>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v4, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v1, v0, v4

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v4, "event"

    const-string v5, "<v#1>"

    invoke-direct {v1, v2, v4, v5}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x1

    aput-object v1, v0, v5

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v5, "userUnlockRepository"

    const-string v6, "<v#2>"

    invoke-direct {v1, v2, v5, v6}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x2

    aput-object v1, v0, v6

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v6, "deviceState"

    const-string v7, "<v#3>"

    invoke-direct {v1, v2, v6, v7}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x3

    aput-object v1, v0, v7

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v7, "regionPosition"

    const-string v8, "<v#4>"

    invoke-direct {v1, v2, v7, v8}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x4

    aput-object v1, v0, v8

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v8, "insensitiveRegion"

    const-string v9, "<v#5>"

    invoke-direct {v1, v2, v8, v9}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x5

    aput-object v1, v0, v8

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v8, "<v#6>"

    invoke-direct {v1, v2, v4, v8}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x6

    aput-object v1, v0, v8

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v8, "topTask"

    const-string v9, "<v#7>"

    invoke-direct {v1, v2, v8, v9}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x7

    aput-object v1, v0, v9

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v9, "systemGestureUseCase"

    const-string v10, "<v#8>"

    invoke-direct {v1, v2, v9, v10}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v10, 0x8

    aput-object v1, v0, v10

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v10, "<v#9>"

    invoke-direct {v1, v2, v5, v10}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v10, 0x9

    aput-object v1, v0, v10

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v10, "runningTaskId"

    const-string v11, "<v#10>"

    invoke-direct {v1, v2, v10, v11}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v10, 0xa

    aput-object v1, v0, v10

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v10, "spayWidth"

    const-string v11, "<v#11>"

    invoke-direct {v1, v2, v10, v11}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v11, 0xb

    aput-object v1, v0, v11

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v11, "possibleHomeQuickSwitch"

    const-string v12, "<v#12>"

    invoke-direct {v1, v2, v11, v12}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v11, 0xc

    aput-object v1, v0, v11

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v11, "taskChangerUseCase"

    const-string v12, "<v#13>"

    invoke-direct {v1, v2, v11, v12}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0xd

    aput-object v1, v0, v12

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v12, "taskViewInteraction"

    const-string v13, "<v#14>"

    invoke-direct {v1, v2, v12, v13}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0xe

    aput-object v1, v0, v12

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v12, "<v#15>"

    invoke-direct {v1, v2, v6, v12}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0xf

    aput-object v1, v0, v12

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v12, "<v#16>"

    invoke-direct {v1, v2, v5, v12}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0x10

    aput-object v1, v0, v12

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v12, "<v#17>"

    invoke-direct {v1, v2, v4, v12}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0x11

    aput-object v1, v0, v12

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v12, "assistantAvailable"

    const-string v13, "<v#18>"

    invoke-direct {v1, v2, v12, v13}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v13, 0x12

    aput-object v1, v0, v13

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v13, "<v#19>"

    invoke-direct {v1, v2, v8, v13}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v13, 0x13

    aput-object v1, v0, v13

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v13, "<v#20>"

    invoke-direct {v1, v2, v9, v13}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v13, 0x14

    aput-object v1, v0, v13

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v13, "systemUiFlags"

    const-string v14, "<v#21>"

    invoke-direct {v1, v2, v13, v14}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v14, 0x15

    aput-object v1, v0, v14

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v14, "<v#22>"

    invoke-direct {v1, v2, v11, v14}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v14, 0x16

    aput-object v1, v0, v14

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v14, "<v#23>"

    invoke-direct {v1, v2, v6, v14}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v6, 0x17

    aput-object v1, v0, v6

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v6, "<v#24>"

    invoke-direct {v1, v2, v3, v6}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x18

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#25>"

    invoke-direct {v1, v2, v7, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x19

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#26>"

    invoke-direct {v1, v2, v4, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x1a

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#27>"

    invoke-direct {v1, v2, v12, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x1b

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#28>"

    invoke-direct {v1, v2, v10, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x1c

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#29>"

    invoke-direct {v1, v2, v9, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x1d

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#30>"

    invoke-direct {v1, v2, v13, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x1e

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#31>"

    invoke-direct {v1, v2, v5, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x1f

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#32>"

    invoke-direct {v1, v2, v8, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x20

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#33>"

    invoke-direct {v1, v2, v9, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x21

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#34>"

    invoke-direct {v1, v2, v11, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x22

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "disableQuickSwitchRegion"

    const-string v5, "<v#35>"

    invoke-direct {v1, v2, v3, v5}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x23

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#36>"

    invoke-direct {v1, v2, v4, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x24

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#37>"

    invoke-direct {v1, v2, v8, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x25

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#38>"

    invoke-direct {v1, v2, v9, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x26

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "taskBarGestureActive"

    const-string v4, "<v#39>"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x27

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/q;

    const-string v3, "<v#40>"

    invoke-direct {v1, v2, v11, v3}, Lkotlin/jvm/internal/q;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x28

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)V
    .locals 1
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationSettings"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemUiProxy"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "inputConsumerProxy"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->navigationSettings:Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;

    iput-object p5, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iput-object p6, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p7, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    const-string p1, "InputConsumerFactory"

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->tag:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->checkKeyInject$lambda$46(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final canStartAssistant(ZLcom/honeyspace/gesture/usecase/SystemGestureUseCase;J)Z
    .locals 0

    if-eqz p1, :cond_0

    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->canStartSystemGesture(Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p3, p4}, Lcom/android/systemui/shared/system/QuickStepContract;->isAssistantGestureDisabled(J)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final canStartSearcle(Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Z
    .locals 2

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_SEARCLE()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "canStartSearcle is false, not support searcle"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isTouchAndHoldToSearchEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    const-string p1, "canStartSearcle is false, !isTouchAndHoldToSearchEnabled"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->canStartWithNavHidden()Z

    move-result v0

    if-nez v0, :cond_2

    const-string p1, "canStartSearcle is false, !canStartWithNavHidden"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isNavbarGone()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "canStartSearcle is false, isNavbarGone"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method private final canStartSystemGesture(Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Z
    .locals 1

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->canStartSystemGesture(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isScreenPinningActive()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isKeyguardShowingOccluded()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isNavbarGone()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->isLockToAppActive()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x1

    :cond_0
    return p0
.end method

.method private final checkKeyInject(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V
    .locals 2

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "OtherActivity"

    invoke-static {p0, v0}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Back"

    const-string v0, "Recent"

    const-string v1, "Home"

    filled-new-array {v0, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$checkKeyInject$1;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$checkKeyInject$1;-><init>(Ljava/lang/Object;)V

    new-instance p2, Lu4/o0;

    const/16 v1, 0x11

    invoke-direct {p2, v1, v0}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1, p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setUseKeyInject(Z)V

    return-void
.end method

.method private static final checkKeyInject$lambda$46(Lum/c;Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final create$lambda$0(Ljava/util/Map;)Landroid/graphics/RectF;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/RectF;

    return-object p0
.end method

.method private static final create$lambda$1(Ljava/util/Map;)Landroid/view/MotionEvent;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/MotionEvent;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/MotionEvent;

    return-object p0
.end method

.method private static final create$lambda$2(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/repository/UserUnlockRepository;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    return-object p0
.end method

.method private final createGeneralGestureInputConsumers(Ljava/util/Map;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$31(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$31(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$33(Ljava/util/Map;)I

    move-result v3

    invoke-interface {v0, v1, v2, v3}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FFI)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    const/4 v3, 0x4

    if-eq v2, v3, :cond_0

    sget-object v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v2

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$28(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v3

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v4

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/honeyspace/gesture/inputconsumer/SpayInputConsumer;-><init>(Lcom/honeyspace/gesture/entity/DeviceState;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/utils/Vibrator;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$32(Ljava/util/Map;)Z

    move-result v2

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v3

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$35(Ljava/util/Map;)J

    move-result-wide v4

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->canStartAssistant(ZLcom/honeyspace/gesture/usecase/SystemGestureUseCase;J)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-direct {v2, v3, v4}, Lcom/honeyspace/gesture/inputconsumer/AssistantInputConsumer;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v2

    :goto_0
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$36(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/repository/UserUnlockRepository;->getUserUnlocked()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getTaskbarController()Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->needUnStash()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getTaskbarController()Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object v4

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/gesture/utils/Vibrator;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isTwoFingerGestureEnabled()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Lcom/honeyspace/gesture/inputconsumer/TwoFingerGestureInputConsumer;

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$29(Ljava/util/Map;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$30(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/honeyspace/gesture/inputconsumer/TwoFingerGestureInputConsumer;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Lcom/honeyspace/gesture/region/RegionPosition;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isSysUiOverlayShown()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$31(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$31(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isBackGesture(FF)Z

    move-result v2

    if-nez v2, :cond_5

    new-instance v2, Lcom/honeyspace/gesture/inputconsumer/SysUiOverlayInputConsumer;

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$30(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/honeyspace/gesture/inputconsumer/SysUiOverlayInputConsumer;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SEARCLE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-eq v0, v2, :cond_6

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SPAY:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne v0, v2, :cond_7

    :cond_6
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->canStartSearcle(Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-direct {v0, v2, v3, v4}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isScreenPinningActive()Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$30(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isAccessibilityMenuAvailable()Z

    move-result v0

    if-eqz v0, :cond_9

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/AccessibilityInputConsumer;

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$29(Ljava/util/Map;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isAccessibilityMenuShortcutAvailable()Z

    move-result v3

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers$lambda$30(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object p1

    invoke-direct {v0, p0, v2, v3, p1}, Lcom/honeyspace/gesture/inputconsumer/AccessibilityInputConsumer;-><init>(Landroid/content/Context;Landroid/graphics/RectF;ZLcom/honeyspace/gesture/region/RegionPosition;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    invoke-static {v1}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$28(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/entity/DeviceState;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x17

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/entity/DeviceState;

    return-object p0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$29(Ljava/util/Map;)Landroid/graphics/RectF;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x18

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/RectF;

    return-object p0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$30(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/region/RegionPosition;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x19

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/region/RegionPosition;

    return-object p0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$31(Ljava/util/Map;)Landroid/view/MotionEvent;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/MotionEvent;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x1a

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/MotionEvent;

    return-object p0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$32(Ljava/util/Map;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x1b

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$33(Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x1c

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$34(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x1d

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    return-object p0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$35(Ljava/util/Map;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)J"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x1e

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private static final createGeneralGestureInputConsumers$lambda$36(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/repository/UserUnlockRepository;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x1f

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    return-object p0
.end method

.method private final createLockScreenInputConsumer(Lcom/honeyspace/sdk/NaviMode;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Landroid/graphics/Point;Lcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/repository/UserUnlockRepository;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
    .locals 14

    move-object v0, p0

    sget-object v1, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    new-instance v1, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    iget-object v4, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    iget-object v5, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x0

    iget-object v7, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget-object v11, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    const/16 v12, 0x40

    const/4 v13, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;ILkotlin/jvm/internal/f;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method private final createSamsungGestureInputConsumer(Ljava/util/Map;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;"
        }
    .end annotation

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->canStartWithNavHidden()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "createSamsungGestureInputConsumer, canStartWithNavHidden: navHidden"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$22(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isValidCornerGesture(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "createSamsungGestureInputConsumer, isValidCornerGesture: NO_OP"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$20(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/NaviMode;->S_GESTURE:Lcom/honeyspace/sdk/NaviMode;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_3

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isHomeDisabled()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isKeyguardShowingOccluded()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v0

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$21(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    move-result-object v1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$24(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v3

    invoke-direct {p0, v0, v1, v3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->useKeyInject(Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/repository/UserUnlockRepository;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    iget-object v4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    iget-object v5, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isOverviewDisabled()Z

    move-result p1

    xor-int/lit8 v10, p1, 0x1

    iget-object v11, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$22(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$22(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-interface {v0, v1, v3}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object v0

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$21(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/gesture/repository/UserUnlockRepository;->getUserUnlocked()Z

    move-result v1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v3

    invoke-direct {p0, v1, v3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isLockScreen(ZLcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne v0, v1, :cond_4

    new-instance p1, Lcom/honeyspace/gesture/inputconsumer/BackInputConsumer;

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Lcom/honeyspace/gesture/inputconsumer/BackInputConsumer;-><init>(Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;)V

    return-object p1

    :cond_4
    sget-object v1, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    if-eq v0, v2, :cond_a

    const/4 v1, 0x2

    if-eq v0, v1, :cond_8

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isHomeDisabled()Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    iget-object v4, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    iget-object v5, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->scope:Lkotlinx/coroutines/CoroutineScope;

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_SIMPLIFIED_GESTURE()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$23(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    :cond_5
    const/4 v2, 0x0

    :cond_6
    :goto_1
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$26(Ljava/util/Map;)J

    move-result-wide v6

    invoke-direct {p0, v2, v1, v6, v7}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->canStartAssistant(ZLcom/honeyspace/gesture/usecase/SystemGestureUseCase;J)Z

    move-result v6

    iget-object v7, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v8

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->canStartSearcle(Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Z

    move-result v9

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    const/16 v12, 0x40

    const/4 v13, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v13}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;ILkotlin/jvm/internal/f;)V

    goto :goto_2

    :cond_7
    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    goto :goto_2

    :cond_8
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isBackDisabled()Z

    move-result p1

    if-nez p1, :cond_9

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/BackInputConsumer;

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object p0

    invoke-direct {v0, p1, p0}, Lcom/honeyspace/gesture/inputconsumer/BackInputConsumer;-><init>(Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;)V

    goto :goto_2

    :cond_9
    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    goto :goto_2

    :cond_a
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isOverviewDisabled()Z

    move-result p1

    if-nez p1, :cond_b

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object p0

    invoke-direct {v0, p1, p0}, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;-><init>(Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;)V

    goto :goto_2

    :cond_b
    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    :goto_2
    return-object v0
.end method

.method private static final createSamsungGestureInputConsumer$lambda$20(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/entity/DeviceState;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0xf

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/entity/DeviceState;

    return-object p0
.end method

.method private static final createSamsungGestureInputConsumer$lambda$21(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/repository/UserUnlockRepository;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x10

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    return-object p0
.end method

.method private static final createSamsungGestureInputConsumer$lambda$22(Ljava/util/Map;)Landroid/view/MotionEvent;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/MotionEvent;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x11

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/MotionEvent;

    return-object p0
.end method

.method private static final createSamsungGestureInputConsumer$lambda$23(Ljava/util/Map;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x12

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final createSamsungGestureInputConsumer$lambda$24(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x13

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    return-object p0
.end method

.method private static final createSamsungGestureInputConsumer$lambda$25(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x14

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    return-object p0
.end method

.method private static final createSamsungGestureInputConsumer$lambda$26(Ljava/util/Map;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)J"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x15

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private static final createSamsungGestureInputConsumer$lambda$27(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x16

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    return-object p0
.end method

.method private final createScreenBasedInputConsumer(Ljava/util/Map;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$11(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$11(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$16(Ljava/util/Map;)I

    move-result v5

    invoke-interface {v2, v3, v4, v5}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FFI)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object v2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$11(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$11(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-direct {v0, v4, v5}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isBackGesture(FF)Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->canStartSystemGesture(Z)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v1, "createScreenBasedInputConsumer: NO_OP"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->canStartWithNavHidden()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isHomeDisabled()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isOverviewDisabled()Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isBlockGesturesInGame()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isImmersiveMode()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->showGameToolsFloatingIcon()V

    :cond_2
    const-string v1, "createScreenBasedInputConsumer, canStartWithNavHidden: isBlockGesturesInGame"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    return-object v0

    :cond_3
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$11(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isValidCornerGesture(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v1, "createScreenBasedInputConsumer, isValidCornerGesture: NO_OP"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    return-object v0

    :cond_4
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$14(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/repository/UserUnlockRepository;->getUserUnlocked()Z

    move-result v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isLockScreen(ZLcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$8(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v2

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v3

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$8(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$9(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v5

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$14(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    move-result-object v6

    move-object/from16 v0, p0

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createLockScreenInputConsumer(Lcom/honeyspace/sdk/NaviMode;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Landroid/graphics/Point;Lcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/repository/UserUnlockRepository;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    goto/16 :goto_3

    :cond_5
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$19(Ljava/util/Map;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->isContentsAppeared()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_8

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$19(Ljava/util/Map;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->isContentsAppearedFromHome()Z

    move-result v3

    if-eqz v3, :cond_7

    new-instance v3, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;

    iget-object v7, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$8(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v8

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch(Ljava/util/Map;)Z

    move-result v9

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->taskId()I

    move-result v10

    sget-object v6, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SPAY:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne v2, v6, :cond_6

    move v11, v4

    goto :goto_0

    :cond_6
    move v11, v5

    :goto_0
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$17(Ljava/util/Map;)Z

    move-result v12

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$9(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v13

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v14

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$18(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->enableGestureHomeVibration()Z

    move-result v15

    const/16 v16, 0x1

    move-object v6, v3

    invoke-direct/range {v6 .. v16}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;-><init>(Landroid/content/Context;Landroid/graphics/Point;ZIZZLcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/utils/Vibrator;ZZ)V

    goto :goto_1

    :cond_7
    new-instance v3, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    iget-object v4, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v20

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$8(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v21

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$15(Ljava/util/Map;)I

    move-result v22

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch(Ljava/util/Map;)Z

    move-result v23

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v24

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDeferredDown(Ljava/util/Map;Lcom/honeyspace/gesture/region/RegionManager$RegionType;)Z

    move-result v25

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$9(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v26

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$10(Ljava/util/Map;)Landroid/graphics/RectF;

    move-result-object v27

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$createScreenBasedInputConsumer$1;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$19(Ljava/util/Map;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$createScreenBasedInputConsumer$1;-><init>(Ljava/lang/Object;)V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$18(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->enableGestureHomeVibration()Z

    move-result v29

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move-object/from16 v28, v0

    invoke-direct/range {v17 .. v29}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/utils/Vibrator;ZLcom/honeyspace/gesture/region/RegionPosition;Landroid/graphics/RectF;Lum/a;Z)V

    :goto_1
    move-object v0, v3

    goto/16 :goto_3

    :cond_8
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$14(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/repository/UserUnlockRepository;->getUserUnlocked()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v3

    sget-object v6, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {v3, v6}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v3, "createScreenBasedInputConsumer, app launch when top is home task"

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    iget-object v5, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$8(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v8

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$15(Ljava/util/Map;)I

    move-result v9

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch(Ljava/util/Map;)Z

    move-result v10

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v11

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDeferredDown(Ljava/util/Map;Lcom/honeyspace/gesture/region/RegionManager$RegionType;)Z

    move-result v12

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$9(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v13

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$10(Ljava/util/Map;)Landroid/graphics/RectF;

    move-result-object v14

    new-instance v15, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$createScreenBasedInputConsumer$2;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$19(Ljava/util/Map;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v0

    invoke-direct {v15, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$createScreenBasedInputConsumer$2;-><init>(Ljava/lang/Object;)V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$18(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->enableGestureHomeVibration()Z

    move-result v16

    move-object v4, v3

    invoke-direct/range {v4 .. v16}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/utils/Vibrator;ZLcom/honeyspace/gesture/region/RegionPosition;Landroid/graphics/RectF;Lum/a;Z)V

    goto :goto_1

    :cond_9
    new-instance v3, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;

    iget-object v6, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$8(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v19

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch(Ljava/util/Map;)Z

    move-result v20

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->taskId()I

    move-result v21

    sget-object v7, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SPAY:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne v2, v7, :cond_a

    move/from16 v22, v4

    goto :goto_2

    :cond_a
    move/from16 v22, v5

    :goto_2
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$17(Ljava/util/Map;)Z

    move-result v23

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$9(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v24

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v25

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$18(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->enableGestureHomeVibration()Z

    move-result v26

    const/16 v27, 0x0

    const/16 v28, 0x200

    const/16 v29, 0x0

    move-object/from16 v17, v3

    move-object/from16 v18, v6

    invoke-direct/range {v17 .. v29}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;-><init>(Landroid/content/Context;Landroid/graphics/Point;ZIZZLcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/utils/Vibrator;ZZILkotlin/jvm/internal/f;)V

    goto/16 :goto_1

    :cond_b
    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isRecentsTaks()Z

    move-result v3

    if-eqz v3, :cond_c

    new-instance v1, Lcom/honeyspace/gesture/inputconsumer/RecentsScreenInputConsumer;

    iget-object v2, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/honeyspace/gesture/inputconsumer/RecentsScreenInputConsumer;-><init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Lcom/honeyspace/gesture/utils/Vibrator;)V

    move-object v0, v1

    goto :goto_3

    :cond_c
    new-instance v16, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    iget-object v4, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v6

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$8(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$15(Ljava/util/Map;)I

    move-result v8

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch(Ljava/util/Map;)Z

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v10

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDeferredDown(Ljava/util/Map;Lcom/honeyspace/gesture/region/RegionManager$RegionType;)Z

    move-result v11

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$9(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v12

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$10(Ljava/util/Map;)Landroid/graphics/RectF;

    move-result-object v13

    new-instance v14, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$createScreenBasedInputConsumer$3;

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$19(Ljava/util/Map;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v0

    invoke-direct {v14, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$createScreenBasedInputConsumer$3;-><init>(Ljava/lang/Object;)V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer$lambda$18(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->enableGestureHomeVibration()Z

    move-result v15

    move-object/from16 v3, v16

    invoke-direct/range {v3 .. v15}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/utils/Vibrator;ZLcom/honeyspace/gesture/region/RegionPosition;Landroid/graphics/RectF;Lum/a;Z)V

    move-object/from16 v0, v16

    :goto_3
    return-object v0

    :cond_d
    :goto_4
    const-string v1, "createScreenBasedInputConsumer, canStartWithNavHidden: navHidden"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    return-object v0
.end method

.method private static final createScreenBasedInputConsumer$lambda$10(Ljava/util/Map;)Landroid/graphics/RectF;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/RectF;

    return-object p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$11(Ljava/util/Map;)Landroid/view/MotionEvent;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/MotionEvent;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x6

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/MotionEvent;

    return-object p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$12(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x7

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    return-object p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$13(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x8

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    return-object p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$14(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/repository/UserUnlockRepository;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x9

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    return-object p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$15(Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0xa

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$16(Ljava/util/Map;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)I"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0xb

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$17(Ljava/util/Map;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0xc

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$18(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0xd

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    return-object p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$19(Ljava/util/Map;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0xe

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    return-object p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$8(Ljava/util/Map;)Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/entity/DeviceState;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/entity/DeviceState;

    return-object p0
.end method

.method private static final createScreenBasedInputConsumer$lambda$9(Ljava/util/Map;)Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/region/RegionPosition;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/region/RegionPosition;

    return-object p0
.end method

.method private final getSystemController()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySystemController$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method

.method private final getTaskbarController()Lcom/honeyspace/common/ui/taskbar/TaskbarController;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getTaskBarController$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object p0

    return-object p0
.end method

.method private final isBackGesture(FF)Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isBlockGestureWithTaskbar(Lcom/honeyspace/gesture/repository/UserUnlockRepository;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/repository/UserUnlockRepository;->getUserUnlocked()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->getTaskbarController()Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->isStashTipsShowing()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isBlockGesturesWithPalmTouch(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const-class v1, Landroid/view/MotionEvent;

    const-string v2, "getPalm"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    cmpl-float p0, p0, v1

    if-lez p0, :cond_1

    const/4 p0, 0x1

    move v0, p0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getPalm method exception. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return v0
.end method

.method private final isBlockGesturesWithSPen(Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->navigationSettings:Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;->getBlockGesturesWithSpen()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result p0

    const/4 p1, 0x2

    const/4 v1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x4

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    move p0, v0

    goto :goto_1

    :cond_1
    :goto_0
    move p0, v1

    :goto_1
    if-eqz p0, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method private final isDeferredDown(Ljava/util/Map;Lcom/honeyspace/gesture/region/RegionManager$RegionType;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/honeyspace/gesture/region/RegionManager$RegionType;",
            ")Z"
        }
    .end annotation

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDeferredDown$lambda$44(Ljava/util/Map;)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDeferredDown$lambda$43(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isImeShowing()Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->ASSISTANT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-eq p2, p0, :cond_1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDeferredDown$lambda$45(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->gestureOverlayWindowExpanded()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDeferredDown$lambda$43(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isSysUiOverlayShown()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDeferredDown$lambda$42(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->hasFreeForm()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static final isDeferredDown$lambda$42(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x25

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    return-object p0
.end method

.method private static final isDeferredDown$lambda$43(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x26

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    return-object p0
.end method

.method private static final isDeferredDown$lambda$44(Ljava/util/Map;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x27

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final isDeferredDown$lambda$45(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x28

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    return-object p0
.end method

.method private final isDisableQuickSwitch(Ljava/util/Map;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$40(Ljava/util/Map;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$41(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$41(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string p1, "block quickswitch: disableQuickSwitchRegion"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_0
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$38(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isRequestedSystemKey()Z

    move-result p0

    if-nez p0, :cond_4

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$38(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isOverviewDisabled()Z

    move-result p0

    if-nez p0, :cond_4

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$37(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isKidsHomeTask()Z

    move-result p0

    if-nez p0, :cond_4

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$38(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isScreenPinningActive()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$39(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->enableTaskChanger()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$39(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->enableQuickSwitch()Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_0

    :cond_3
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isDisableQuickSwitch$lambda$38(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isDisableQuickSwitch()Z

    move-result v1

    :cond_4
    :goto_0
    return v1
.end method

.method private static final isDisableQuickSwitch$lambda$37(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x20

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    return-object p0
.end method

.method private static final isDisableQuickSwitch$lambda$38(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x21

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    return-object p0
.end method

.method private static final isDisableQuickSwitch$lambda$39(Ljava/util/Map;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x22

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    return-object p0
.end method

.method private static final isDisableQuickSwitch$lambda$40(Ljava/util/Map;)Landroid/graphics/RectF;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x23

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/RectF;

    return-object p0
.end method

.method private static final isDisableQuickSwitch$lambda$41(Ljava/util/Map;)Landroid/view/MotionEvent;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/MotionEvent;"
        }
    .end annotation

    sget-object v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->$$delegatedProperties:[Lbn/o;

    const/16 v1, 0x24

    aget-object v0, v0, v1

    invoke-interface {v0}, Lbn/b;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/MotionEvent;

    return-object p0
.end method

.method private final isLockScreen(ZLcom/honeyspace/gesture/usecase/SystemGestureUseCase;)Z
    .locals 0

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isKeyguardShowingOccluded()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private final isValidCornerGesture(Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->isValidCornerGesture(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method private final useKeyInject(Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/repository/UserUnlockRepository;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)Z
    .locals 0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isScreenPinningActive()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isRequestedSystemKey()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isOverviewDisabled()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p3}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isKidsHomeTask()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public final create(Ljava/util/Map;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;"
        }
    .end annotation

    const-string v0, "breadCrumbs"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->create$lambda$0(Ljava/util/Map;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->create$lambda$1(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->create$lambda$1(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->create$lambda$1(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getFlags()I

    move-result v0

    const/high16 v1, 0x20000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->create$lambda$1(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isBlockGesturesWithSPen(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "Blocked by gesture settings: SPen"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p0

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->create$lambda$1(Ljava/util/Map;)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isBlockGesturesWithPalmTouch(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "GestureBlocked by palm touch"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p0

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->create$lambda$2(Ljava/util/Map;)Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->isBlockGestureWithTaskbar(Lcom/honeyspace/gesture/repository/UserUnlockRepository;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "Blocked by taskbar"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p0

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer(Ljava/util/Map;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "screenInputConsumer: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createSamsungGestureInputConsumer(Ljava/util/Map;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "samsungInputConsumer: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createGeneralGestureInputConsumers(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {p1, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {v4}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "generalInputConsumers: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->checkKeyInject(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V

    new-instance p0, Lcom/samsung/app/honeyspace/edge/backup/f;

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lcom/samsung/app/honeyspace/edge/backup/f;-><init>(I)V

    const/4 v2, 0x0

    new-array v2, v2, [Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-interface {p1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/backup/f;->a(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/backup/f;->a:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    sget-object v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_8
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p0

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :cond_9
    return-object v0

    :cond_a
    :goto_3
    sget-object p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$Companion;->getNO_OP()Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    move-result-object p0

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "vibrator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final setVibrator(Lcom/honeyspace/gesture/utils/Vibrator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    return-void
.end method
