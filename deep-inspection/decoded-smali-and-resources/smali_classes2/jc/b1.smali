.class public final Ljc/b1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final synthetic i:I

.field public final synthetic j:Lfc/i;

.field public final synthetic k:Lcom/honeyspace/sdk/source/entity/AppItem;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Lcom/honeyspace/sdk/database/field/DisplayType;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILfc/i;Lcom/honeyspace/sdk/source/entity/AppItem;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljc/b1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput p2, p0, Ljc/b1;->i:I

    iput-object p3, p0, Ljc/b1;->j:Lfc/i;

    iput-object p4, p0, Ljc/b1;->k:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput-object p5, p0, Ljc/b1;->l:Ljava/lang/String;

    iput-object p6, p0, Ljc/b1;->m:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance p1, Ljc/b1;

    iget-object v1, p0, Ljc/b1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget v2, p0, Ljc/b1;->i:I

    iget-object v3, p0, Ljc/b1;->j:Lfc/i;

    iget-object v4, p0, Ljc/b1;->k:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v5, p0, Ljc/b1;->l:Ljava/lang/String;

    iget-object v6, p0, Ljc/b1;->m:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object v0, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Ljc/b1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILfc/i;Lcom/honeyspace/sdk/source/entity/AppItem;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/b1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/b1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/b1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ljc/b1;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ljc/b1;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "ChangeDialer"

    invoke-static {p1, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance v1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;

    iget v4, p0, Ljc/b1;->i:I

    const/4 v5, 0x1

    iget-object v3, p0, Ljc/b1;->j:Lfc/i;

    check-cast v3, Lfc/f;

    iget-object v3, v3, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v6

    iget-object v3, p0, Ljc/b1;->k:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v7

    iget-object v8, p0, Ljc/b1;->l:Ljava/lang/String;

    iget-object v9, p0, Ljc/b1;->m:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;-><init>(IZIILjava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    iput v2, p0, Ljc/b1;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
