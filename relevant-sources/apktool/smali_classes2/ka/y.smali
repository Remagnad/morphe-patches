.class public final Lka/y;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

.field public final synthetic j:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lcom/honeyspace/ui/common/iconview/IconView;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lka/y;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iput-object p2, p0, Lka/y;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lka/y;

    iget-object v1, p0, Lka/y;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iget-object p0, p0, Lka/y;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {v0, v1, p0, p2}, Lka/y;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lcom/honeyspace/ui/common/iconview/IconView;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lka/y;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lka/y;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lka/y;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lka/y;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lka/y;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x0

    iget-object v4, p0, Lka/y;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    const-string v5, "viewModel"

    const/4 v6, 0x1

    iget-object v7, p0, Lka/y;->i:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    if-eqz v1, :cond_1

    if-ne v1, v6, :cond_0

    iget-object p0, p0, Lka/y;->h:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lka/y;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v7, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v1

    const-string v8, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {v1, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getLocked()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    iput-object p1, p0, Lka/y;->h:Ljava/lang/Object;

    iput v6, p0, Lka/y;->e:I

    const-wide/16 v8, 0x320

    invoke-static {v8, v9, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    move-object p0, p1

    :goto_0
    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "openFolderJob launched"

    invoke-static {v7, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/View;->performClick()Z

    iget-object p0, v7, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x0:Lcom/honeyspace/sdk/HoneyState;

    instance-of p0, p0, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz p0, :cond_5

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->f()V

    goto :goto_1

    :cond_4
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_5
    :goto_1
    return-object v2

    :cond_6
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method
