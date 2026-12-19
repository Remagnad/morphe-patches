.class public final Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/entity/HoneyPot;",
        ">;"
    }
.end annotation


# instance fields
.field private final accessibilityUtilsProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/AccessibilityUtils;",
            ">;"
        }
    .end annotation
.end field

.field private final backgroundManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundManager;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyDataProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyData;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyFactoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyFactory;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyGeneratedComponentManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;>;"
        }
    .end annotation
.end field

.field private final honeyInfoProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyPotScopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyScreenManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySpaceInfoProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;"
        }
    .end annotation
.end field

.field private final uiLifecycleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/Lifecycle;",
            ">;"
        }
    .end annotation
.end field

.field private final viewModelFactoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModelProvider$Factory;",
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
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModelProvider$Factory;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyFactory;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/AccessibilityUtils;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/Lifecycle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->viewModelFactoryProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyInfoProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyDataProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyFactoryProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyScreenManagerProvider:Ljavax/inject/Provider;

    iput-object p7, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->backgroundManagerProvider:Ljavax/inject/Provider;

    iput-object p8, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeySpaceInfoProvider:Ljavax/inject/Provider;

    iput-object p9, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyPotScopeProvider:Ljavax/inject/Provider;

    iput-object p10, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->accessibilityUtilsProvider:Ljavax/inject/Provider;

    iput-object p11, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->uiLifecycleProvider:Ljavax/inject/Provider;

    iput-object p12, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyGeneratedComponentManagerProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModelProvider$Factory;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyFactory;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyScreenManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/BackgroundManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/AccessibilityUtils;",
            ">;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/Lifecycle;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;>;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            ">;"
        }
    .end annotation

    new-instance v13, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;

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

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v13
.end method

.method public static injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-void
.end method

.method public static injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    return-void
.end method

.method public static injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyData:Lcom/honeyspace/sdk/HoneyData;

    return-void
.end method

.method public static injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;

    return-void
.end method

.method public static injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyGeneratedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-void
.end method

.method public static injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;

    return-void
.end method

.method public static injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyPotScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public static injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-void
.end method

.method public static injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeySpaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-void
.end method

.method public static injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V
    .locals 0
    .annotation runtime Lcom/honeyspace/common/di/qualifier/UiLifeCycle;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/Lifecycle;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->uiLifecycleProvider:Ljavax/inject/Provider;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->spaceViewModelStoreOwnerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->viewModelFactoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyInfoProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    .line 5
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyDataProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyData;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    .line 6
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyFactoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    .line 7
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyScreenManagerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    .line 8
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->backgroundManagerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeySpaceInfoProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    .line 10
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyPotScopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    .line 11
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->accessibilityUtilsProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    .line 12
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->uiLifecycleProvider:Ljavax/inject/Provider;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    .line 13
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->honeyGeneratedComponentManagerProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-void
.end method
