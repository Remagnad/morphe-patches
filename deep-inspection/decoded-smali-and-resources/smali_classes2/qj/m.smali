.class public final Lqj/m;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;)V
    .locals 0

    iput-object p1, p0, Lqj/m;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.samsung.android.app.cocktailbarservice.action.COCKTAIL_BAR_COCKTAIL_UNINSTALLED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "Edge.UninstallPanels"

    const-string p2, "Received message : ACTION_COCKTAIL_BAR_COCKTAIL_UNINSTALLED"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lqj/m;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "EG_113"

    const-string v0, "EG_1163"

    invoke-static {p1, p2, v0}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h()Ljava/util/ArrayList;

    move-result-object p1

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p2, Ltj/f;->h:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    iput-object p1, p2, Ltj/f;->h:Ljava/util/ArrayList;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/UninstallPanels;->e:Ltj/f;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ltj/f;->getItemCount()I

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_2
    return-void
.end method
