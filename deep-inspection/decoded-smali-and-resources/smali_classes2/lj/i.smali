.class public final Llj/i;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Llj/m;

.field public final synthetic h:Lcom/honeyspace/sdk/source/entity/ComponentKey;


# direct methods
.method public constructor <init>(Llj/m;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llj/i;->e:Llj/m;

    iput-object p2, p0, Llj/i;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Llj/i;

    iget-object v0, p0, Llj/i;->e:Llj/m;

    iget-object p0, p0, Llj/i;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-direct {p1, v0, p0, p2}, Llj/i;-><init>(Llj/m;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llj/i;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llj/i;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llj/i;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Llj/i;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Llj/i;->e:Llj/m;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Llj/m;->c(Llj/m;Ljava/util/ArrayList;Z)V

    iget-object p0, p0, Llj/m;->p:Ljava/util/List;

    return-object p0
.end method
