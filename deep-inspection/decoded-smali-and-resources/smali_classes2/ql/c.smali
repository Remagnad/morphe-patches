.class public final Lql/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lkotlinx/coroutines/CoroutineScope;

.field public final h:Ly8/b;

.field public final i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final j:Ljava/lang/String;

.field public k:Lql/d;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lx8/d;Ly8/b;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "applicationScope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "togglePanel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "oneUiSpaceAccessor"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lql/c;->e:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lql/c;->h:Ly8/b;

    iput-object p5, p0, Lql/c;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const-string p4, "PreviewWindowEventHandler"

    iput-object p4, p0, Lql/c;->j:Ljava/lang/String;

    new-instance p4, Lql/b;

    const/4 p5, 0x0

    invoke-direct {p4, p0, p5}, Lql/b;-><init>(Lql/c;Lkotlin/coroutines/Continuation;)V

    invoke-static {p3, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static d(Landroid/view/View;)I
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lyc/g;

    if-eqz v0, :cond_0

    check-cast p0, Lyc/g;

    iget-object p0, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_0

    :cond_0
    instance-of v0, p0, Lfc/i;

    if-eqz v0, :cond_1

    check-cast p0, Lfc/i;

    invoke-virtual {p0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_2

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p0}, Lql/c;->e()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NDEX] createPanel - isNewDex("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lql/c;->k:Lql/d;

    if-eqz v0, :cond_8

    iget-object v0, v0, Lql/d;->i:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View;

    instance-of v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/MoreTaskRecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-static {v3, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/view/View;

    instance-of v2, v3, Lcom/honeyspace/ui/honeypots/hotseat/presentation/MoreTaskRecyclerView;

    if-eq v1, v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lql/c;->d(Landroid/view/View;)I

    move-result v0

    invoke-static {p1}, Lql/c;->d(Landroid/view/View;)I

    move-result v1

    if-eq v0, v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_6

    iget-object v0, p0, Lql/c;->k:Lql/d;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lql/d;->destroy()V

    :cond_5
    invoke-virtual {p0, p1}, Lql/c;->b(Landroid/view/View;)V

    goto :goto_4

    :cond_6
    iget-object p0, p0, Lql/c;->k:Lql/d;

    if-nez p0, :cond_7

    goto :goto_2

    :cond_7
    iput-object p1, p0, Lql/d;->i:Landroid/view/View;

    :goto_2
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->recreate()V

    goto :goto_4

    :cond_8
    :goto_3
    invoke-virtual {p0, p1}, Lql/c;->b(Landroid/view/View;)V

    :cond_9
    :goto_4
    return-void
.end method

.method public final b(Landroid/view/View;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lql/d;

    invoke-virtual {v0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v2

    if-eqz v2, :cond_1

    const/16 v3, 0x7d8

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "context.createWindowCont\u2026       null\n            )"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/presentation/MoreTaskRecyclerView;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->USER_DEFINE:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->ABOVE_TASKBAR:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    :goto_0
    iget-object v3, p0, Lql/c;->h:Ly8/b;

    invoke-direct {v1, v0, v3, v2}, Lql/d;-><init>(Landroid/content/Context;Ly8/b;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;)V

    iput-object p1, v1, Lql/d;->i:Landroid/view/View;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/PanelWindow;->create()V

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/PanelWindow;->attach()V

    iput-object v1, p0, Lql/c;->k:Lql/d;

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final c(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p0}, Lql/c;->e()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NDEX] destroyPanel - isNewDex("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p1, :cond_1

    iget-object p1, p0, Lql/c;->k:Lql/d;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lql/d;->destroy()V

    :cond_0
    iput-object v0, p0, Lql/c;->k:Lql/d;

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lql/c;->k:Lql/d;

    if-eqz v1, :cond_2

    iget-object v2, v1, Lql/d;->i:Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object v2, v0

    :goto_0
    if-ne p1, v2, :cond_4

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lql/d;->destroy()V

    :cond_3
    iput-object v0, p0, Lql/c;->k:Lql/d;

    :cond_4
    :goto_1
    return-void
.end method

.method public final e()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getSYSTEM_SETTINGS_NEW_DEX()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    iget-object p0, p0, Lql/c;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lql/c;->j:Ljava/lang/String;

    return-object p0
.end method
