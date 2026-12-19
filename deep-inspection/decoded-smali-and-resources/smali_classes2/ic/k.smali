.class public final Lic/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lic/o;

.field public h:J

.field public i:I

.field public final synthetic j:Lic/o;

.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lic/o;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lic/k;->j:Lic/o;

    iput p2, p0, Lic/k;->k:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lic/k;

    iget-object v0, p0, Lic/k;->j:Lic/o;

    iget p0, p0, Lic/k;->k:I

    invoke-direct {p1, v0, p0, p2}, Lic/k;-><init>(Lic/o;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lic/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lic/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lic/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lic/k;->i:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object p0, p0, Lic/k;->e:Lic/o;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-wide v4, p0, Lic/k;->h:J

    iget-object v1, p0, Lic/k;->e:Lic/o;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p1, v1

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lic/k;->j:Lic/o;

    iget-object v1, p1, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    const/16 v5, 0xc

    iget-object v6, p1, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iget v7, p0, Lic/k;->k:I

    invoke-static {v6, v7, v1, v5}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->s(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;ILcom/honeyspace/sdk/source/entity/BaseItem;I)V

    iget-boolean v1, p1, Lic/o;->k:Z

    if-nez v1, :cond_3

    invoke-virtual {v6, v7}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->v(I)V

    :cond_3
    iput v7, p1, Lic/o;->n:I

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->f()Z

    move-result v1

    if-nez v1, :cond_5

    iput-object p1, p0, Lic/k;->e:Lic/o;

    const-wide/16 v5, 0x64

    iput-wide v5, p0, Lic/k;->h:J

    iput v4, p0, Lic/k;->i:I

    invoke-static {v5, v6, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    return-object v0

    :cond_4
    move-wide v4, v5

    goto :goto_0

    :cond_5
    const-wide/16 v4, 0x0

    :goto_0
    iget-object v1, p1, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    new-instance v6, Landroid/graphics/Point;

    iget v7, p1, Lic/o;->n:I

    invoke-direct {v6, v7, v2}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v6}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->d(Landroid/graphics/Point;)V

    const-wide/16 v1, 0x190

    sub-long/2addr v1, v4

    iput-object p1, p0, Lic/k;->e:Lic/o;

    iput v3, p0, Lic/k;->i:I

    invoke-static {v1, v2, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_6

    return-object v0

    :cond_6
    move-object p0, p1

    :goto_1
    const/4 p1, 0x0

    iput-object p1, p0, Lic/o;->p:Lkotlinx/coroutines/Job;

    :cond_7
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
