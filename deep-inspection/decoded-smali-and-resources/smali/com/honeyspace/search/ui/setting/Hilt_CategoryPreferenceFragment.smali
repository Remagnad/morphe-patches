.class public abstract Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;
.super Landroidx/preference/PreferenceFragmentCompat;
.source "SourceFile"

# interfaces
.implements Ldagger/hilt/internal/GeneratedComponentManagerHolder;


# instance fields
.field public final A:Ljava/lang/Object;

.field public B:Z

.field public x:Landroid/content/ContextWrapper;

.field public y:Z

.field public volatile z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/preference/PreferenceFragmentCompat;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->A:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->B:Z

    return-void
.end method


# virtual methods
.method public final componentManager()Ldagger/hilt/internal/GeneratedComponentManager;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->A:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    if-nez v1, :cond_0

    new-instance v1, Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/FragmentComponentManager;-><init>(Landroidx/fragment/app/Fragment;)V

    iput-object v1, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    return-object p0
.end method

.method public final generatedComponent()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->A:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    if-nez v1, :cond_0

    new-instance v1, Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/FragmentComponentManager;-><init>(Landroidx/fragment/app/Fragment;)V

    iput-object v1, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->z:Ldagger/hilt/android/internal/managers/FragmentComponentManager;

    invoke-virtual {p0}, Ldagger/hilt/android/internal/managers/FragmentComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->y:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->o()V

    iget-object p0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->x:Landroid/content/ContextWrapper;

    return-object p0
.end method

.method public final getDefaultViewModelProviderFactory()Landroidx/lifecycle/ViewModelProvider$Factory;
    .locals 1

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->getDefaultViewModelProviderFactory()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object v0

    invoke-static {p0, v0}, Ldagger/hilt/android/internal/lifecycle/DefaultViewModelFactories;->getFragmentFactory(Landroidx/fragment/app/Fragment;Landroidx/lifecycle/ViewModelProvider$Factory;)Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object p0

    return-object p0
.end method

.method public final o()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->x:Landroid/content/ContextWrapper;

    if-nez v0, :cond_0

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0}, Ldagger/hilt/android/internal/managers/FragmentComponentManager;->createContextWrapper(Landroid/content/Context;Landroidx/fragment/app/Fragment;)Landroid/content/ContextWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->x:Landroid/content/ContextWrapper;

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/flags/FragmentGetContextFix;->isFragmentGetContextFixDisabled(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->y:Z

    :cond_0
    return-void
.end method

.method public final onAttach(Landroid/app/Activity;)V
    .locals 2

    .line 4
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/app/Activity;)V

    .line 5
    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->x:Landroid/content/ContextWrapper;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {v0}, Ldagger/hilt/android/internal/managers/FragmentComponentManager;->findActivity(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    const-string v0, "onAttach called multiple times with different Context! Hilt Fragments should not be retained."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Ldagger/hilt/internal/Preconditions;->checkState(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 6
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->o()V

    .line 7
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->p()V

    return-void
.end method

.method public final onAttach(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->o()V

    .line 3
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->p()V

    return-void
.end method

.method public final onGetLayoutInflater(Landroid/os/Bundle;)Landroid/view/LayoutInflater;
    .locals 0

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onGetLayoutInflater(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1, p0}, Ldagger/hilt/android/internal/managers/FragmentComponentManager;->createContextWrapper(Landroid/view/LayoutInflater;Landroidx/fragment/app/Fragment;)Landroid/content/ContextWrapper;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/LayoutInflater;->cloneInContext(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    return-object p0
.end method

.method public final p()V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->B:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->B:Z

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lca/g;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    check-cast v0, Lgl/l;

    iget-object v0, v0, Lgl/l;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->u0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf9/p1;

    iput-object v1, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->searchableManager:Lf9/p1;

    iget-object v1, v0, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v1, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v1, v0, Lgl/t;->j0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf9/k2;

    iput-object v1, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->sharedPreferenceManager:Lf9/k2;

    iget-object v0, v0, Lgl/t;->I2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lca/m;

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->searchBranchManager:Lca/m;

    :cond_0
    return-void
.end method
