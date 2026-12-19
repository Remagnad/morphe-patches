.class Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$6;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->registerAccessibilityStateObserver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$6;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2

    const-string v0, "onChange() "

    const-string v1, "Edge.CocktailBarUiController"

    invoke-static {v0, p1, v1}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$6;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object p1

    iget-object v0, p1, Lhk/a;->a:Landroid/view/accessibility/AccessibilityManager;

    invoke-static {v0}, Lhi/a;->Q0(Landroid/view/accessibility/AccessibilityManager;)Z

    move-result v0

    iput-boolean v0, p1, Lhk/a;->b:Z

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$6;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object p1

    iget-object v0, p1, Lhk/a;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_accessibility_services"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "com.samsung.accessibility.universalswitch.UniversalSwitchService"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p1, Lhk/a;->c:Z

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$6;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->h(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setTriggerClickListener()V

    return-void
.end method
