.class public final Landroidx/fragment/app/c0;
.super Landroidx/fragment/app/i0;
.source "SourceFile"

# interfaces
.implements Lo0/d;
.implements Lo0/e;
.implements Ln0/p;
.implements Ln0/q;
.implements Landroidx/lifecycle/ViewModelStoreOwner;
.implements Landroidx/activity/q;
.implements Landroidx/activity/result/i;
.implements Lh3/f;
.implements Landroidx/fragment/app/c1;
.implements Ly0/k;


# instance fields
.field public final synthetic k:Landroidx/fragment/app/d0;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/d0;)V
    .locals 0

    iput-object p1, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-direct {p0, p1}, Landroidx/fragment/app/i0;-><init>(Landroidx/fragment/app/d0;)V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/fragment/app/Fragment;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/fragment/app/d0;->onAttachFragment(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public final addMenuProvider(Ly0/q;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addMenuProvider(Ly0/q;)V

    return-void
.end method

.method public final addOnConfigurationChangedListener(Lx0/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnConfigurationChangedListener(Lx0/a;)V

    return-void
.end method

.method public final addOnMultiWindowModeChangedListener(Lx0/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnMultiWindowModeChangedListener(Lx0/a;)V

    return-void
.end method

.method public final addOnPictureInPictureModeChangedListener(Lx0/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnPictureInPictureModeChangedListener(Lx0/a;)V

    return-void
.end method

.method public final addOnTrimMemoryListener(Lx0/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnTrimMemoryListener(Lx0/a;)V

    return-void
.end method

.method public final b(I)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final c()Z
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getActivityResultRegistry()Landroidx/activity/result/h;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0}, Landroidx/activity/i;->getActivityResultRegistry()Landroidx/activity/result/h;

    move-result-object p0

    return-object p0
.end method

.method public final getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    iget-object p0, p0, Landroidx/fragment/app/d0;->mFragmentLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    return-object p0
.end method

.method public final getOnBackPressedDispatcher()Landroidx/activity/p;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0}, Landroidx/activity/i;->getOnBackPressedDispatcher()Landroidx/activity/p;

    move-result-object p0

    return-object p0
.end method

.method public final getSavedStateRegistry()Lh3/d;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0}, Landroidx/activity/i;->getSavedStateRegistry()Lh3/d;

    move-result-object p0

    return-object p0
.end method

.method public final getViewModelStore()Landroidx/lifecycle/ViewModelStore;
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0}, Landroidx/activity/i;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0
.end method

.method public final removeMenuProvider(Ly0/q;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->removeMenuProvider(Ly0/q;)V

    return-void
.end method

.method public final removeOnConfigurationChangedListener(Lx0/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->removeOnConfigurationChangedListener(Lx0/a;)V

    return-void
.end method

.method public final removeOnMultiWindowModeChangedListener(Lx0/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->removeOnMultiWindowModeChangedListener(Lx0/a;)V

    return-void
.end method

.method public final removeOnPictureInPictureModeChangedListener(Lx0/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->removeOnPictureInPictureModeChangedListener(Lx0/a;)V

    return-void
.end method

.method public final removeOnTrimMemoryListener(Lx0/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/fragment/app/c0;->k:Landroidx/fragment/app/d0;

    invoke-virtual {p0, p1}, Landroidx/activity/i;->removeOnTrimMemoryListener(Lx0/a;)V

    return-void
.end method
