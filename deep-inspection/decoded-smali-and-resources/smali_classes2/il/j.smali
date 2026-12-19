.class public final Lil/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lj8/i;


# instance fields
.field public final synthetic a:Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;)V
    .locals 0

    iput-object p1, p0, Lil/j;->a:Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Z)V
    .locals 8

    const-string v0, "result"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lil/j;->a:Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;

    invoke-virtual {v1}, Lil/b;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object p0, p0, Lil/j;->a:Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;

    invoke-virtual {p0}, Lil/b;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "[Restore Complete] result-"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", isCover-"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p1

    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Lcl/j;

    const/4 v0, 0x1

    invoke-direct {p2, v0, p0}, Lcl/j;-><init>(ILjava/lang/Object;)V

    const-wide/16 v0, 0xbb8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils;->onCompleted()V

    invoke-virtual {p0}, Lil/b;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lil/i;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lil/i;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void
.end method
