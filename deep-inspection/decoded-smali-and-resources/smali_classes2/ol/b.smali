.class public final Lol/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lol/c;


# direct methods
.method public constructor <init>(Lol/c;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lol/b;->h:Lol/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lol/b;

    iget-object p0, p0, Lol/b;->h:Lol/c;

    invoke-direct {v0, p0, p2}, Lol/b;-><init>(Lol/c;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lol/b;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/common/data/PanelStateInfo;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lol/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lol/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lol/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lol/b;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/common/data/PanelStateInfo;

    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getHoneyType()Lcom/honeyspace/sdk/HoneyType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->MORETASKS:Lcom/honeyspace/sdk/HoneyType;

    if-ne v0, v1, :cond_a

    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getState()Lcom/honeyspace/common/data/PanelState;

    move-result-object v0

    sget-object v1, Lol/a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    iget-object p0, p0, Lol/b;->h:Lol/c;

    if-eq v0, v1, :cond_8

    const/4 v1, 0x2

    if-eq v0, v1, :cond_7

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getAnchorView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p0, p0, Lol/c;->k:Lol/d;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    iput-object p1, p0, Lol/d;->j:Landroid/view/View;

    :goto_0
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->recreate()V

    goto/16 :goto_2

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_2

    :cond_3
    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getAnchorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getExtra()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lol/c;->c()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[NDEX] togglePanel - isNewDex("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lol/c;->k:Lol/d;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/PanelWindow;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v1

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    sget-object v2, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;

    if-ne v1, v2, :cond_5

    invoke-virtual {p0}, Lol/c;->b()V

    goto :goto_2

    :cond_5
    if-eqz v0, :cond_a

    if-eqz p1, :cond_6

    invoke-virtual {p0, v0, p1}, Lol/c;->a(Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    goto :goto_2

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    invoke-virtual {p0}, Lol/c;->b()V

    goto :goto_2

    :cond_8
    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getAnchorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getExtra()Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0, v0, p1}, Lol/c;->a(Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    goto :goto_2

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "anchorView required"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
