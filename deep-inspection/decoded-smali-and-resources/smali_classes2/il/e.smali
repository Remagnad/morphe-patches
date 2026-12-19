.class public final Lil/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lj8/i;


# instance fields
.field public final synthetic a:Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;)V
    .locals 0

    iput-object p1, p0, Lil/e;->a:Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Z)V
    .locals 6

    const-string p2, "result"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils;->onCompleted()V

    iget-object p0, p0, Lil/e;->a:Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;

    invoke-virtual {p0}, Lil/b;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lil/d;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lil/d;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
