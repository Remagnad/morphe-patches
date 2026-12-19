.class public final Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;
.super Lwb/c;
.source "SourceFile"


# instance fields
.field public final j:Ljava/lang/String;

.field public final k:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final l:Lmm/j;

.field public final m:Lmm/j;

.field public final n:Landroid/content/Intent;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lwb/c;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "6007"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->j:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-class v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-static {p2, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->k:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    new-instance p2, Lwb/a;

    invoke-direct {p2, p0}, Lwb/a;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->l:Lmm/j;

    new-instance p2, Lr9/b;

    const/16 v0, 0x16

    invoke-direct {p2, v0, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->m:Lmm/j;

    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.android.homescreen.settings.HomeScreenSettingsActivity"

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0x8000

    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "Intent().run {\n        s\u2026CTIVITY_CLEAR_TASK)\n    }"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->n:Landroid/content/Intent;

    return-void
.end method

.method public static final synthetic d(Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;)Lwb/b;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->getHomeSettingButtonEntrypoint()Lwb/b;

    move-result-object p0

    return-object p0
.end method

.method private final getHomeSettingButtonEntrypoint()Lwb/b;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lwb/b;

    return-object p0
.end method

.method private final getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreenManager;

    return-object p0
.end method


# virtual methods
.method public getClickEventId()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final getComponentManager()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->k:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-object p0
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 1

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->n:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->setPreviousState(Lcom/honeyspace/sdk/HoneyState;)V

    return-void
.end method
