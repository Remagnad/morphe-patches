.class public final Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;",
        ">;"
    }
.end annotation


# instance fields
.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final enableAssistantProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final enableRecentsKeyInjectProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final enableSearcleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final regionManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionManager;",
            ">;"
        }
    .end annotation
.end field

.field private final scopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final systemUiProxyProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
            ">;"
        }
    .end annotation
.end field

.field private final vibratorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->enableAssistantProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->regionManagerProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->vibratorProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->enableSearcleProvider:Ljavax/inject/Provider;

    iput-object p7, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->enableRecentsKeyInjectProvider:Ljavax/inject/Provider;

    iput-object p8, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->systemUiProxyProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
            ">;)",
            "Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;"
        }
    .end annotation

    new-instance v9, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v9
.end method

.method public static newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;)Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;
    .locals 10

    new-instance v9, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    return-object v9
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;
    .locals 9

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->enableAssistantProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->regionManagerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/gesture/region/RegionManager;

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->vibratorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/gesture/utils/Vibrator;

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->enableSearcleProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->enableRecentsKeyInjectProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->systemUiProxyProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v8, p0

    check-cast v8, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;)Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer_Factory;->get()Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    move-result-object p0

    return-object p0
.end method
