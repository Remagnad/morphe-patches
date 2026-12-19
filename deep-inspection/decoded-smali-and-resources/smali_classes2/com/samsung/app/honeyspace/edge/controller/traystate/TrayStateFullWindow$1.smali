.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lhk/o;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->showDataTransConfirmDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getClickedBtn(Z)V
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->m(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)Ltk/c;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "confirmed"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object p1, p1, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v2, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v3, "setDataTransConfirmed"

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->n(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;->m(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateFullWindow;)Ltk/c;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v3, "time"

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v1, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v2, "updateTime"

    invoke-virtual {p0, v1, v2, v0, p1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    :goto_0
    return-void
.end method

.method public onDismiss()V
    .locals 0

    return-void
.end method
