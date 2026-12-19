.class public final Lu9/l;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lu9/o;

.field public final synthetic h:Lwh/b;

.field public final synthetic i:Lu9/c;


# direct methods
.method public constructor <init>(Lu9/o;Lwh/b;Lu9/c;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lu9/l;->e:Lu9/o;

    iput-object p2, p0, Lu9/l;->h:Lwh/b;

    iput-object p3, p0, Lu9/l;->i:Lu9/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lu9/l;

    iget-object v0, p0, Lu9/l;->h:Lwh/b;

    iget-object v1, p0, Lu9/l;->i:Lu9/c;

    iget-object p0, p0, Lu9/l;->e:Lu9/o;

    invoke-direct {p1, p0, v0, v1, p2}, Lu9/l;-><init>(Lu9/o;Lwh/b;Lu9/c;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lu9/l;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lu9/l;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lu9/l;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget p1, Lu9/o;->l:I

    iget-object p1, p0, Lu9/l;->e:Lu9/o;

    iget-object v0, p0, Lu9/l;->h:Lwh/b;

    iget-object p0, p0, Lu9/l;->i:Lu9/c;

    invoke-virtual {p1, v0, p0}, Lu9/o;->y(Lwh/b;Lu9/c;)V

    iget-object p0, p1, Lu9/o;->k:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-static {p0, v0, p1, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
