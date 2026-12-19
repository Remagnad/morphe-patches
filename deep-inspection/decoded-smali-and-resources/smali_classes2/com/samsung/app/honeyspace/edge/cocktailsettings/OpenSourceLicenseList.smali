.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;
.super Landroidx/appcompat/app/a;
.source "SourceFile"


# instance fields
.field public final e:Ljava/util/ArrayList;

.field public h:Landroid/widget/ListView;

.field public i:Lqj/j;

.field public j:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/appcompat/app/a;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->e:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d00fc

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(I)V

    const p1, 0x7f0a060e

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    const v0, 0x7f0603fc

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lf/b;->n(Z)V

    :cond_0
    const p1, 0x7f0a0128

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->a(Landroid/content/Context;Landroid/view/View;)V

    const p1, 0x7f0a0399

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->h:Landroid/widget/ListView;

    const p1, 0x7f0a0412

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->j:Landroid/widget/ProgressBar;

    new-instance p1, Lqj/j;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lqj/j;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->i:Lqj/j;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->h:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public final onPause()V
    .locals 2

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPause()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->i:Lqj/j;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->h:Landroid/widget/ListView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->j:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final onResume()V
    .locals 3

    invoke-super {p0}, Landroidx/fragment/app/d0;->onResume()V

    invoke-static {p0}, Lhk/y;->i(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    monitor-enter p0

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lqj/g;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lqj/g;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
