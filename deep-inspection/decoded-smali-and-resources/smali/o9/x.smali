.class public final Lo9/x;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lo9/k0;

.field public h:Lg9/v;

.field public i:Ljava/util/Iterator;

.field public j:I

.field public final synthetic k:Ljava/util/Map;

.field public final synthetic l:Lo9/k0;

.field public final synthetic m:Lg9/v;


# direct methods
.method public constructor <init>(Ljava/util/Map;Lo9/k0;Lg9/v;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/x;->k:Ljava/util/Map;

    iput-object p2, p0, Lo9/x;->l:Lo9/k0;

    iput-object p3, p0, Lo9/x;->m:Lg9/v;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lo9/x;

    iget-object v0, p0, Lo9/x;->l:Lo9/k0;

    iget-object v1, p0, Lo9/x;->m:Lg9/v;

    iget-object p0, p0, Lo9/x;->k:Ljava/util/Map;

    invoke-direct {p1, p0, v0, v1, p2}, Lo9/x;-><init>(Ljava/util/Map;Lo9/k0;Lg9/v;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lo9/x;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lo9/x;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lo9/x;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lo9/x;->j:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lo9/x;->i:Ljava/util/Iterator;

    iget-object v3, p0, Lo9/x;->h:Lg9/v;

    iget-object v4, p0, Lo9/x;->e:Lo9/k0;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lo9/x;->k:Ljava/util/Map;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget-object v4, p0, Lo9/x;->l:Lo9/k0;

    iget-object v3, p0, Lo9/x;->m:Lg9/v;

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ll9/a;

    iget-object v5, p1, Ll9/a;->a:Lg9/f0;

    iget-object v5, v5, Lg9/f0;->e:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "primary worker query: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v4, p0, Lo9/x;->e:Lo9/k0;

    iput-object v3, p0, Lo9/x;->h:Lg9/v;

    iput-object v1, p0, Lo9/x;->i:Ljava/util/Iterator;

    iput v2, p0, Lo9/x;->j:I

    invoke-static {v4, p1, v3, p0}, Lo9/k0;->c(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_4
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method
