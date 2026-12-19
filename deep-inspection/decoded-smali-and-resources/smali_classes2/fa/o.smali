.class public final Lfa/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lfa/q;

.field public final synthetic h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lfa/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfa/o;->e:Lfa/q;

    iput-object p2, p0, Lfa/o;->h:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lfa/o;

    iget-object v0, p0, Lfa/o;->e:Lfa/q;

    iget-object p0, p0, Lfa/o;->h:Ljava/lang/String;

    invoke-direct {p1, v0, p0, p2}, Lfa/o;-><init>(Lfa/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfa/o;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfa/o;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfa/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p1, Lcom/honeyspace/common/utils/ApplicationSearchHelper;->INSTANCE:Lcom/honeyspace/common/utils/ApplicationSearchHelper;

    iget-object v0, p0, Lfa/o;->e:Lfa/q;

    iget-object v1, v0, Lfa/q;->e:Landroid/content/Context;

    iget-object v0, v0, Lfa/q;->A:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object p0, p0, Lfa/o;->h:Ljava/lang/String;

    invoke-virtual {p1, v1, p0, v0}, Lcom/honeyspace/common/utils/ApplicationSearchHelper;->getSearchResult(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)Lha/x;

    move-result-object p0

    return-object p0
.end method
