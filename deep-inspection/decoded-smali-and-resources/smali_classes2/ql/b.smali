.class public final Lql/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lql/c;


# direct methods
.method public constructor <init>(Lql/c;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lql/b;->h:Lql/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lql/b;

    iget-object p0, p0, Lql/b;->h:Lql/c;

    invoke-direct {v0, p0, p2}, Lql/b;-><init>(Lql/c;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lql/b;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/common/data/PanelStateInfo;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lql/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lql/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lql/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lql/b;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/common/data/PanelStateInfo;

    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getHoneyType()Lcom/honeyspace/sdk/HoneyType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->PREVIEW_WINDOW:Lcom/honeyspace/sdk/HoneyType;

    if-ne v0, v1, :cond_c

    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getState()Lcom/honeyspace/common/data/PanelState;

    move-result-object v0

    sget-object v1, Lql/a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    const-string v2, "anchorView required"

    iget-object p0, p0, Lql/b;->h:Lql/c;

    if-eq v0, v1, :cond_a

    const/4 v1, 0x2

    if-eq v0, v1, :cond_9

    const/4 v1, 0x3

    const/4 v3, 0x0

    if-eq v0, v1, :cond_5

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getAnchorView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lql/c;->k:Lql/d;

    if-eqz p1, :cond_2

    iget-object v3, p1, Lql/d;->i:Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object v3, p1

    :cond_2
    :goto_0
    if-eqz v3, :cond_4

    iget-object p0, p0, Lql/c;->k:Lql/d;

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    iput-object v3, p0, Lql/d;->i:Landroid/view/View;

    :goto_1
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->recreate()V

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_2

    :cond_5
    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getAnchorView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Lql/c;->e()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NDEX] togglePanel - isNewDex("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lql/c;->k:Lql/d;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v3

    :cond_6
    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;

    if-ne v3, v0, :cond_7

    invoke-virtual {p0, p1}, Lql/c;->c(Landroid/view/View;)V

    goto :goto_2

    :cond_7
    invoke-virtual {p0, p1}, Lql/c;->a(Landroid/view/View;)V

    goto :goto_2

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getAnchorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lql/c;->c(Landroid/view/View;)V

    goto :goto_2

    :cond_a
    invoke-virtual {p1}, Lcom/honeyspace/common/data/PanelStateInfo;->getAnchorView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p0, p1}, Lql/c;->a(Landroid/view/View;)V

    goto :goto_2

    :cond_b
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
