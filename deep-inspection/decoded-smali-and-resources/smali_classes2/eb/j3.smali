.class public final Leb/j3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

.field public final synthetic j:Lcom/honeyspace/ui/common/drag/DragInfo;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/j3;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    iput-object p2, p0, Leb/j3;->j:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Leb/j3;

    iget-object v1, p0, Leb/j3;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    iget-object p0, p0, Leb/j3;->j:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-direct {v0, v1, p0, p2}, Leb/j3;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Leb/j3;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/j3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/j3;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/j3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Leb/j3;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Leb/j3;->h:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/j3;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    iput-object p1, p0, Leb/j3;->h:Ljava/lang/Object;

    iput v2, p0, Leb/j3;->e:I

    const-wide/16 v1, 0x64

    invoke-static {v1, v2, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    iget-object v0, p0, Leb/j3;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    iput-object p1, v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->t:Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    iget-object p0, p0, Leb/j3;->j:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Leb/u1;->getClose()Lum/a;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Lhb/i0;->q(Ljava/util/ArrayList;Lum/a;)V

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
