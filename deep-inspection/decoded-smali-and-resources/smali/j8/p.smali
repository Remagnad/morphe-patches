.class public final Lj8/p;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lj8/t;

.field public h:Lkotlin/jvm/internal/z;

.field public i:Ljava/util/Iterator;

.field public j:I

.field public final synthetic k:Ljava/util/List;

.field public final synthetic l:Lj8/t;

.field public final synthetic m:Lkotlin/jvm/internal/z;


# direct methods
.method public constructor <init>(Ljava/util/List;Lj8/t;Lkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lj8/p;->k:Ljava/util/List;

    iput-object p2, p0, Lj8/p;->l:Lj8/t;

    iput-object p3, p0, Lj8/p;->m:Lkotlin/jvm/internal/z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lj8/p;

    iget-object v0, p0, Lj8/p;->l:Lj8/t;

    iget-object v1, p0, Lj8/p;->m:Lkotlin/jvm/internal/z;

    iget-object p0, p0, Lj8/p;->k:Ljava/util/List;

    invoke-direct {p1, p0, v0, v1, p2}, Lj8/p;-><init>(Ljava/util/List;Lj8/t;Lkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lj8/p;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lj8/p;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lj8/p;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lj8/p;->j:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lj8/p;->i:Ljava/util/Iterator;

    iget-object v3, p0, Lj8/p;->h:Lkotlin/jvm/internal/z;

    iget-object v4, p0, Lj8/p;->e:Lj8/t;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lj8/p;->k:Ljava/util/List;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget-object v4, p0, Lj8/p;->l:Lj8/t;

    iget-object v3, p0, Lj8/p;->m:Lkotlin/jvm/internal/z;

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object v5, v4, Lj8/t;->m:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v5, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iput-object v4, p0, Lj8/p;->e:Lj8/t;

    iput-object v3, p0, Lj8/p;->h:Lkotlin/jvm/internal/z;

    iput-object v1, p0, Lj8/p;->i:Ljava/util/Iterator;

    iput v2, p0, Lj8/p;->j:I

    const-string v6, "Folder.Grid"

    iget-object v7, v4, Lj8/t;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {p1, v6, v5, v7, p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
