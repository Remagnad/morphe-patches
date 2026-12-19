.class public final Lnl/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lnl/m;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Lkotlin/jvm/internal/x;

.field public final synthetic j:Lkotlin/jvm/internal/x;

.field public final synthetic k:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public constructor <init>(Lnl/m;Landroid/view/View;Lkotlin/jvm/internal/x;Lkotlin/jvm/internal/x;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lnl/g;->e:Lnl/m;

    iput-object p2, p0, Lnl/g;->h:Landroid/view/View;

    iput-object p3, p0, Lnl/g;->i:Lkotlin/jvm/internal/x;

    iput-object p4, p0, Lnl/g;->j:Lkotlin/jvm/internal/x;

    iput-object p5, p0, Lnl/g;->k:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Lnl/f;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lnl/f;

    iget v1, v0, Lnl/f;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lnl/f;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lnl/f;

    invoke-direct {v0, p0, p2}, Lnl/f;-><init>(Lnl/g;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v7, v0

    iget-object p2, v7, Lnl/f;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v7, Lnl/f;->k:I

    const/4 v8, 0x1

    const/4 v2, 0x2

    const/4 v9, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v8, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p0, v7, Lnl/f;->e:Lnl/g;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-boolean p1, v7, Lnl/f;->h:Z

    iget-object p0, v7, Lnl/f;->e:Lnl/g;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v7, Lnl/f;->e:Lnl/g;

    iput-boolean p1, v7, Lnl/f;->h:Z

    iput v8, v7, Lnl/f;->k:I

    const-wide/16 v3, 0x1f4

    invoke-static {v3, v4, v7}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    iget-object p2, p0, Lnl/g;->e:Lnl/m;

    invoke-virtual {p2}, Lnl/m;->c()Lnl/p;

    move-result-object p2

    invoke-virtual {p2}, Lnl/p;->a()Ljava/lang/String;

    move-result-object v3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "drawAsync finished drawing = "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " path = "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lnl/g;->e:Lnl/m;

    invoke-static {v1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_6

    iget-boolean p1, v1, Lnl/m;->q:Z

    if-nez p1, :cond_6

    invoke-virtual {v1}, Lnl/m;->c()Lnl/p;

    move-result-object v1

    iget-object p1, p0, Lnl/g;->h:Landroid/view/View;

    iget-object p2, p0, Lnl/g;->i:Lkotlin/jvm/internal/x;

    iget v4, p2, Lkotlin/jvm/internal/x;->e:I

    iget-object p2, p0, Lnl/g;->j:Lkotlin/jvm/internal/x;

    iget v5, p2, Lkotlin/jvm/internal/x;->e:I

    const/4 v6, 0x0

    iput-object p0, v7, Lnl/f;->e:Lnl/g;

    iput v2, v7, Lnl/f;->k:I

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Lnl/p;->d(Landroid/view/View;Ljava/lang/String;IIZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_2
    iget-object p0, p0, Lnl/g;->k:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v9, v8, v9}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_3

    :cond_6
    iget-boolean p1, v1, Lnl/m;->q:Z

    if-eqz p1, :cond_7

    invoke-virtual {v1}, Lnl/m;->c()Lnl/p;

    move-result-object p1

    const-string p2, "finished"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p2, 0x0

    iput-boolean p2, p1, Lnl/p;->k:Z

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v0, p1, Lnl/p;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object p1, p1, Lnl/p;->l:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {v0, p1, p2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    iget-object p0, p0, Lnl/g;->k:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p0, v9, v8, v9}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_7
    :goto_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1, p2}, Lnl/g;->a(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
