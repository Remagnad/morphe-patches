.class public final Lh8/b3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lh8/g3;

.field public final synthetic h:Ljava/lang/String;

.field public final synthetic i:Lcom/honeyspace/sdk/database/field/DisplayType;


# direct methods
.method public constructor <init>(Lh8/g3;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lh8/b3;->e:Lh8/g3;

    iput-object p2, p0, Lh8/b3;->h:Ljava/lang/String;

    iput-object p3, p0, Lh8/b3;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lh8/b3;

    iget-object v0, p0, Lh8/b3;->h:Ljava/lang/String;

    iget-object v1, p0, Lh8/b3;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p0, p0, Lh8/b3;->e:Lh8/g3;

    invoke-direct {p1, p0, v0, v1, p2}, Lh8/b3;-><init>(Lh8/g3;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lh8/b3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lh8/b3;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lh8/b3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lh8/b3;->e:Lh8/g3;

    iget-object p1, p1, Lh8/g3;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lh8/b3;->h:Ljava/lang/String;

    iget-object p0, p0, Lh8/b3;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {p1, v0, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "honeyDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
