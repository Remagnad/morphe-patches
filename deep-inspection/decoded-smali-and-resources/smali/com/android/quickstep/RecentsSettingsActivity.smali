.class public final Lcom/android/quickstep/RecentsSettingsActivity;
.super Lx4/b;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# instance fields
.field public final j:Lcl/i;

.field public k:Ljl/d;

.field public overviewEventHandler:Lcom/honeyspace/recents/OverviewEventHandler;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lx4/b;-><init>()V

    new-instance v0, Lcl/i;

    invoke-direct {v0}, Lcl/i;-><init>()V

    iput-object v0, p0, Lcom/android/quickstep/RecentsSettingsActivity;->j:Lcl/i;

    return-void
.end method


# virtual methods
.method public final onBackPressed()V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->finishAfterTransition()V

    iget-object p0, p0, Lcom/android/quickstep/RecentsSettingsActivity;->overviewEventHandler:Lcom/honeyspace/recents/OverviewEventHandler;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/recents/OverviewEventHandler;->sendInitBeforeEvent(Z)V

    return-void

    :cond_0
    const-string p0, "overviewEventHandler"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0149

    invoke-static {p0, p1}, Landroidx/databinding/DataBindingUtil;->setContentView(Landroid/app/Activity;I)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    const-string v0, "setContentView(this, R.l\u2026ecents_settings_activity)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljl/d;

    iput-object p1, p0, Lcom/android/quickstep/RecentsSettingsActivity;->k:Ljl/d;

    iget-object p1, p1, Ljl/d;->h:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lf/b;->n(Z)V

    :cond_0
    const p1, 0x7f130222

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(I)V

    const p1, 0x7f0a0142

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    :goto_0
    iget-object p1, p0, Lcom/android/quickstep/RecentsSettingsActivity;->k:Ljl/d;

    if-eqz p1, :cond_2

    iget-object p1, p1, Ljl/d;->e:Landroid/widget/FrameLayout;

    const-string v0, "binding.overviewSettings"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/quickstep/RecentsSettingsActivity;->j:Lcl/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p1}, Lcl/i;->a(Landroid/app/Activity;Landroid/view/View;)V

    return-void

    :cond_2
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroidx/activity/i;->getOnBackPressedDispatcher()Landroidx/activity/p;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/activity/p;->b()V

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method
