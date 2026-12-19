.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;
.super Landroidx/appcompat/app/a;
.source "SourceFile"


# static fields
.field public static final synthetic k:I


# instance fields
.field public e:Landroidx/recyclerview/widget/RecyclerView;

.field public h:Ltj/d;

.field public i:Lf/l;

.field public final j:Lqj/l;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/appcompat/app/a;-><init>()V

    new-instance v0, Lqj/l;

    invoke-direct {v0, p0}, Lqj/l;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->j:Lqj/l;

    return-void
.end method


# virtual methods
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

    new-instance p1, Lf/l;

    invoke-direct {p1, p0}, Lf/l;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->i:Lf/l;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lf/b;->n(Z)V

    :cond_0
    const-string p1, "layout_inflater"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    const p1, 0x7f0d01cd

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(I)V

    new-instance p1, Ltj/d;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->j:Lqj/l;

    invoke-direct {p1, p0, v0}, Ltj/d;-><init>(Landroid/content/Context;Lqj/l;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->h:Ltj/d;

    const p1, 0x7f0a02d8

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->e:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->l1(I)V

    invoke-static {p0}, Lhk/y;->m(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->m1(Z)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->e:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->h:Ltj/d;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->h:Ltj/d;

    iget-object p1, p1, Ltj/d;->k:Landroidx/recyclerview/widget/n0;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/n0;->j(Landroidx/recyclerview/widget/RecyclerView;)V

    const p1, 0x7f0a0128

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RoundedCornerRelativeLayout;->a(Landroid/content/Context;Landroid/view/View;)V

    invoke-static {p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->e:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->h:Ltj/d;

    iget-object v0, v0, Ltj/d;->i:Lr6/c;

    iget-object v0, v0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    invoke-super {p0}, Landroidx/appcompat/app/a;->onDestroy()V

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x102002c

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "EG_112"

    const-string v1, "EG_1001"

    invoke-static {p1, v0, v1}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final onPause()V
    .locals 2

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->h:Ltj/d;

    iget-object v1, v1, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Ltm/a;->v0(Landroid/content/Context;Ljava/util/ArrayList;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->h:Ltj/d;

    iget-object v1, v1, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Lk9/c;->w0(Landroid/content/Context;Ljava/util/ArrayList;)V

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPause()V

    return-void
.end method

.method public final onResume()V
    .locals 2

    invoke-super {p0}, Landroidx/fragment/app/d0;->onResume()V

    invoke-static {p0}, Lhk/y;->i(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->k0(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/ReorderPanels;->h:Ltj/d;

    iput-object v0, v1, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "EG_112"

    invoke-static {p0, v0}, Lgi/k;->R(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
