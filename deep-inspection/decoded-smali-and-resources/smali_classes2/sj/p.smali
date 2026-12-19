.class public final Lsj/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;)V
    .locals 0

    iput-object p1, p0, Lsj/p;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object p0, p0, Lsj/p;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_2

    :try_start_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->H:Lsj/q;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->I:Lsj/q;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_1
    new-instance v0, Lsj/q;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    invoke-direct {v0, v3, p0, v4}, Lsj/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->H:Lsj/q;

    new-instance v0, Lsj/q;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->F:Ljava/lang/String;

    invoke-direct {v0, v2, p0, v4}, Lsj/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->I:Lsj/q;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->H:Lsj/q;

    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v4, v3, [Ljava/lang/Void;

    invoke-virtual {v0, v2, v4}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->I:Lsj/q;

    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v4, v3, [Ljava/lang/Void;

    invoke-virtual {v0, v2, v4}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->q:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->t:Landroid/view/ViewGroup;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x2

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->e:I

    goto :goto_3

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->k()V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->q:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->t:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iput v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/PanelSearchActivity;->e:I

    :goto_3
    return-void
.end method
