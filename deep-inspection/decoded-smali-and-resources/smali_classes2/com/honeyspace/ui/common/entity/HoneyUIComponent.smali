.class public abstract Lcom/honeyspace/ui/common/entity/HoneyUIComponent;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/LifecycleOwner;
.implements Landroidx/lifecycle/HasDefaultViewModelProviderFactory;
.implements Landroidx/lifecycle/ViewModelStoreOwner;


# instance fields
.field private _viewModelStore:Landroidx/lifecycle/ViewModelStore;

.field private lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

.field private final retainViewModel:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

.field public spaceViewModelStoreOwner:Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public viewModelFactory:Landroidx/lifecycle/ViewModelProvider$Factory;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final viewModelStoreDelegate$delegate:Lmm/d;

.field public viewModelStoreParent:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V
    .locals 1

    const-string v0, "retainViewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->retainViewModel:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    new-instance p1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$viewModelStoreDelegate$2;-><init>(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->viewModelStoreDelegate$delegate:Lmm/d;

    new-instance p1, Landroidx/lifecycle/LifecycleRegistry;

    invoke-direct {p1, p0}, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v0, Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method

.method public static final synthetic access$createViewModelStore(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Landroidx/lifecycle/ViewModelStore;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->createViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getHoneyScreen(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Lcom/honeyspace/ui/common/entity/HoneyUIComponent;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getHoneyScreen()Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getRetainViewModel$p(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->retainViewModel:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    return-object p0
.end method

.method public static final synthetic access$get_viewModelStore$p(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)Landroidx/lifecycle/ViewModelStore;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->_viewModelStore:Landroidx/lifecycle/ViewModelStore;

    return-object p0
.end method

.method private final createViewModelStore()Landroidx/lifecycle/ViewModelStore;
    .locals 1

    new-instance v0, Landroidx/lifecycle/ViewModelStore;

    invoke-direct {v0}, Landroidx/lifecycle/ViewModelStore;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->_viewModelStore:Landroidx/lifecycle/ViewModelStore;

    return-object v0
.end method

.method private final getHoneyScreen()Lcom/honeyspace/ui/common/entity/HoneyUIComponent;
    .locals 1

    check-cast p0, Lcom/honeyspace/sdk/Honey;

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyUIComponent"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    return-object p0
.end method

.method private final getViewModelStoreDelegate()Landroidx/lifecycle/ViewModelStore;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->viewModelStoreDelegate$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/ViewModelStore;

    return-object p0
.end method


# virtual methods
.method public getDefaultViewModelProviderFactory()Landroidx/lifecycle/ViewModelProvider$Factory;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelFactory()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getLifecycle()Landroidx/lifecycle/LifecycleRegistry;

    move-result-object p0

    return-object p0
.end method

.method public getLifecycle()Landroidx/lifecycle/LifecycleRegistry;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    return-object p0
.end method

.method public final getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->spaceViewModelStoreOwner:Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "spaceViewModelStoreOwner"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getViewModelFactory()Landroidx/lifecycle/ViewModelProvider$Factory;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->viewModelFactory:Landroidx/lifecycle/ViewModelProvider$Factory;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "viewModelFactory"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getViewModelStore()Landroidx/lifecycle/ViewModelStore;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelStoreDelegate()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0
.end method

.method public final getViewModelStoreParent()Lcom/honeyspace/ui/common/entity/HoneyUIComponent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->viewModelStoreParent:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "viewModelStoreParent"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onDestroy()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->lifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$onDestroy$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent$onDestroy$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)V

    const-string p0, "viewModelStore clear"

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public final setSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->spaceViewModelStoreOwner:Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    return-void
.end method

.method public final setViewModelFactory(Landroidx/lifecycle/ViewModelProvider$Factory;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->viewModelFactory:Landroidx/lifecycle/ViewModelProvider$Factory;

    return-void
.end method

.method public final setViewModelStoreParent(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->viewModelStoreParent:Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    return-void
.end method
