.class public final Lyi/a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lyi/i;


# direct methods
.method public constructor <init>(Lyi/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lyi/a;->h:Lyi/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lyi/a;

    iget-object p0, p0, Lyi/a;->h:Lyi/i;

    invoke-direct {v0, p0, p2}, Lyi/a;-><init>(Lyi/i;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lyi/a;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lbj/c;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lyi/a;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lyi/a;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lyi/a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lyi/a;->e:Ljava/lang/Object;

    check-cast p1, Lbj/c;

    iget-object p0, p0, Lyi/a;->h:Lyi/i;

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->i()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lbj/c;->a:Z

    if-nez v0, :cond_1

    iget-boolean p1, p1, Lbj/c;->b:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p1

    invoke-virtual {p1}, Leb/w2;->g()V

    sget-object p1, Lyi/i;->D:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-virtual {p0, p1}, Leb/o0;->doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V

    invoke-virtual {p0}, Lyi/i;->G()Lzi/a;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    :cond_0
    sget-object p1, Lyi/i;->D:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {p0, p1}, Lyi/i;->F(Lyi/i;Lcom/honeyspace/sdk/AppScreen;)V

    :goto_0
    iget-object p0, p0, Lyi/i;->A:Lum/a;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_1
    sget-object p1, Lyi/i;->E:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-static {p0, p1}, Lyi/i;->F(Lyi/i;Lcom/honeyspace/sdk/AppScreen;)V

    :cond_2
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
