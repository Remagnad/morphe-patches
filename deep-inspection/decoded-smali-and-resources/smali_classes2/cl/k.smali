.class public final synthetic Lcl/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lp3/k;
.implements Lcom/samsung/lib/edge/frameworkreflector/RemoteViewsReflector$OnClickHandler;


# instance fields
.field public final synthetic e:Lcl/m;


# direct methods
.method public synthetic constructor <init>(Lcl/m;)V
    .locals 0

    iput-object p1, p0, Lcl/k;->e:Lcl/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 12

    iget-object p0, p0, Lcl/k;->e:Lcl/m;

    iget v0, p0, Lcl/m;->r:I

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    const-string v4, "m"

    if-gtz v0, :cond_0

    const-string v0, "onRefresh: no target"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v1, v2}, Lcl/m;->n(J)V

    iput v3, p0, Lcl/m;->r:I

    goto :goto_0

    :cond_0
    const-string v0, "EG_0001"

    iget-object v5, p0, Lcl/f;->a:Landroid/content/Context;

    invoke-static {v5, v0}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->sendEventLogWithoutSI(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Lcl/m;->n:Landroid/util/SparseArray;

    iget v6, p0, Lcl/m;->r:I

    invoke-virtual {v0, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    iput v3, p0, Lcl/m;->r:I

    if-nez v0, :cond_1

    const-string v0, "onRefresh: null intent"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v1, v2}, Lcl/m;->n(J)V

    goto :goto_0

    :cond_1
    :try_start_0
    iget-object v1, p0, Lcl/f;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v6

    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    const/high16 v8, 0x10000000

    const/high16 v9, 0x10000000

    const/4 v10, 0x0

    invoke-static {v5}, Lhi/a;->y(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v11

    move-object v5, v1

    invoke-virtual/range {v5 .. v11}, Landroid/content/Context;->startIntentSender(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V

    const-wide/16 v0, 0xdac

    invoke-virtual {p0, v0, v1}, Lcl/m;->n(J)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "Cannot send pending intent due to unknown exception: "

    invoke-static {v4, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p0

    const-string v0, "Cannot send pending intent: "

    invoke-static {v4, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public final onClickHandler(Landroid/view/View;Landroid/app/PendingIntent;Landroid/content/Intent;)Z
    .locals 4

    const-string v0, "m"

    const-string v1, "RemoteViewsReflector.OnClickHandler: "

    iget-object p0, p0, Lcl/k;->e:Lcl/m;

    iget-object v2, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-static {v2}, Lhi/a;->H(Lcom/samsung/android/cocktailbar/Cocktail;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "EG_0006"

    iget-object p0, p0, Lcl/f;->a:Landroid/content/Context;

    invoke-static {p0, v3, v2}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->sendEventLogWithoutSI(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {p0}, Lhi/a;->z(Landroid/content/Context;)I

    move-result p0

    if-eqz p3, :cond_0

    const-string v2, "sem_focused_uid"

    invoke-virtual {p3, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    :try_start_1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p2, p0, p3}, Lhi/a;->c1(Landroid/app/PendingIntent;Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p0, 0x1

    goto :goto_2

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    const/4 p0, 0x0

    :goto_2
    return p0
.end method
