.class public final Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lo9/k0;

.field public final h:Lo9/n;

.field public final i:Lo9/m;

.field public final j:Lo9/k;

.field public final k:Lf9/u0;

.field public final l:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final m:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final n:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final o:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public p:Laa/p;

.field public q:Ljava/lang/String;

.field public r:Z

.field public final s:Lg9/a;

.field public t:Ljava/lang/String;

.field public final u:Laa/i;


# direct methods
.method public constructor <init>(Lo9/k0;Lo9/n;Lo9/m;Lo9/k;Lcom/honeyspace/common/di/HoneySpaceInfo;Lf9/u0;)V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "searchDataManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modelDataManagerImpl"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keywordSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initializableProvider"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceInfo"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "runeStoneManager"

    invoke-static {p6, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->e:Lo9/k0;

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->h:Lo9/n;

    iput-object p3, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->i:Lo9/m;

    iput-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->j:Lo9/k;

    iput-object p6, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->k:Lf9/u0;

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string p2, ""

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance p2, Laa/n;

    invoke-direct {p2, p1}, Laa/n;-><init>(Lo9/r;)V

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->r:Z

    new-instance p2, Lg9/a;

    invoke-direct {p2}, Lg9/a;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->s:Lg9/a;

    new-instance p3, Laa/i;

    invoke-direct {p3, p0}, Laa/i;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;)V

    iput-object p3, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->u:Laa/i;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Laa/h;

    const/4 p3, 0x0

    invoke-direct {v3, p0, p3}, Laa/h;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput-object p2, p1, Lo9/k0;->j:Lg9/a;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, ""

    invoke-interface {p0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return v0
.end method

.method public final b(Landroid/content/res/Resources;)Landroid/app/ActivityOptions;
    .locals 8

    const/4 p0, 0x2

    new-array v0, p0, [I

    const v1, 0x7f0b00d9

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    const/4 v3, 0x0

    aput v1, v0, v3

    new-array v1, p0, [I

    const v4, 0x7f0b00d6

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    aput v4, v1, v2

    aput v4, v1, v3

    new-array v4, p0, [Landroid/graphics/Point;

    new-instance v5, Landroid/graphics/Point;

    const v6, 0x7f0b00d7

    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    const v7, 0x7f0b00d8

    invoke-virtual {p1, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    invoke-direct {v5, v6, p1}, Landroid/graphics/Point;-><init>(II)V

    aput-object v5, v4, v2

    aput-object v5, v4, v3

    new-array p0, p0, [I

    fill-array-data p0, :array_0

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1, v0, v1, v4, p0}, Landroid/app/ActivityOptions;->semSetPopOverOptions([I[I[Landroid/graphics/Point;[I)Landroid/app/ActivityOptions;

    move-result-object p0

    const-string p1, "makeBasic().semSetPopOve\u2026height, margin, position)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    nop

    :array_0
    .array-data 4
        0x21
        0x21
    .end array-data
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    :goto_1
    if-eqz v1, :cond_2

    return-void

    :cond_2
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->q:Ljava/lang/String;

    new-instance v1, Laa/o;

    iget-object v3, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->e:Lo9/k0;

    invoke-direct {v1, v3, v2}, Laa/o;-><init>(Lo9/k0;I)V

    iput-object v1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    invoke-virtual {v2, v1}, Laa/p;->b(Ljava/lang/String;)V

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->h:Lo9/n;

    invoke-virtual {p0, v0}, Lo9/n;->a(Ljava/lang/String;)V

    return-void
.end method

.method public final d(ZZ)V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->s:Lg9/a;

    iput-boolean p1, v0, Lg9/a;->a:Z

    iput-boolean p2, v0, Lg9/a;->b:Z

    iget-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p2, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    move p2, v1

    :goto_0
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Laa/l;

    const/4 v8, 0x0

    invoke-direct {v5, p0, p2, v8}, Laa/l;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;ZLkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Laa/k;

    invoke-direct {v4, p0, v0, v8}, Laa/k;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "InputViewModel"

    return-object p0
.end method
