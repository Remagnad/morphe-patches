.class public final Leb/x1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;

.field public final synthetic j:Lcom/honeyspace/ui/common/drag/DragInfo;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/x1;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;

    iput-object p2, p0, Leb/x1;->j:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Leb/x1;

    iget-object v1, p0, Leb/x1;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;

    iget-object p0, p0, Leb/x1;->j:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-direct {v0, v1, p0, p2}, Leb/x1;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Leb/x1;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/x1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/x1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/x1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Leb/x1;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Leb/x1;->h:Ljava/lang/Object;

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

    iget-object p1, p0, Leb/x1;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    iput-object p1, p0, Leb/x1;->h:Ljava/lang/Object;

    iput v2, p0, Leb/x1;->e:I

    const-wide/16 v1, 0x15e

    invoke-static {v1, v2, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Leb/x1;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;

    const-string v0, "exit open folder by exit job"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->h:Lkotlinx/coroutines/Job;

    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    iget-object p0, p0, Leb/x1;->j:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    new-instance v1, Lr9/b;

    const/16 v3, 0xf

    invoke-direct {v1, v3, p1}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v2, v1}, Lhb/i0;->q(Ljava/util/ArrayList;Lum/a;)V

    :cond_4
    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    if-eqz v0, :cond_5

    iget-boolean p1, p1, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->j:Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v0, p0, p1}, Lhb/i0;->E0(IZ)V

    :cond_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
