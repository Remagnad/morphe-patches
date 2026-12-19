.class public final Lab/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lab/i;

.field public final synthetic h:I

.field public final synthetic i:I

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Lab/i;IIILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lab/f;->e:Lab/i;

    iput p2, p0, Lab/f;->h:I

    iput p3, p0, Lab/f;->i:I

    iput p4, p0, Lab/f;->j:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lab/f;

    iget-object v1, p0, Lab/f;->e:Lab/i;

    iget v2, p0, Lab/f;->h:I

    iget v3, p0, Lab/f;->i:I

    iget v4, p0, Lab/f;->j:I

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lab/f;-><init>(Lab/i;IIILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lab/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lab/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lab/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lab/f;->e:Lab/i;

    iget-object v0, p1, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget v1, p0, Lab/f;->h:I

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    sget-object v2, Lmm/n;->a:Lmm/n;

    if-eqz v0, :cond_1

    const-string v3, "updateColor() "

    const-string v4, " "

    invoke-static {v3, v1, v4}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lab/f;->i:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lab/f;->j:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getColor()I

    move-result v1

    if-ne v1, v3, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getOptions()I

    move-result v1

    if-ne v1, p0, :cond_0

    return-object v2

    :cond_0
    invoke-virtual {v0, v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setColor(I)V

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setOptions(I)V

    iget-object p0, p1, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_1
    return-object v2
.end method
