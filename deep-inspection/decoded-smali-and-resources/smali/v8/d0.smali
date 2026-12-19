.class public final Lv8/d0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:I

.field public final synthetic h:Lv8/i0;

.field public final synthetic i:Ljava/lang/String;

.field public final synthetic j:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(Lv8/i0;Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lv8/d0;->h:Lv8/i0;

    iput-object p2, p0, Lv8/d0;->i:Ljava/lang/String;

    iput-object p3, p0, Lv8/d0;->j:Landroid/os/UserHandle;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lv8/d0;

    iget-object v1, p0, Lv8/d0;->i:Ljava/lang/String;

    iget-object v2, p0, Lv8/d0;->j:Landroid/os/UserHandle;

    iget-object p0, p0, Lv8/d0;->h:Lv8/i0;

    invoke-direct {v0, p0, v1, v2, p1}, Lv8/d0;-><init>(Lv8/i0;Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lv8/d0;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lv8/d0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lv8/d0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lv8/d0;->e:I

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

    iget-object p1, p0, Lv8/d0;->h:Lv8/i0;

    invoke-static {p1}, Lv8/i0;->g(Lv8/i0;)Lcom/honeyspace/data/db/IconDB;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/data/db/IconDB;->s()Lw8/o;

    move-result-object p1

    iget-object v1, p0, Lv8/d0;->j:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v1

    iput v2, p0, Lv8/d0;->e:I

    iget-object v2, p0, Lv8/d0;->i:Ljava/lang/String;

    invoke-virtual {p1, v1, v2, p0}, Lw8/o;->b(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
