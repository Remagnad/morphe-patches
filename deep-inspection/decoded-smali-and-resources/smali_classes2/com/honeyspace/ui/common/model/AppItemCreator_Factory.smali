.class public final Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/model/AppItemCreator;",
        ">;"
    }
.end annotation


# instance fields
.field private final autoInstallsLayoutProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;",
            ">;"
        }
    .end annotation
.end field

.field private final containerDataRetrieverProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            ">;"
        }
    .end annotation
.end field

.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final defaultDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final denyIconDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/DenyIconDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySystemSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;"
        }
    .end annotation
.end field

.field private final iconItemDataCreatorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/IconItemDataCreator;",
            ">;"
        }
    .end annotation
.end field

.field private final installSessionHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/InstallSessionHelper;",
            ">;"
        }
    .end annotation
.end field

.field private final omcOperatorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;",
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


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/IconItemDataCreator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/InstallSessionHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/DenyIconDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->iconItemDataCreatorProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->omcOperatorProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->autoInstallsLayoutProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->honeySystemSourceProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->honeyDataSourceProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->installSessionHelperProvider:Ljavax/inject/Provider;

    iput-object p7, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->containerDataRetrieverProvider:Ljavax/inject/Provider;

    iput-object p8, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->denyIconDataSourceProvider:Ljavax/inject/Provider;

    iput-object p9, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p10, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p11, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->defaultDispatcherProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/IconItemDataCreator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/InstallSessionHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/DenyIconDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;)",
            "Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;"
        }
    .end annotation

    new-instance v12, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v12
.end method

.method public static newInstance()Lcom/honeyspace/ui/common/model/AppItemCreator;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;-><init>()V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/model/AppItemCreator;
    .locals 2

    .line 2
    invoke-static {}, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->newInstance()Lcom/honeyspace/ui/common/model/AppItemCreator;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->iconItemDataCreatorProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectIconItemDataCreator(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/ui/common/model/IconItemDataCreator;)V

    .line 4
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->omcOperatorProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectOmcOperator(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)V

    .line 5
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->autoInstallsLayoutProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectAutoInstallsLayout(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;)V

    .line 6
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->honeySystemSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/HoneySystemSource;)V

    .line 7
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->honeyDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectHoneyDataSource(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    .line 8
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->installSessionHelperProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/InstallSessionHelper;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectInstallSessionHelper(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/ui/common/InstallSessionHelper;)V

    .line 9
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->containerDataRetrieverProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectContainerDataRetriever(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;)V

    .line 10
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->denyIconDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/DenyIconDataSource;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectDenyIconDataSource(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/database/DenyIconDataSource;)V

    .line 11
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectContext(Lcom/honeyspace/ui/common/model/AppItemCreator;Landroid/content/Context;)V

    .line 12
    iget-object v1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectScope(Lcom/honeyspace/ui/common/model/AppItemCreator;Lkotlinx/coroutines/CoroutineScope;)V

    .line 13
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->defaultDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/model/AppItemCreator_MembersInjector;->injectDefaultDispatcher(Lcom/honeyspace/ui/common/model/AppItemCreator;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->get()Lcom/honeyspace/ui/common/model/AppItemCreator;

    move-result-object p0

    return-object p0
.end method
