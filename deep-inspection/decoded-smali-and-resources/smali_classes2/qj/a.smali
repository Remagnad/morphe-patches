.class public final synthetic Lqj/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;I)V
    .locals 0

    iput p2, p0, Lqj/a;->e:I

    iput-object p1, p0, Lqj/a;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 p2, 0x0

    iget v0, p0, Lqj/a;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lqj/a;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->u:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->M(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->v0(Landroid/content/Context;Landroid/content/Intent;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->w:Ltk/c;

    invoke-virtual {p1, v1}, Ltk/c;->j(Z)V

    iget-object p1, p1, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v2, "clearUpTime"

    invoke-virtual {p1, v0, v2, p2, p2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->w:Ltk/c;

    invoke-virtual {p0, v1}, Ltk/c;->k(Z)V

    return-void

    :pswitch_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->v:Landroid/app/AlertDialog;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    iput-boolean p1, p2, Ltj/a;->j:Z

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    const/4 p2, -0x2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->l:Lf/l;

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    const/16 v0, 0x12c

    int-to-long v0, v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->j:Z

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->k(Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->e:Ltj/a;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void

    :pswitch_2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->v:Landroid/app/AlertDialog;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_2
    return-void

    :goto_0
    if-eqz p1, :cond_3

    sget-boolean v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->A:Z

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_3
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->w:Ltk/c;

    invoke-virtual {p1, v1}, Ltk/c;->k(Z)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->w:Ltk/c;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "time"

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v1, "updateTime"

    invoke-virtual {p0, v0, v1, p2, p1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
