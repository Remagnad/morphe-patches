.class public final Lj8/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final synthetic i:Lkotlin/jvm/internal/x;

.field public final synthetic j:Lj8/t;

.field public final synthetic k:Lkotlin/jvm/internal/x;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/jvm/internal/x;Lj8/t;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lj8/s;->h:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p2, p0, Lj8/s;->i:Lkotlin/jvm/internal/x;

    iput-object p3, p0, Lj8/s;->j:Lj8/t;

    iput-object p4, p0, Lj8/s;->k:Lkotlin/jvm/internal/x;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lj8/s;

    iget-object v1, p0, Lj8/s;->h:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v2, p0, Lj8/s;->i:Lkotlin/jvm/internal/x;

    iget-object v3, p0, Lj8/s;->j:Lj8/t;

    iget-object v4, p0, Lj8/s;->k:Lkotlin/jvm/internal/x;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lj8/s;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlin/jvm/internal/x;Lj8/t;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lj8/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lj8/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lj8/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lj8/s;->e:I

    iget-object v2, p0, Lj8/s;->j:Lj8/t;

    iget-object v3, p0, Lj8/s;->h:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v5, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lj8/s;->i:Lkotlin/jvm/internal/x;

    iget p1, p1, Lkotlin/jvm/internal/x;->e:I

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, v2, Lj8/t;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v5, p0, Lj8/s;->e:I

    const-string v5, "front_Workspace.CellX"

    invoke-interface {v3, v5, p1, v1, p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, p0, Lj8/s;->k:Lkotlin/jvm/internal/x;

    iget p1, p1, Lkotlin/jvm/internal/x;->e:I

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, v2, Lj8/t;->h:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v4, p0, Lj8/s;->e:I

    const-string v2, "front_Workspace.CellY"

    invoke-interface {v3, v2, p1, v1, p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
