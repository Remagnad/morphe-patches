.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;
.super Landroidx/appcompat/app/a;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final k:Z


# instance fields
.field public e:Ltj/f;

.field public h:Landroidx/recyclerview/widget/RecyclerView;

.field public i:I

.field public j:Lqj/m;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->k:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/appcompat/app/a;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->i:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->j:Lqj/m;

    return-void
.end method


# virtual methods
.method public final h()Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ltm/a;->k0(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v1}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p0

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v1

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lyj/b;

    invoke-virtual {v2}, Lyj/b;->i()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Lyj/b;->g()I

    move-result v3

    if-ne v3, v1, :cond_0

    sget-boolean v3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->k:Z

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updateList "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lyj/b;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Edge.UninstallPanels"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    iget-object v0, v0, Ltj/f;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lyj/b;

    const-string v0, "Edge.UninstallPanels"

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "EG_113"

    const-string v3, "EG_1161"

    invoke-static {v1, v2, v3}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    invoke-virtual {v1}, Ltj/f;->getItemCount()I

    move-result v1

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->i:I

    invoke-virtual {p1}, Lyj/b;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lyj/b;->a()Ljava/lang/String;

    move-result-object p1

    if-eqz v1, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "package"

    invoke-static {v3, v1, p1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.intent.action.DELETE"

    invoke-direct {v2, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "android.intent.extra.USER"

    const/4 v1, 0x0

    invoke-virtual {v2, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :try_start_0
    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "showUninstallConfirmDialog "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    const-string p0, "Fail to delete cocktail panel because deleteItem was null."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lf/b;->n(Z)V

    :cond_0
    const p1, 0x7f0d01ce

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(I)V

    const p1, 0x7f0a0128

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->a(Landroid/content/Context;Landroid/view/View;)V

    new-instance p1, Ltj/f;

    invoke-direct {p1, p0}, Ltj/f;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    iput-object p0, p1, Ltj/f;->j:Landroid/view/View$OnClickListener;

    const p1, 0x7f0a02d8

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->l1(I)V

    invoke-static {p0}, Lhk/y;->m(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->m1(Z)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "com.samsung.android.app.cocktailbarservice.action.COCKTAIL_BAR_COCKTAIL_UNINSTALLED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->j:Lqj/m;

    if-nez v0, :cond_1

    new-instance v0, Lqj/m;

    invoke-direct {v0, p0}, Lqj/m;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->j:Lqj/m;

    const/4 v1, 0x2

    invoke-virtual {p0, v0, p1, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_1
    invoke-static {p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public final onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->j:Lqj/m;

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->j:Lqj/m;

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    iget-object v0, v0, Ltj/f;->i:Lr6/c;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    :cond_2
    invoke-super {p0}, Landroidx/appcompat/app/a;->onDestroy()V

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x102002c

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "EG_113"

    const-string v1, "EG_1001"

    invoke-static {p1, v0, v1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final onPause()V
    .locals 1

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPause()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    invoke-virtual {v0}, Ltj/f;->getItemCount()I

    move-result v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->i:I

    return-void
.end method

.method public final onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result p0

    return p0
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
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->i:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, v1, Ltj/f;->h:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    iput-object v0, v1, Ltj/f;->h:Ljava/util/ArrayList;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ltj/f;->getItemCount()I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_3
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "EG_113"

    invoke-static {p0, v0}, Lgi/k;->R(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
