.class public final Lcom/honeyspace/core/repository/l;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/core/repository/o;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/o;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/l;->e:Lcom/honeyspace/core/repository/o;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lcom/honeyspace/core/repository/l;

    iget-object p0, p0, Lcom/honeyspace/core/repository/l;->e:Lcom/honeyspace/core/repository/o;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/core/repository/l;-><init>(Lcom/honeyspace/core/repository/o;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/l;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/l;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/l;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/l;->e:Lcom/honeyspace/core/repository/o;

    iget-object p0, p0, Lcom/honeyspace/core/repository/o;->e:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {p0}, Lcom/honeyspace/data/db/IconDB;->r()Lw8/h;

    move-result-object p0

    invoke-virtual {p0}, Lw8/h;->b()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
