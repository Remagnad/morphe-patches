.class public final Lhb/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lhb/i0;

.field public final synthetic h:Z


# direct methods
.method public constructor <init>(Lhb/i0;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhb/h;->e:Lhb/i0;

    iput-boolean p2, p0, Lhb/h;->h:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lhb/h;

    iget-object v0, p0, Lhb/h;->e:Lhb/i0;

    iget-boolean p0, p0, Lhb/h;->h:Z

    invoke-direct {p1, v0, p0, p2}, Lhb/h;-><init>(Lhb/i0;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhb/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhb/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhb/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    iget-object v0, p0, Lhb/h;->e:Lhb/i0;

    const-string v1, "load success: "

    const-string v2, "folder loaded "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_0
    iget p1, v0, Lhb/i0;->i:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-boolean p0, p0, Lhb/h;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object p1, Lmm/n;->a:Lmm/n;

    const/4 v2, 0x1

    iget-object v3, v0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {v3}, Ljava/util/AbstractCollection;->size()I

    move-result p0

    const/4 v6, 0x2

    if-ge p0, v6, :cond_2

    iget-object p0, v0, Lhb/i0;->o:Lum/c;

    if-eqz p0, :cond_0

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iput-object v5, v0, Lhb/i0;->o:Lum/c;

    iget-object p0, v0, Lhb/i0;->n:Lum/c;

    if-eqz p0, :cond_1

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iput-object v5, v0, Lhb/i0;->n:Lum/c;

    invoke-virtual {v0, v2}, Lhb/i0;->I0(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p1

    :cond_2
    :try_start_2
    invoke-virtual {v0}, Lhb/i0;->j()V

    invoke-virtual {v0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v6

    iget-object v7, v0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-virtual {v0}, Lhb/i0;->getTag()Ljava/lang/String;

    move-result-object p0

    iget v9, v0, Lhb/i0;->i:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "|"

    invoke-virtual {v10, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->registerAppBadgeEvent$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;IILjava/lang/Object;)V

    invoke-virtual {v0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object p0

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    invoke-virtual {p0, v3, v6}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->registerAppTimerEvent(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;)V

    invoke-virtual {v0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object p0

    new-instance v6, Lhb/g;

    invoke-direct {v6, v4, v0}, Lhb/g;-><init>(ILhb/i0;)V

    invoke-virtual {p0, v3, v6}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->checkValidationForSecureFolder(Ljava/util/List;Lum/c;)V

    iget-object p0, v0, Lhb/i0;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {p0, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p0, v0, Lhb/i0;->o:Lum/c;

    if-eqz p0, :cond_3

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {p0, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iput-object v5, v0, Lhb/i0;->o:Lum/c;

    invoke-static {v0}, Lhb/i0;->a(Lhb/i0;)V

    iget-object p0, v0, Lhb/i0;->n:Lum/c;

    if-eqz p0, :cond_4

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {p0, v2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iput-object v5, v0, Lhb/i0;->n:Lum/c;

    invoke-virtual {v0}, Lhb/i0;->n1()V

    iget-object p0, v0, Lhb/i0;->v0:Lum/a;

    if-eqz p0, :cond_5

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    iput-object v5, v0, Lhb/i0;->v0:Lum/a;

    :cond_5
    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object p1

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method
