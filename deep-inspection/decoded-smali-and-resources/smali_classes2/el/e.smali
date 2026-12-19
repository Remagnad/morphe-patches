.class public final Lel/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;I)V
    .locals 0

    iput p2, p0, Lel/e;->e:I

    iput-object p1, p0, Lel/e;->h:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()V
    .locals 4

    iget-object p0, p0, Lel/e;->h:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;->a(Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;)Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelBrReceiver;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v1, "com.samsung.app.honeyspace.edge.intent.action.SecurityPanel"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;->a(Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;)Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->getProvider()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "panel_pkg_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v0, p0}, Lhi/a;->u0(Landroid/app/PendingIntent;Landroid/content/Context;)V

    return-void
.end method

.method private b()V
    .locals 2

    iget-object p0, p0, Lel/e;->h:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->a(Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;)Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->a(Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;)Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getProvider()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->a(Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;)Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->getProvider()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 0

    iget p1, p0, Lel/e;->e:I

    packed-switch p1, :pswitch_data_0

    invoke-direct {p0}, Lel/e;->b()V

    return-void

    :pswitch_0
    invoke-direct {p0}, Lel/e;->a()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
