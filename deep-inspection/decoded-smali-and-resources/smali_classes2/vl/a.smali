.class public final Lvl/a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public synthetic e:Lcom/honeyspace/sdk/source/entity/OverviewEvent;

.field public synthetic h:Ljava/lang/Integer;

.field public final synthetic i:Lvl/b;


# direct methods
.method public constructor <init>(Lvl/b;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lvl/a;->i:Lvl/b;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Lkotlin/coroutines/Continuation;

    new-instance v0, Lvl/a;

    iget-object p0, p0, Lvl/a;->i:Lvl/b;

    invoke-direct {v0, p0, p3}, Lvl/a;-><init>(Lvl/b;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lvl/a;->e:Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    iput-object p2, v0, Lvl/a;->h:Ljava/lang/Integer;

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lvl/a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lvl/a;->e:Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    iget-object v0, p0, Lvl/a;->h:Ljava/lang/Integer;

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_6

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;

    const/4 v2, 0x0

    iget-object p0, p0, Lvl/a;->i:Lvl/b;

    if-eqz v0, :cond_3

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;->getTriggeredFromAltTab()Z

    move-result p1

    if-nez p1, :cond_1

    return-object v1

    :cond_1
    const-string p1, "[NDEX]Alt + TAB pressed"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lvl/c;

    iget-object v0, p0, Lvl/b;->j:Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/DisplayHelper;->getBuiltInDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v3, p0, Lvl/b;->l:Landroid/content/Context;

    const/16 v4, 0x7d8

    invoke-virtual {v3, v0, v4, v2}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "applicationContext.creat\u2026       null\n            )"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lvl/b;->k:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-direct {p1, v2, v0}, Lvl/c;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Landroid/content/Context;)V

    iput-object p1, p0, Lvl/b;->n:Lvl/c;

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->create()V

    iget-object p0, p0, Lvl/b;->n:Lvl/c;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->attach()V

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    if-eqz v0, :cond_6

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromAltTab()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromHomeKey()Z

    move-result v0

    if-nez v0, :cond_4

    return-object v1

    :cond_4
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromAltTab()Z

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromHomeKey()Z

    move-result p1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[NDEX]Alt + TAB released "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " Home key "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lvl/b;->n:Lvl/c;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->destroy()V

    :cond_5
    iput-object v2, p0, Lvl/b;->n:Lvl/c;

    :cond_6
    :goto_0
    return-object v1
.end method
