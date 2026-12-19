.class public final synthetic Lrj/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;I)V
    .locals 0

    iput p2, p0, Lrj/b;->e:I

    iput-object p1, p0, Lrj/b;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget p1, p0, Lrj/b;->e:I

    iget-object p0, p0, Lrj/b;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->e:Landroid/content/Context;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->h:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lhi/a;->M(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    invoke-static {p1, p0}, Lhi/a;->v0(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    :pswitch_1
    sget p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->t:I

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->n()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l()V

    return-void

    :goto_0
    sget p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->t:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "content://com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :try_start_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p2, "clearAppsEdge"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "deleteAppsEdgeData "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.AboutEdgeScreenFragment"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
