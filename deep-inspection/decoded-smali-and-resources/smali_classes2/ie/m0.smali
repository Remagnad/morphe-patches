.class public final Lie/m0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lie/n0;


# direct methods
.method public constructor <init>(Lie/n0;)V
    .locals 0

    iput-object p1, p0, Lie/m0;->e:Lie/n0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lie/m0;->e:Lie/n0;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lie/l0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lie/l0;-><init>(Lie/n0;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
