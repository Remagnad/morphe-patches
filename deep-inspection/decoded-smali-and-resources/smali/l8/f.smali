.class public final Ll8/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Ll8/g;

.field public final synthetic i:Landroid/app/Activity;

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Ll8/g;Landroid/app/Activity;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ll8/f;->h:Ll8/g;

    iput-object p2, p0, Ll8/f;->i:Landroid/app/Activity;

    iput p3, p0, Ll8/f;->j:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Ll8/f;

    iget-object v0, p0, Ll8/f;->i:Landroid/app/Activity;

    iget v1, p0, Ll8/f;->j:I

    iget-object p0, p0, Ll8/f;->h:Ll8/g;

    invoke-direct {p1, p0, v0, v1, p2}, Ll8/f;-><init>(Ll8/g;Landroid/app/Activity;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ll8/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ll8/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ll8/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ll8/f;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput v2, p0, Ll8/f;->e:I

    const-wide/16 v1, 0x5dc

    invoke-static {v1, v2, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Ll8/f;->h:Ll8/g;

    invoke-virtual {p1}, Ll8/g;->isRecentsVisible()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Ll8/g;->isLauncherVisible()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Ll8/f;->i:Landroid/app/Activity;

    iget p0, p0, Ll8/f;->j:I

    invoke-static {v0, p0}, Lcom/honeyspace/common/utils/ActivityExtensionKt;->setTrim(Landroid/app/Activity;I)V

    const-string p0, "runTrim"

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    const/4 p0, 0x0

    iput-object p0, p1, Ll8/g;->n:Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
