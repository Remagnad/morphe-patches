.class public final Lhb/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lhb/i0;

.field public final synthetic h:Ljava/util/List;

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/PackageOperation;


# direct methods
.method public constructor <init>(Lhb/i0;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhb/k;->e:Lhb/i0;

    iput-object p2, p0, Lhb/k;->h:Ljava/util/List;

    iput-object p3, p0, Lhb/k;->i:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lhb/k;

    iget-object v0, p0, Lhb/k;->h:Ljava/util/List;

    iget-object v1, p0, Lhb/k;->i:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    iget-object p0, p0, Lhb/k;->e:Lhb/i0;

    invoke-direct {p1, p0, v0, v1, p2}, Lhb/k;-><init>(Lhb/i0;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhb/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhb/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhb/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lkotlin/jvm/internal/v;

    invoke-direct {p1}, Lkotlin/jvm/internal/v;-><init>()V

    iget-object v0, p0, Lhb/k;->e:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->g0()Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v1

    iget-object v2, p0, Lhb/k;->i:Lcom/honeyspace/sdk/source/entity/PackageOperation;

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;

    new-instance v4, La2/c;

    const/16 v5, 0x15

    invoke-direct {v4, v5, v0, p1}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lhb/g;

    const/4 v6, 0x4

    invoke-direct {v5, v6, v0}, Lhb/g;-><init>(ILhb/i0;)V

    iget-object p0, p0, Lhb/k;->h:Ljava/util/List;

    invoke-virtual {v1, p0, v3, v4, v5}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->handleShortcutChanged(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;Lum/c;Lum/c;)V

    iget-boolean p0, p1, Lkotlin/jvm/internal/v;->e:Z

    if-eqz p0, :cond_0

    invoke-static {v0}, Lhb/i0;->d(Lhb/i0;)V

    :cond_0
    iget-object p0, v0, Lhb/i0;->p0:Lum/c;

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
