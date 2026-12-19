.class public final Lsj/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lsj/h;
.implements Landroidx/appcompat/widget/v2;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;)V
    .locals 0

    iput-object p1, p0, Lsj/o;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 2

    iget-object p0, p0, Lsj/o;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->G:Landroid/os/Handler;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->K:Lsj/p;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 4

    iget-object p0, p0, Lsj/o;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    new-instance v1, Lsj/f;

    invoke-direct {v1, p1}, Lsj/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->j(Lsj/f;)V

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->H:Lsj/q;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->I:Lsj/q;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_1
    new-instance v0, Lsj/q;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    invoke-direct {v0, v1, p0, v3}, Lsj/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->H:Lsj/q;

    new-instance v0, Lsj/q;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    invoke-direct {v0, v2, p0, v3}, Lsj/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->I:Lsj/q;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->H:Lsj/q;

    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v3, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v2, v3}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->I:Lsj/q;

    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v3, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v2, v3}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->i:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/SearchView;->clearFocus()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->q:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->t:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->e:I

    new-instance v0, Lsj/f;

    invoke-direct {v0, p1}, Lsj/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->j(Lsj/f;)V

    :cond_2
    return v1
.end method
