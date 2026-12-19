.class public final Lp8/s0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Z

.field public final synthetic h:Lp8/u0;


# direct methods
.method public constructor <init>(Lp8/u0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lp8/s0;->h:Lp8/u0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lp8/s0;

    iget-object p0, p0, Lp8/s0;->h:Lp8/u0;

    invoke-direct {v0, p0, p2}, Lp8/s0;-><init>(Lp8/u0;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    iput-boolean p0, v0, Lp8/s0;->e:Z

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lp8/s0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lp8/s0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lp8/s0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lp8/s0;->e:Z

    iget-object p0, p0, Lp8/s0;->h:Lp8/u0;

    iget-object v0, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/x;

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    iget-object v0, v0, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    if-eqz p1, :cond_1

    instance-of p0, v0, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    if-eqz p0, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    :cond_0
    if-eqz v1, :cond_3

    invoke-interface {v1}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->disablePreference()V

    goto :goto_0

    :cond_1
    instance-of p1, v0, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    if-eqz p1, :cond_2

    move-object v1, v0

    check-cast v1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    :cond_2
    if-eqz v1, :cond_3

    iget-object p0, p0, Lp8/u0;->q:Lp8/j0;

    invoke-interface {v1, p0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->setup(Ljava/util/function/Consumer;)V

    :cond_3
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
