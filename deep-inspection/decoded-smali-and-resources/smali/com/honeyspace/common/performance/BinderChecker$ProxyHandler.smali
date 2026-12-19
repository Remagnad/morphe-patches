.class public final Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/performance/BinderChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ProxyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/performance/BinderChecker;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/performance/BinderChecker;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;->this$0:Lcom/honeyspace/common/performance/BinderChecker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    const-string v0, "proxy"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "method"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "args"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onTransactStarted"

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p2, :cond_3

    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;->this$0:Lcom/honeyspace/common/performance/BinderChecker;

    invoke-static {p0}, Lcom/honeyspace/common/performance/BinderChecker;->access$getEnabled$p(Lcom/honeyspace/common/performance/BinderChecker;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object v2

    :cond_0
    array-length p0, p3

    const/4 p1, 0x3

    if-ne p0, p1, :cond_2

    aget-object p0, p3, v1

    instance-of p0, p0, Landroid/os/IBinder;

    if-eqz p0, :cond_2

    aget-object p0, p3, v0

    instance-of p0, p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    const/4 p0, 0x2

    aget-object p0, p3, p0

    instance-of p0, p0, Ljava/lang/Integer;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Lcom/honeyspace/common/performance/BinderChecker$Item;

    invoke-direct {p0}, Lcom/honeyspace/common/performance/BinderChecker$Item;-><init>()V

    return-object p0

    :cond_2
    :goto_0
    return-object v2

    :cond_3
    const-string p2, "onTransactEnded"

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Ldagger/hilt/android/internal/ThreadUtil;->isMainThread()Z

    move-result p1

    if-eqz p1, :cond_5

    aget-object p1, p3, v1

    instance-of p1, p1, Lcom/honeyspace/common/performance/BinderChecker$Item;

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/honeyspace/common/performance/BinderChecker;->access$getSTraceBinderCallCount$cp()I

    move-result p1

    add-int/2addr p1, v0

    invoke-static {p1}, Lcom/honeyspace/common/performance/BinderChecker;->access$setSTraceBinderCallCount$cp(I)V

    aget-object p1, p3, v1

    const-string p2, "null cannot be cast to non-null type com.honeyspace.common.performance.BinderChecker.Item"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/common/performance/BinderChecker$Item;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p2

    invoke-virtual {p1}, Lcom/honeyspace/common/performance/BinderChecker$Item;->getStartTime()J

    move-result-wide v0

    sub-long/2addr p2, v0

    sget-object v0, Lcom/honeyspace/common/performance/BinderChecker;->Companion:Lcom/honeyspace/common/performance/BinderChecker$Companion;

    iget-object v1, p0, Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;->this$0:Lcom/honeyspace/common/performance/BinderChecker;

    invoke-static {v1}, Lcom/honeyspace/common/performance/BinderChecker;->access$getBinderOption$p(Lcom/honeyspace/common/performance/BinderChecker;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x14

    const-string v4, "  "

    invoke-static {v0, v3, v4, p1, v1}, Lcom/honeyspace/common/performance/BinderChecker$Companion;->access$getCallers(Lcom/honeyspace/common/performance/BinderChecker$Companion;ILjava/lang/String;Lcom/honeyspace/common/performance/BinderChecker$Item;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;->this$0:Lcom/honeyspace/common/performance/BinderChecker;

    invoke-virtual {p1}, Lcom/honeyspace/common/performance/BinderChecker$Item;->getMainCaller()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v0}, Lcom/honeyspace/common/performance/BinderChecker;->access$isContainsAllowList(Lcom/honeyspace/common/performance/BinderChecker;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;->this$0:Lcom/honeyspace/common/performance/BinderChecker;

    invoke-virtual {p1}, Lcom/honeyspace/common/performance/BinderChecker$Item;->getMainCaller()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v0, p2, p3}, Lcom/honeyspace/common/performance/BinderChecker;->access$collect(Lcom/honeyspace/common/performance/BinderChecker;Ljava/lang/String;Ljava/lang/String;J)V

    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker$ProxyHandler;->this$0:Lcom/honeyspace/common/performance/BinderChecker;

    const-wide/32 v0, 0xf4240

    div-long/2addr p2, v0

    invoke-virtual {p1}, Lcom/honeyspace/common/performance/BinderChecker$Item;->getStackTrace()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "** "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "ms\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-object v2
.end method
