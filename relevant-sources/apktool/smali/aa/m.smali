.class public final Laa/m;
.super Laa/p;
.source "SourceFile"


# instance fields
.field public final l:Lo9/r;


# direct methods
.method public constructor <init>(Lo9/k0;)V
    .locals 1

    const-string v0, "searchDataManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Laa/p;-><init>()V

    iput-object p1, p0, Laa/m;->l:Lo9/r;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;)V
    .locals 6

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "EnterState: onSearch"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Laa/m;->l:Lo9/r;

    check-cast p0, Lo9/k0;

    iget-object v0, p0, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lo9/a0;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lo9/a0;-><init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method
