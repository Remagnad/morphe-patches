.class public final Lcom/honeyspace/common/boost/DvfsManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/boost/DvfsManager$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/boost/DvfsManager$Companion;

.field private static final DEFAULT_PAGE_SWIPE_MS:I = 0x2710

.field private static final HINT_APP_LAUNCH:Ljava/lang/String; = "APP_LAUNCH"

.field private static final HINT_APP_LAUNCH_ID:I = 0x12

.field private static final HINT_PAGE_SWIPE:Ljava/lang/String; = "LAUNCHER_TOUCH"

.field private static final HINT_PAGE_SWIPE_ID:I = 0xc

.field private static final HINT_RECENTS_GESTURE_BOOSTER:Ljava/lang/String; = "RECENTS_GESTURE_BOOSTER"

.field private static final HINT_RECENTS_GESTURE_BOOSTER_ID:I = 0x1b58


# instance fields
.field private final appLaunchBooster:Lcom/samsung/android/os/SemDvfsManager;

.field private boostStart:J

.field public customFrequencyManager:Lcom/honeyspace/common/boost/CustomFrequencyManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final fastRecyclerViewBooster:Lcom/samsung/android/os/SemDvfsManager;

.field private final gestureBooster:Lcom/samsung/android/os/SemDvfsManager;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/boost/DvfsManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/boost/DvfsManager$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/boost/DvfsManager;->Companion:Lcom/honeyspace/common/boost/DvfsManager$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/common/boost/DvfsManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/common/boost/DvfsManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p2, "DvfsManager"

    iput-object p2, p0, Lcom/honeyspace/common/boost/DvfsManager;->tag:Ljava/lang/String;

    const-string p2, "RECENTS_GESTURE_BOOSTER"

    const/16 p3, 0x1b58

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/common/boost/DvfsManager;->createInstance(Landroid/content/Context;Ljava/lang/String;I)Lcom/samsung/android/os/SemDvfsManager;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/boost/DvfsManager;->gestureBooster:Lcom/samsung/android/os/SemDvfsManager;

    const-string p2, "APP_LAUNCH"

    const/16 p3, 0x12

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/common/boost/DvfsManager;->createInstance(Landroid/content/Context;Ljava/lang/String;I)Lcom/samsung/android/os/SemDvfsManager;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/boost/DvfsManager;->appLaunchBooster:Lcom/samsung/android/os/SemDvfsManager;

    const-string p2, "LAUNCHER_TOUCH"

    const/16 p3, 0xc

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/common/boost/DvfsManager;->createInstance(Landroid/content/Context;Ljava/lang/String;I)Lcom/samsung/android/os/SemDvfsManager;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/boost/DvfsManager;->fastRecyclerViewBooster:Lcom/samsung/android/os/SemDvfsManager;

    return-void
.end method

.method public static final synthetic access$getGestureBooster$p(Lcom/honeyspace/common/boost/DvfsManager;)Lcom/samsung/android/os/SemDvfsManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/boost/DvfsManager;->gestureBooster:Lcom/samsung/android/os/SemDvfsManager;

    return-object p0
.end method

.method private final createInstance(Landroid/content/Context;Ljava/lang/String;I)Lcom/samsung/android/os/SemDvfsManager;
    .locals 0

    invoke-static {p1, p2}, Lcom/samsung/android/os/SemDvfsManager;->createInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/samsung/android/os/SemDvfsManager;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/samsung/android/os/SemDvfsManager;->setHint(I)V

    return-object p0
.end method


# virtual methods
.method public final boostAppLaunch(Landroid/content/Intent;)V
    .locals 1

    const-string v0, "intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "acquireAppLaunch"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/boost/DvfsManager;->appLaunchBooster:Lcom/samsung/android/os/SemDvfsManager;

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    :cond_1
    invoke-virtual {p0, v0}, Lcom/samsung/android/os/SemDvfsManager;->acquire(Ljava/lang/String;)V

    return-void
.end method

.method public final boostHomeGesture()V
    .locals 7

    const-string v0, "HOME_GESTURE_BOOSTER acquire"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/common/boost/DvfsManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/common/boost/DvfsManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/common/boost/DvfsManager$boostHomeGesture$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/common/boost/DvfsManager$boostHomeGesture$1;-><init>(Lcom/honeyspace/common/boost/DvfsManager;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final boostPageSwipe()V
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/honeyspace/common/boost/DvfsManager;->boostStart:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "boostPageSwipe takenTime: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/boost/DvfsManager;->fastRecyclerViewBooster:Lcom/samsung/android/os/SemDvfsManager;

    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Lcom/samsung/android/os/SemDvfsManager;->acquire(I)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/common/boost/DvfsManager;->boostStart:J

    :cond_0
    return-void
.end method

.method public final getCustomFrequencyManager()Lcom/honeyspace/common/boost/CustomFrequencyManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/boost/DvfsManager;->customFrequencyManager:Lcom/honeyspace/common/boost/CustomFrequencyManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "customFrequencyManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/boost/DvfsManager;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final releaseHomeGesture()V
    .locals 7

    const-string v0, "HOME_GESTURE_BOOSTER release"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/common/boost/DvfsManager;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/common/boost/DvfsManager;->transitionDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/common/boost/DvfsManager$releaseHomeGesture$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/common/boost/DvfsManager$releaseHomeGesture$1;-><init>(Lcom/honeyspace/common/boost/DvfsManager;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final releasePageSwipe()V
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/honeyspace/common/boost/DvfsManager;->boostStart:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "releasePageSwipe takenTime: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/boost/DvfsManager;->fastRecyclerViewBooster:Lcom/samsung/android/os/SemDvfsManager;

    invoke-virtual {v0}, Lcom/samsung/android/os/SemDvfsManager;->release()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/honeyspace/common/boost/DvfsManager;->boostStart:J

    :cond_0
    return-void
.end method

.method public final setCustomFrequencyManager(Lcom/honeyspace/common/boost/CustomFrequencyManager;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/boost/DvfsManager;->customFrequencyManager:Lcom/honeyspace/common/boost/CustomFrequencyManager;

    return-void
.end method
