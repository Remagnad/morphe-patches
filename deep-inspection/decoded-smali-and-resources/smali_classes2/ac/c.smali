.class public final Lac/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public h:I

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lac/c;->i:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lac/c;

    iget-object p0, p0, Lac/c;->i:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    invoke-direct {p1, p0, p2}, Lac/c;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lac/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lac/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lac/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lac/c;->h:I

    const-string v2, "x"

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, p0, Lac/c;->i:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Lac/c;->e:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v5, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->k:Lcom/honeyspace/common/utils/SupportedGridStyle;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/SupportedGridStyle;->isCoverGridState()Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    :goto_0
    move-object v1, p1

    iget-object p1, v5, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v6}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->d()Z

    move-result v6

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object v1, p0, Lac/c;->e:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v4, p0, Lac/c;->h:I

    const-string v6, "Workspace.CellX"

    iget-object v7, v5, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v7, v6, p1, v1, p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    iget-object p1, v5, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v6, v5, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->d()Z

    move-result v5

    xor-int/2addr v4, v5

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x0

    iput-object v4, p0, Lac/c;->e:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v3, p0, Lac/c;->h:I

    const-string v3, "Workspace.CellY"

    invoke-interface {p1, v3, v2, v1, p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_5

    return-object v0

    :cond_5
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
