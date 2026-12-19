.class public final Lx8/g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/dexservice/SecondaryLauncher;


# direct methods
.method public constructor <init>(Lcom/honeyspace/dexservice/SecondaryLauncher;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lx8/g;->e:Lcom/honeyspace/dexservice/SecondaryLauncher;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lx8/g;

    iget-object p0, p0, Lx8/g;->e:Lcom/honeyspace/dexservice/SecondaryLauncher;

    invoke-direct {p1, p0, p2}, Lx8/g;-><init>(Lcom/honeyspace/dexservice/SecondaryLauncher;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lx8/g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lx8/g;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lx8/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lx8/g;->e:Lcom/honeyspace/dexservice/SecondaryLauncher;

    const-string p1, "lifecycle_exitDex"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->honeySpaceManagerContainer:Lh8/y2;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lh8/y2;->c(Landroid/content/Context;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    const-string p0, "honeySpaceManagerContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
