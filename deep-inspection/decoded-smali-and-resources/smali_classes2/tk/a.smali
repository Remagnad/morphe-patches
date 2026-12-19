.class public final synthetic Ltk/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;
.implements Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ltk/c;


# direct methods
.method public synthetic constructor <init>(Ltk/c;I)V
    .locals 0

    iput p2, p0, Ltk/a;->a:I

    iput-object p1, p0, Ltk/a;->b:Ltk/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onResult()V
    .locals 3

    iget v0, p0, Ltk/a;->a:I

    const/4 v1, 0x1

    iget-object p0, p0, Ltk/a;->b:Ltk/c;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Edge.CheckForUpdates"

    const-string v2, "onResult"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Ltk/c;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ltk/c;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    iget-object v2, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/stub/SamsungAccountManager;->unbindService(Landroid/content/Context;)V

    iget-object v0, p0, Ltk/c;->g:Ltk/a;

    if-nez v0, :cond_1

    new-instance v0, Ltk/a;

    invoke-direct {v0, p0, v1}, Ltk/a;-><init>(Ltk/c;I)V

    iput-object v0, p0, Ltk/c;->g:Ltk/a;

    :cond_1
    iget-object v0, p0, Ltk/c;->d:Lcom/honeyspace/common/stub/ExtukManager;

    iget-object v1, p0, Ltk/c;->g:Ltk/a;

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/stub/ExtukManager;->setListener(Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;)V

    iget-object p0, p0, Ltk/c;->d:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-virtual {p0, v2}, Lcom/honeyspace/common/stub/ExtukManager;->bindService(Landroid/content/Context;)V

    :goto_0
    return-void

    :goto_1
    invoke-virtual {p0}, Ltk/c;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object v0, p0, Ltk/c;->d:Lcom/honeyspace/common/stub/ExtukManager;

    iget-object v2, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/stub/ExtukManager;->unbindService(Landroid/content/Context;)V

    invoke-virtual {p0}, Ltk/c;->a()V

    new-instance v0, Lhk/z;

    invoke-direct {v0, v1, p0}, Lhk/z;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Ltk/c;->b:Lhk/z;

    sget-object p0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, p0, v1}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
