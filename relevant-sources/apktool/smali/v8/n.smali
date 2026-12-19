.class public final Lv8/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Landroid/content/res/Configuration;

.field public h:I

.field public final synthetic i:Lv8/i0;


# direct methods
.method public constructor <init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lv8/n;->i:Lv8/i0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lv8/n;

    iget-object p0, p0, Lv8/n;->i:Lv8/i0;

    invoke-direct {p1, p0, p2}, Lv8/n;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/Intent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lv8/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lv8/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lv8/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lv8/n;->h:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    iget-object v7, p0, Lv8/n;->i:Lv8/i0;

    if-eqz v1, :cond_4

    if-eq v1, v6, :cond_3

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object p0, p0, Lv8/n;->e:Landroid/content/res/Configuration;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Lv8/n;->e:Landroid/content/res/Configuration;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p1, v1

    goto/16 :goto_2

    :cond_2
    iget-object v1, p0, Lv8/n;->e:Landroid/content/res/Configuration;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lv8/n;->e:Landroid/content/res/Configuration;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-static {v7}, Lv8/i0;->e(Lv8/i0;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-static {v7}, Lv8/i0;->f(Lv8/i0;)I

    move-result v1

    iget v8, p1, Landroid/content/res/Configuration;->densityDpi:I

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "ACTION_CONFIGURATION_CHANGED: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v1, p1, Landroid/content/res/Configuration;->densityDpi:I

    invoke-static {v7}, Lv8/i0;->f(Lv8/i0;)I

    move-result v8

    if-eq v1, v8, :cond_8

    sget-object v1, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-static {v7}, Lv8/i0;->e(Lv8/i0;)Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/honeyspace/common/utils/IconBaseInfo;->updateHoneySpaceIconDensity(Landroid/content/Context;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-static {v7, p1}, Lv8/i0;->j(Lv8/i0;Landroid/content/res/Configuration;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v1

    invoke-static {v7, v1}, Lv8/i0;->m(Lv8/i0;I)V

    iput-object p1, p0, Lv8/n;->e:Landroid/content/res/Configuration;

    iput v6, p0, Lv8/n;->h:I

    const-string v1, "changing icon density dpi"

    invoke-virtual {v7, v1, p0}, Lv8/i0;->p(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v1, p1

    :goto_0
    invoke-static {v7}, Lv8/i0;->h(Lv8/i0;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iput-object v1, p0, Lv8/n;->e:Landroid/content/res/Configuration;

    iput v5, p0, Lv8/n;->h:I

    invoke-interface {p1, v2, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_1
    move-object p1, v1

    :cond_7
    iget v1, p1, Landroid/content/res/Configuration;->densityDpi:I

    invoke-static {v7, v1}, Lv8/i0;->n(Lv8/i0;I)V

    :cond_8
    invoke-static {v7, p1}, Lv8/i0;->i(Lv8/i0;Landroid/content/res/Configuration;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget v1, p1, Landroid/content/res/Configuration;->mnc:I

    invoke-static {v7, v1}, Lv8/i0;->l(Lv8/i0;I)V

    iget v1, p1, Landroid/content/res/Configuration;->mcc:I

    invoke-static {v7, v1}, Lv8/i0;->k(Lv8/i0;I)V

    invoke-static {v7}, Lv8/i0;->d(Lv8/i0;)I

    move-result v1

    invoke-static {v7}, Lv8/i0;->c(Lv8/i0;)I

    move-result v5

    const-string v6, "changing network code, mnc: "

    const-string v8, ", mcc: "

    invoke-static {v6, v1, v8, v5}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    iput-object p1, p0, Lv8/n;->e:Landroid/content/res/Configuration;

    iput v4, p0, Lv8/n;->h:I

    invoke-virtual {v7, v1, p0}, Lv8/i0;->p(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_9

    return-object v0

    :cond_9
    :goto_2
    invoke-static {v7}, Lv8/i0;->h(Lv8/i0;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    iput-object p1, p0, Lv8/n;->e:Landroid/content/res/Configuration;

    iput v3, p0, Lv8/n;->h:I

    invoke-interface {v1, v2, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_a

    return-object v0

    :cond_a
    move-object p0, p1

    :goto_3
    move-object p1, p0

    :cond_b
    iget p0, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    invoke-static {v7, p0}, Lv8/i0;->o(Lv8/i0;I)V

    return-object v2
.end method
