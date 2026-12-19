.class public final Ljc/y0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public h:Ljava/lang/Iterable;

.field public i:Ljava/util/Iterator;

.field public j:Lfc/i;

.field public k:I

.field public l:I

.field public final synthetic m:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final synthetic n:Lum/a;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lum/a;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljc/y0;->m:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object p2, p0, Ljc/y0;->n:Lum/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Ljc/y0;

    iget-object v0, p0, Ljc/y0;->m:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object p0, p0, Ljc/y0;->n:Lum/a;

    invoke-direct {p1, v0, p0, p2}, Ljc/y0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lum/a;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/y0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/y0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/y0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ljc/y0;->l:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget v1, p0, Ljc/y0;->k:I

    iget-object v4, p0, Ljc/y0;->j:Lfc/i;

    iget-object v5, p0, Ljc/y0;->i:Ljava/util/Iterator;

    iget-object v6, p0, Ljc/y0;->h:Ljava/lang/Iterable;

    iget-object v7, p0, Ljc/y0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ljc/y0;->m:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v7, p1

    move-object v6, v1

    move p1, v2

    move-object v5, v4

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v4, p1, 0x1

    if-ltz p1, :cond_6

    check-cast v1, Lfc/i;

    invoke-virtual {v1, p1}, Lfc/i;->d(I)V

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    const/4 v8, -0x1

    if-eq p1, v8, :cond_4

    iget-object p1, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    iput-object v7, p0, Ljc/y0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v6, p0, Ljc/y0;->h:Ljava/lang/Iterable;

    iput-object v5, p0, Ljc/y0;->i:Ljava/util/Iterator;

    iput-object v1, p0, Ljc/y0;->j:Lfc/i;

    iput v4, p0, Ljc/y0;->k:I

    iput v3, p0, Ljc/y0;->l:I

    check-cast p1, Ldc/m;

    invoke-virtual {p1, v8, p0}, Ldc/m;->d(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    move v10, v4

    move-object v4, v1

    move v1, v10

    :goto_1
    if-eqz p1, :cond_3

    move p1, v1

    move v1, v3

    goto :goto_2

    :cond_3
    move-object v10, v4

    move v4, v1

    move-object v1, v10

    :cond_4
    move p1, v4

    move-object v4, v1

    move v1, v2

    :goto_2
    if-eqz v1, :cond_5

    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    iget v8, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    const/16 v9, 0xc

    invoke-static {v1, v4, v8, v2, v9}, Luh/a;->o0(Lgc/a;Lfc/i;III)V

    goto :goto_0

    :cond_5
    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    iget v8, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    check-cast v1, Ldc/m;

    invoke-virtual {v1, v8, v4}, Ldc/m;->h(ILfc/i;)I

    goto :goto_0

    :cond_6
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_7
    iget-object p0, p0, Ljc/y0;->n:Lum/a;

    if-eqz p0, :cond_8

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_8
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
