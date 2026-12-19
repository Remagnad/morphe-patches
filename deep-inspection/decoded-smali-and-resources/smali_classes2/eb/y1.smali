.class public final Leb/y1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/y1;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Leb/y1;

    iget-object p0, p0, Leb/y1;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-direct {v0, p0, p2}, Leb/y1;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Leb/y1;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/y1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/y1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/y1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Leb/y1;->e:I

    const/4 v2, 0x1

    iget-object v3, p0, Leb/y1;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Leb/y1;->h:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/y1;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    const-string v1, "getScrollJob()"

    invoke-static {v3, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Leb/y1;->h:Ljava/lang/Object;

    iput v2, p0, Leb/y1;->e:I

    const-wide/16 v4, 0x1f4

    invoke-static {v4, v5, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    move-object p0, p1

    :goto_0
    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p0

    sget-object p1, Lmm/n;->a:Lmm/n;

    if-eqz p0, :cond_6

    iget p0, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->j:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_6

    if-eqz p0, :cond_4

    if-eq p0, v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollRight()Z

    iput v0, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->i:I

    goto :goto_1

    :cond_4
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->scrollLeft()Z

    iput v0, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->i:I

    :goto_1
    iput v0, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->j:I

    iget-object p0, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->l:Lkotlinx/coroutines/Job;

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-static {p0, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_5
    iput-object v0, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->l:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->c(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;)Lkotlinx/coroutines/Job;

    move-result-object p0

    iput-object p0, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->l:Lkotlinx/coroutines/Job;

    :cond_6
    return-object p1
.end method
