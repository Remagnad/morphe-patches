.class public final Leb/z0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcb/n;

.field public final synthetic i:Lhb/i0;

.field public final synthetic j:Lbb/g;


# direct methods
.method public constructor <init>(Lcb/n;Lhb/i0;Lbb/g;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/z0;->h:Lcb/n;

    iput-object p2, p0, Leb/z0;->i:Lhb/i0;

    iput-object p3, p0, Leb/z0;->j:Lbb/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Leb/z0;

    iget-object v0, p0, Leb/z0;->i:Lhb/i0;

    iget-object v1, p0, Leb/z0;->j:Lbb/g;

    iget-object p0, p0, Leb/z0;->h:Lcb/n;

    invoke-direct {p1, p0, v0, v1, p2}, Leb/z0;-><init>(Lcb/n;Lhb/i0;Lbb/g;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/z0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/z0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/z0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Leb/z0;->e:I

    iget-object v2, p0, Leb/z0;->h:Lcb/n;

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;

    invoke-virtual {v2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    iget-object v5, p0, Leb/z0;->i:Lhb/i0;

    iget v6, v5, Lhb/i0;->i:I

    invoke-direct {p1, v1, v6}, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    invoke-virtual {v5}, Lhb/i0;->X()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v1

    const-string v5, "AddLockedAppFromFolder"

    invoke-static {v1, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    if-eqz v1, :cond_3

    iput v3, p0, Leb/z0;->e:I

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, p0, Leb/z0;->j:Lbb/g;

    if-eqz p1, :cond_4

    iget-object p1, p1, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getRemoveItem()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v1, Lcom/honeyspace/sdk/source/entity/FolderItem$RemoveItem;

    invoke-virtual {v2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/honeyspace/sdk/source/entity/FolderItem$RemoveItem;-><init>(IZILkotlin/jvm/internal/f;)V

    iput v4, p0, Leb/z0;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
