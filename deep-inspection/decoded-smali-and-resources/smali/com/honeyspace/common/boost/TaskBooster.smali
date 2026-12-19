.class public final Lcom/honeyspace/common/boost/TaskBooster;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/boost/TaskBooster$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final BOOST_TYPE:Ljava/lang/String;

.field public static final Companion:Lcom/honeyspace/common/boost/TaskBooster$Companion;

.field private static final DETECT_STOP_EVENT_MS:J

.field private static final DURATION:J

.field private static final SHORT_DURATION:J

.field private static final TOTAL_MS:J


# instance fields
.field private final EXPIRE_BOOST:Ljava/lang/Runnable;

.field private final INVERVAL:J

.field private final dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final handler:Landroid/os/Handler;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final timer:Landroid/os/CountDownTimer;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/boost/TaskBooster$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/boost/TaskBooster$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/boost/TaskBooster;->Companion:Lcom/honeyspace/common/boost/TaskBooster$Companion;

    const-string v0, "TASK_BOOST"

    sput-object v0, Lcom/honeyspace/common/boost/TaskBooster;->BOOST_TYPE:Ljava/lang/String;

    const-wide/16 v0, 0xbb8

    sput-wide v0, Lcom/honeyspace/common/boost/TaskBooster;->TOTAL_MS:J

    const-wide/16 v0, 0x320

    sput-wide v0, Lcom/honeyspace/common/boost/TaskBooster;->DURATION:J

    const-wide/16 v0, 0x190

    sput-wide v0, Lcom/honeyspace/common/boost/TaskBooster;->DETECT_STOP_EVENT_MS:J

    sput-wide v0, Lcom/honeyspace/common/boost/TaskBooster;->SHORT_DURATION:J

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/boost/TaskBooster;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/common/boost/TaskBooster;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p1, "TaskBooster"

    iput-object p1, p0, Lcom/honeyspace/common/boost/TaskBooster;->tag:Ljava/lang/String;

    new-instance p1, Landroidx/activity/b;

    const/16 p2, 0xd

    invoke-direct {p1, p2, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/common/boost/TaskBooster;->EXPIRE_BOOST:Ljava/lang/Runnable;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/honeyspace/common/boost/TaskBooster;->handler:Landroid/os/Handler;

    sget-wide p1, Lcom/honeyspace/common/boost/TaskBooster;->DURATION:J

    long-to-float p1, p1

    const p2, 0x3f7ae148    # 0.98f

    mul-float/2addr p1, p2

    float-to-long v4, p1

    iput-wide v4, p0, Lcom/honeyspace/common/boost/TaskBooster;->INVERVAL:J

    sget-wide v2, Lcom/honeyspace/common/boost/TaskBooster;->TOTAL_MS:J

    new-instance p1, Lcom/honeyspace/common/boost/TaskBooster$timer$1;

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/common/boost/TaskBooster$timer$1;-><init>(Lcom/honeyspace/common/boost/TaskBooster;JJ)V

    iput-object p1, p0, Lcom/honeyspace/common/boost/TaskBooster;->timer:Landroid/os/CountDownTimer;

    return-void
.end method

.method private static final EXPIRE_BOOST$lambda$0(Lcom/honeyspace/common/boost/TaskBooster;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/boost/TaskBooster;->stop()V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/common/boost/TaskBooster;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/common/boost/TaskBooster;->EXPIRE_BOOST$lambda$0(Lcom/honeyspace/common/boost/TaskBooster;)V

    return-void
.end method

.method public static final synthetic access$getBOOST_TYPE$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/boost/TaskBooster;->BOOST_TYPE:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getDURATION$cp()J
    .locals 2

    sget-wide v0, Lcom/honeyspace/common/boost/TaskBooster;->DURATION:J

    return-wide v0
.end method

.method public static final synthetic access$getSHORT_DURATION$cp()J
    .locals 2

    sget-wide v0, Lcom/honeyspace/common/boost/TaskBooster;->SHORT_DURATION:J

    return-wide v0
.end method


# virtual methods
.method public final boost()V
    .locals 7

    const-string v0, "boost() called"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/common/boost/TaskBooster;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/common/boost/TaskBooster;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/common/boost/TaskBooster$boost$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/common/boost/TaskBooster$boost$1;-><init>(Lcom/honeyspace/common/boost/TaskBooster;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/boost/TaskBooster;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final keepBoosting()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/common/boost/TaskBooster;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/honeyspace/common/boost/TaskBooster;->EXPIRE_BOOST:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/honeyspace/common/boost/TaskBooster;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/honeyspace/common/boost/TaskBooster;->EXPIRE_BOOST:Ljava/lang/Runnable;

    sget-wide v1, Lcom/honeyspace/common/boost/TaskBooster;->DETECT_STOP_EVENT_MS:J

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final start()V
    .locals 1

    const-string v0, "start() called"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/boost/TaskBooster;->timer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    invoke-virtual {p0}, Lcom/honeyspace/common/boost/TaskBooster;->keepBoosting()V

    return-void
.end method

.method public final stop()V
    .locals 2

    const-string v0, "stop() called"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/boost/TaskBooster;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/honeyspace/common/boost/TaskBooster;->EXPIRE_BOOST:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p0, p0, Lcom/honeyspace/common/boost/TaskBooster;->timer:Landroid/os/CountDownTimer;

    invoke-virtual {p0}, Landroid/os/CountDownTimer;->cancel()V

    return-void
.end method
