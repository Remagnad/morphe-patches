.class public final Leb/f1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Leb/h1;


# direct methods
.method public constructor <init>(Leb/h1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/f1;->i:Leb/h1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Leb/f1;

    iget-object p0, p0, Leb/f1;->i:Leb/h1;

    invoke-direct {v0, p0, p2}, Leb/f1;-><init>(Leb/h1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Leb/f1;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/f1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/f1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/f1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Leb/f1;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/f1;->h:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    sget-object v1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;->getGridX()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->setIconGrid(I)V

    iget-object v1, p0, Leb/f1;->i:Leb/h1;

    iget-object v4, v1, Leb/o0;->n:Lbb/g;

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    iget-object v4, v4, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx0/h;

    if-eqz v4, :cond_3

    check-cast v4, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getDrawGridX()I

    move-result v4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;->getGridX()I

    move-result v6

    if-ne v4, v6, :cond_2

    return-object v2

    :cond_2
    move-object v4, v2

    goto :goto_0

    :cond_3
    move-object v4, v5

    :goto_0
    if-nez v4, :cond_4

    return-object v2

    :cond_4
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;->getGridX()I

    move-result p1

    invoke-virtual {v1}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object v4

    invoke-virtual {v4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "setIconGridChange "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object p1

    iget-object p1, p1, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_5

    invoke-static {p1, v5, v3, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_5
    invoke-virtual {v1}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object p1

    iput-object v5, p1, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    iput v3, p0, Leb/f1;->e:I

    invoke-virtual {v1, v3, p0}, Leb/o0;->B(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_6

    return-object v0

    :cond_6
    :goto_1
    return-object v2
.end method
