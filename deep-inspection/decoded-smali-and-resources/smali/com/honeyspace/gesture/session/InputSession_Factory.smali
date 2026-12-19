.class public final Lcom/honeyspace/gesture/session/InputSession_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/session/InputSession;",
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

.field private final deviceStateProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            ">;"
        }
    .end annotation
.end field

.field private final inputConsumersProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final inputMonitorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;"
        }
    .end annotation
.end field

.field private final isOverviewDisabledProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final isSpayRegionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final listenerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/ActionListener;",
            ">;"
        }
    .end annotation
.end field

.field private final regionPositionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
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

.field private final settledListenerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/SettledListener;",
            ">;"
        }
    .end annotation
.end field

.field private final taskbarSizeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final userUnlockSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;>;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/ActionListener;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/SettledListener;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->inputMonitorProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->inputConsumersProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->listenerProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->regionPositionProvider:Ljavax/inject/Provider;

    iput-object p7, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->deviceStateProvider:Ljavax/inject/Provider;

    iput-object p8, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->taskbarSizeProvider:Ljavax/inject/Provider;

    iput-object p9, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->isSpayRegionProvider:Ljavax/inject/Provider;

    iput-object p10, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->settledListenerProvider:Ljavax/inject/Provider;

    iput-object p11, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->userUnlockSourceProvider:Ljavax/inject/Provider;

    iput-object p12, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->isOverviewDisabledProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/session/InputSession_Factory;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;>;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/ActionListener;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/SettledListener;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Ljava/lang/Boolean;",
            ">;)",
            "Lcom/honeyspace/gesture/session/InputSession_Factory;"
        }
    .end annotation

    new-instance v13, Lcom/honeyspace/gesture/session/InputSession_Factory;

    move-object v0, v13

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/gesture/session/InputSession_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v13
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;Ljava/util/List;Lcom/honeyspace/gesture/session/ActionListener;Lcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/session/SettledListener;Lcom/honeyspace/common/utils/UserUnlockSource;Z)Lcom/honeyspace/gesture/session/InputSession;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroid/content/Context;",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;",
            "Lcom/honeyspace/gesture/session/ActionListener;",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            "IZ",
            "Lcom/honeyspace/gesture/session/SettledListener;",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            "Z)",
            "Lcom/honeyspace/gesture/session/InputSession;"
        }
    .end annotation

    new-instance v13, Lcom/honeyspace/gesture/session/InputSession;

    move-object v0, v13

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move/from16 v12, p11

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/gesture/session/InputSession;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;Ljava/util/List;Lcom/honeyspace/gesture/session/ActionListener;Lcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/session/SettledListener;Lcom/honeyspace/common/utils/UserUnlockSource;Z)V

    return-object v13
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/session/InputSession;
    .locals 13

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->inputMonitorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->inputConsumersProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/util/List;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->listenerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/gesture/session/ActionListener;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->regionPositionProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/gesture/region/RegionPosition;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->deviceStateProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/gesture/entity/DeviceState;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->taskbarSizeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->isSpayRegionProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->settledListenerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/gesture/session/SettledListener;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->userUnlockSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/common/utils/UserUnlockSource;

    iget-object p0, p0, Lcom/honeyspace/gesture/session/InputSession_Factory;->isOverviewDisabledProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    invoke-static/range {v1 .. v12}, Lcom/honeyspace/gesture/session/InputSession_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;Ljava/util/List;Lcom/honeyspace/gesture/session/ActionListener;Lcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/session/SettledListener;Lcom/honeyspace/common/utils/UserUnlockSource;Z)Lcom/honeyspace/gesture/session/InputSession;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/InputSession_Factory;->get()Lcom/honeyspace/gesture/session/InputSession;

    move-result-object p0

    return-object p0
.end method
