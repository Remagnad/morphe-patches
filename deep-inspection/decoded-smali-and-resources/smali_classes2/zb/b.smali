.class public final Lzb/b;
.super Lzb/g;
.source "SourceFile"


# instance fields
.field public final C:Landroid/content/Context;

.field public final D:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final E:Lcom/honeyspace/sdk/HoneyScreen;

.field public final F:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final G:Ljava/lang/String;

.field public final H:Lcom/honeyspace/sdk/FinderScreen$Normal;

.field public final I:Lmm/j;

.field public final J:Lcom/honeyspace/common/di/SingletonEntryPoint;

.field public final K:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lxb/g0;Lxb/j0;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V
    .locals 1

    const-string v0, "honeyScreenManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p4, p5}, Lzb/g;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lxb/g0;Lxb/j0;)V

    iput-object p1, p0, Lzb/b;->C:Landroid/content/Context;

    iput-object p2, p0, Lzb/b;->D:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lzb/b;->E:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p6, p0, Lzb/b;->F:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-string p2, "FinderTouchController"

    iput-object p2, p0, Lzb/b;->G:Ljava/lang/String;

    sget-object p2, Lcom/honeyspace/sdk/FinderScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/FinderScreen$Normal;

    iput-object p2, p0, Lzb/b;->H:Lcom/honeyspace/sdk/FinderScreen$Normal;

    new-instance p2, Lzb/a;

    const/4 p3, 0x1

    invoke-direct {p2, p0, p3}, Lzb/a;-><init>(Lzb/b;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lzb/b;->I:Lmm/j;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    const-class p2, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p1, p2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "get(\n        context.get\u2026ryPoint::class.java\n    )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iput-object p1, p0, Lzb/b;->J:Lcom/honeyspace/common/di/SingletonEntryPoint;

    new-instance p1, Lzb/a;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lzb/a;-><init>(Lzb/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lzb/b;->K:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    sget-object v1, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;->Companion:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Companion;->getVERTICAL()Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;

    move-result-object v1

    iget-object v2, p0, Lzb/b;->I:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v3}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x3

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    iget-object v4, p0, Lzb/b;->C:Landroid/content/Context;

    invoke-static {v4}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v1, v3, v4}, Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;-><init>(Lcom/honeyspace/ui/common/touch/TouchDirectionDetector$Direction;IF)V

    iput-object v0, p0, Lzb/g;->s:Lcom/honeyspace/ui/common/touch/TouchDirectionDetector;

    iget-object v0, p0, Lzb/b;->D:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lzb/b;->E:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lzb/b;->K:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getQuickAccessFinder()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    iget-object p0, p0, Lzb/b;->F:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;->getInHome()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    sget-object p0, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/EditLockPopup;->isShown()Z

    move-result p0

    if-nez p0, :cond_3

    const/4 p0, 0x1

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final c()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lzb/b;->H:Lcom/honeyspace/sdk/FinderScreen$Normal;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lzb/b;->G:Ljava/lang/String;

    return-object p0
.end method
