.class public final Lcom/honeyspace/gesture/utils/TimeoutJobHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/utils/TimeoutJobHelper$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/utils/TimeoutJobHelper$Companion;

.field private static final TIMEOUT_DURATION_MS:I = 0x258


# instance fields
.field private final animationDurationScale:F

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private waitingJob:Lkotlinx/coroutines/Job;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->Companion:Lcom/honeyspace/gesture/utils/TimeoutJobHelper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string p2, "GestureTimeoutHandler"

    iput-object p2, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->tag:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "animator_duration_scale"

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p1

    cmpg-float p2, p1, v0

    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, p1

    :goto_0
    iput v0, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->animationDurationScale:F

    return-void
.end method

.method public static final synthetic access$getAnimationDurationScale$p(Lcom/honeyspace/gesture/utils/TimeoutJobHelper;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->animationDurationScale:F

    return p0
.end method


# virtual methods
.method public final cancelCurrentJob()V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->waitingJob:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final runAfterTimeoutDuration(Lum/a;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "timeoutCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->cancelCurrentJob()V

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p2, p1, v0}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper$runAfterTimeoutDuration$1;-><init>(Lcom/honeyspace/gesture/utils/TimeoutJobHelper;Ljava/lang/String;Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->waitingJob:Lkotlinx/coroutines/Job;

    return-void
.end method
