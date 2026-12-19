.class public final Laa/o;
.super Laa/p;
.source "SourceFile"


# instance fields
.field public final synthetic l:I

.field public final m:Lo9/r;


# direct methods
.method public constructor <init>(Lo9/k0;I)V
    .locals 2

    iput p2, p0, Laa/o;->l:I

    const/4 v0, 0x1

    const-string v1, "searchDataManager"

    if-eq p2, v0, :cond_0

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Laa/p;-><init>()V

    iput-object p1, p0, Laa/o;->m:Lo9/r;

    sget-object p0, Li9/c;->e:Li9/c;

    const-string p1, "1002"

    const-string p2, "INPUT_TEXT"

    invoke-virtual {p0, p1, p2}, Li9/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Laa/p;-><init>()V

    iput-object p1, p0, Laa/o;->m:Lo9/r;

    sget-object p0, Li9/c;->e:Li9/c;

    const-string p1, "1003"

    const-string p2, "RESULT_ALL"

    invoke-virtual {p0, p1, p2}, Li9/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;)V
    .locals 13

    iget v2, p0, Laa/o;->l:I

    const-string v3, " "

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget-object v6, p0, Laa/o;->m:Lo9/r;

    const-string v7, "keyword"

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-static {p1, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "InputState: onSearch"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    check-cast v6, Lo9/k0;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Lo9/k0;->e()V

    iput v5, v6, Lo9/k0;->r:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v2, v6, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v2, :cond_0

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    goto :goto_0

    :cond_0
    move-object v7, v4

    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "loadLightSearch: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v4, v5, v4}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    iput-object v7, v6, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v7, :cond_1

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lo9/c0;

    invoke-direct {v10, v6, p1, v4}, Lo9/c0;-><init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void

    :goto_1
    invoke-static {p1, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "ResultState: onSearch"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    check-cast v6, Lo9/k0;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v2, v6, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v2, :cond_2

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    goto :goto_2

    :cond_2
    move-object v7, v4

    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "loadFullSearch: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, v6, Lo9/k0;->r:I

    if-nez v0, :cond_3

    invoke-virtual {v6}, Lo9/k0;->e()V

    invoke-static {v4, v5, v4}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    new-instance v0, Lg9/v;

    iget-object v2, v6, Lo9/k0;->k:Landroid/os/CancellationSignal;

    iget-object v3, v6, Lo9/k0;->j:Lg9/a;

    iget-object v5, v6, Lo9/k0;->e:Landroid/content/Context;

    invoke-direct {v0, v5, v2, v7, v3}, Lg9/v;-><init>(Landroid/content/Context;Landroid/os/CancellationSignal;Lkotlinx/coroutines/CoroutineScope;Lg9/a;)V

    iput-object v0, v6, Lo9/k0;->p:Lg9/v;

    iput-object v7, v6, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v0, 0x2

    iput v0, v6, Lo9/k0;->r:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lo9/b0;

    invoke-direct {v10, v6, p1, v4}, Lo9/b0;-><init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_3

    :cond_3
    iget-object v0, v6, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_4

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v5, Lo9/v;

    invoke-direct {v5, v6, p1, v4}, Lo9/v;-><init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v6, 0x0

    move-object v1, v2

    move-object v2, v3

    move-object v3, v5

    move-object v5, v6

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_4
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
