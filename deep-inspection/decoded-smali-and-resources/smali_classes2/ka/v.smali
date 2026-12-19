.class public final Lka/v;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lka/v;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iput p2, p0, Lka/v;->j:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lka/v;

    iget-object v1, p0, Lka/v;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iget p0, p0, Lka/v;->j:I

    invoke-direct {v0, v1, p0, p2}, Lka/v;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;ILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lka/v;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lka/v;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lka/v;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lka/v;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lka/v;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v1, v0, Lka/v;->h:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lka/v;->h:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iput-object v2, v0, Lka/v;->h:Ljava/lang/Object;

    iput v3, v0, Lka/v;->e:I

    const-wide/16 v3, 0x3e8

    invoke-static {v3, v4, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_2

    return-object v1

    :cond_2
    move-object v1, v2

    :goto_0
    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v1

    sget-object v2, Lmm/n;->a:Lmm/n;

    if-eqz v1, :cond_6

    iget-object v1, v0, Lka/v;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const/4 v3, 0x0

    iput-object v3, v1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->q:Lkotlinx/coroutines/Job;

    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->i:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    if-eqz v4, :cond_5

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v5, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v0, "context"

    invoke-static {v6, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v7

    const-string v0, "rootView"

    invoke-static {v7, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    return-object v2

    :cond_3
    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_4

    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x96

    const/4 v14, 0x0

    const/16 v15, 0x13a

    const/16 v16, 0x0

    invoke-static/range {v4 .. v16}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->M()Lcom/honeyspace/common/log/SALogging;

    move-result-object v17

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e:Landroid/content/Context;

    const-string v19, "204"

    const-string v20, "2036"

    iget v0, v0, Lka/v;->j:I

    int-to-long v3, v0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x30

    const/16 v26, 0x0

    move-object/from16 v18, v1

    move-wide/from16 v21, v3

    invoke-static/range {v17 .. v26}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_1

    :cond_4
    const-string v0, "viewModel"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_5
    const-string v0, "commonSettingsDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    :goto_1
    return-object v2
.end method
