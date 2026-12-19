.class final Lcom/honeyspace/common/performance/BinderChecker$Item;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/performance/BinderChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Item"
.end annotation


# instance fields
.field private mainCaller:Ljava/lang/String;

.field private stackTrace:Ljava/lang/String;

.field private startTime:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/common/performance/BinderChecker$Item;->startTime:J

    const-string v0, ""

    iput-object v0, p0, Lcom/honeyspace/common/performance/BinderChecker$Item;->mainCaller:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getMainCaller()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker$Item;->mainCaller:Ljava/lang/String;

    return-object p0
.end method

.method public final getStackTrace()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/performance/BinderChecker$Item;->stackTrace:Ljava/lang/String;

    return-object p0
.end method

.method public final getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/common/performance/BinderChecker$Item;->startTime:J

    return-wide v0
.end method

.method public final setMainCaller(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker$Item;->mainCaller:Ljava/lang/String;

    return-void
.end method

.method public final setStackTrace(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/performance/BinderChecker$Item;->stackTrace:Ljava/lang/String;

    return-void
.end method

.method public final setStartTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/common/performance/BinderChecker$Item;->startTime:J

    return-void
.end method
