.class public final Lcom/sec/android/app/launcher/proxy/ProxyActivityStarter;
.super Landroid/app/Activity;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lrl/b;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "ProxyActivityStarter"

    iput-object v0, p0, Lcom/sec/android/app/launcher/proxy/ProxyActivityStarter;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/proxy/ProxyActivityStarter;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    invoke-virtual {p0}, Landroid/app/Activity;->finishAndRemoveTask()V

    iget-object v0, p0, Lcom/sec/android/app/launcher/proxy/ProxyActivityStarter;->h:Lrl/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v2, v0, Lrl/b;->i:I

    if-ne p1, v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    :try_start_0
    iget-object p1, v0, Lrl/b;->h:Landroid/app/PendingIntent;

    if-eqz p1, :cond_1

    invoke-virtual {p1, p0, p2, p3}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unable to send back result "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_1
    invoke-virtual {p0, v1, v1}, Landroid/app/Activity;->semOverridePendingTransition(II)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 12

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setVisible(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "start-activity-params"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lrl/b;

    iput-object v1, p0, Lcom/sec/android/app/launcher/proxy/ProxyActivityStarter;->h:Lrl/b;

    if-nez v1, :cond_0

    const-string p1, "Proxy activity started without params"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finishAndRemoveTask()V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    return-void

    :cond_1
    const/16 p1, 0x25a

    iget v1, v1, Lrl/b;->i:I

    if-ne v1, p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    move p1, v0

    :goto_0
    if-nez p1, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v1, -0x80000000

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_3
    iget-object p1, p0, Lcom/sec/android/app/launcher/proxy/ProxyActivityStarter;->h:Lrl/b;

    if-eqz p1, :cond_6

    :try_start_0
    iget-object v1, p1, Lrl/b;->j:Landroid/content/Intent;

    if-eqz v1, :cond_4

    iget v2, p1, Lrl/b;->i:I

    iget-object v3, p1, Lrl/b;->p:Landroid/os/Bundle;

    invoke-virtual {p0, v1, v2, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V

    return-void

    :cond_4
    iget-object v5, p1, Lrl/b;->k:Landroid/content/IntentSender;

    if-eqz v5, :cond_6

    iget v6, p1, Lrl/b;->i:I

    iget-object v7, p1, Lrl/b;->l:Landroid/content/Intent;

    iget v8, p1, Lrl/b;->m:I

    iget v9, p1, Lrl/b;->n:I

    iget v10, p1, Lrl/b;->o:I

    iget-object v11, p1, Lrl/b;->p:Landroid/os/Bundle;

    move-object v4, p0

    invoke-virtual/range {v4 .. v11}, Landroid/app/Activity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    :try_start_1
    iget-object v1, p1, Lrl/b;->h:Landroid/app/PendingIntent;

    if-eqz v1, :cond_5

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v0, v2}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_1
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to send back result "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_5
    :goto_1
    const-string p1, "Exception occurred while starting proxyActivityStarter"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    invoke-virtual {p0}, Landroid/app/Activity;->finishAndRemoveTask()V

    return-void
.end method
