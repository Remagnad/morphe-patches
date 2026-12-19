.class public final Lhc/q;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/FolderItem;

.field public final synthetic j:Lhc/h0;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/FolderItem;Lhc/h0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/q;->h:Landroid/view/View;

    iput-object p2, p0, Lhc/q;->i:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iput-object p3, p0, Lhc/q;->j:Lhc/h0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lhc/q;

    iget-object v0, p0, Lhc/q;->i:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v1, p0, Lhc/q;->j:Lhc/h0;

    iget-object p0, p0, Lhc/q;->h:Landroid/view/View;

    invoke-direct {p1, p0, v0, v1, p2}, Lhc/q;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/FolderItem;Lhc/h0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/q;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/q;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/q;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lhc/q;->e:I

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

    const/4 p1, 0x2

    new-array p1, p1, [I

    iget-object v1, p0, Lhc/q;->h:Landroid/view/View;

    invoke-virtual {v1, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v1, Lcom/honeyspace/sdk/source/entity/OpenDexDockedFolderData;

    new-instance v3, Landroid/graphics/Point;

    const/4 v4, 0x0

    aget v4, p1, v4

    aget p1, p1, v2

    invoke-direct {v3, v4, p1}, Landroid/graphics/Point;-><init>(II)V

    iget-object p1, p0, Lhc/q;->i:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-direct {v1, p1, v3}, Lcom/honeyspace/sdk/source/entity/OpenDexDockedFolderData;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Landroid/graphics/Point;)V

    iget-object p1, p0, Lhc/q;->j:Lhc/h0;

    iget-object p1, p1, Lhc/h0;->j:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v3, "OpenDexDockedFolder"

    invoke-static {p1, v3}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_2

    iput v2, p0, Lhc/q;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
