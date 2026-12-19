.class public final Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;",
        ">;"
    }
.end annotation


# instance fields
.field private final applicationScopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final displayStyleRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final globalSettingsDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final gridStyleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySpaceUtilityProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;"
        }
    .end annotation
.end field

.field private final immediateDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final listStyleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;"
        }
    .end annotation
.end field

.field private final slimStyleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;"
        }
    .end annotation
.end field

.field private final stackStyleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;"
        }
    .end annotation
.end field

.field private final taskChangerRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final verticalStyleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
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
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->listStyleProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->gridStyleProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->stackStyleProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->verticalStyleProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->slimStyleProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->honeySpaceUtilityProvider:Ljavax/inject/Provider;

    iput-object p7, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    iput-object p8, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->immediateDispatcherProvider:Ljavax/inject/Provider;

    iput-object p9, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->taskChangerRepositoryProvider:Ljavax/inject/Provider;

    iput-object p10, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->displayStyleRepositoryProvider:Ljavax/inject/Provider;

    iput-object p11, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->applicationScopeProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;)",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;"
        }
    .end annotation

    new-instance v12, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;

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

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v12
.end method

.method public static newInstance(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/common/utils/HoneySpaceUtility;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lkotlinx/coroutines/CoroutineScope;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 13

    new-instance v12, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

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

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/common/utils/HoneySpaceUtility;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v12
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 12

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->listStyleProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->gridStyleProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->stackStyleProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->verticalStyleProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->slimStyleProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->honeySpaceUtilityProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/common/utils/HoneySpaceUtility;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->immediateDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->taskChangerRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->displayStyleRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->applicationScopeProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v11, p0

    check-cast v11, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {v1 .. v11}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->newInstance(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/common/utils/HoneySpaceUtility;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lkotlinx/coroutines/CoroutineScope;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler_Factory;->get()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0
.end method
