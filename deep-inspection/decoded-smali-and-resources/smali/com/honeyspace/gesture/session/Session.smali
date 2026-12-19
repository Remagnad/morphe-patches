.class public abstract Lcom/honeyspace/gesture/session/Session;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private alreadyClosed:Z

.field private final closeCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/c;",
            ">;"
        }
    .end annotation
.end field

.field private closedTime:J

.field private final id$delegate:Lmm/d;

.field private final openCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lum/c;",
            ">;"
        }
    .end annotation
.end field

.field private openedTime:J

.field private final sessionScope$delegate:Lmm/d;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/honeyspace/gesture/session/Session$sessionScope$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/session/Session$sessionScope$2;-><init>(Lcom/honeyspace/gesture/session/Session;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/session/Session;->sessionScope$delegate:Lmm/d;

    new-instance v0, Lcom/honeyspace/gesture/session/Session$id$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/session/Session$id$2;-><init>(Lcom/honeyspace/gesture/session/Session;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/session/Session;->id$delegate:Lmm/d;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/honeyspace/gesture/session/Session;->openedTime:J

    iput-wide v0, p0, Lcom/honeyspace/gesture/session/Session;->closedTime:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/gesture/session/Session;->openCallbacks:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/gesture/session/Session;->closeCallbacks:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$generateLogId(Lcom/honeyspace/gesture/session/Session;)I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/Session;->generateLogId()I

    move-result p0

    return p0
.end method

.method private final generateLogId()I
    .locals 1

    new-instance p0, Ljava/util/Random;

    invoke-direct {p0}, Ljava/util/Random;-><init>()V

    const/16 v0, 0x384

    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x64

    return p0
.end method


# virtual methods
.method public final asDateString(J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-gez p0, :cond_0

    const-string p0, "NONE"

    return-object p0

    :cond_0
    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string v0, "MM-dd HH:mm:ss.SSS"

    invoke-direct {p0, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "DATE_FORMAT.format(Date(this))"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final close()V
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "close"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->onClose()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/gesture/session/Session;->closedTime:J

    iget-object v0, p0, Lcom/honeyspace/gesture/session/Session;->closeCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lum/c;

    invoke-interface {v1, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/gesture/session/Session;->closeCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public final doOnClose(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "block"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/session/Session;->closeCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final doOnOpen(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "block"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/session/Session;->openCallbacks:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public abstract dump(Ljava/io/PrintWriter;)V
.end method

.method public final getAlreadyClosed()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/Session;->alreadyClosed:Z

    return p0
.end method

.method public final getClosed()Z
    .locals 4

    iget-wide v0, p0, Lcom/honeyspace/gesture/session/Session;->closedTime:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getClosedTime()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/gesture/session/Session;->closedTime:J

    return-wide v0
.end method

.method public final getId()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/Session;->id$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final getOpened()Z
    .locals 4

    iget-wide v0, p0, Lcom/honeyspace/gesture/session/Session;->openedTime:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getOpenedTime()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/gesture/session/Session;->openedTime:J

    return-wide v0
.end method

.method public final getSessionScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/Session;->sessionScope$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public onClose()V
    .locals 0

    return-void
.end method

.method public onOpen()V
    .locals 0

    return-void
.end method

.method public final open()V
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "open"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/gesture/session/Session;->openedTime:J

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->onOpen()V

    iget-object v0, p0, Lcom/honeyspace/gesture/session/Session;->openCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lum/c;

    invoke-interface {v1, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/gesture/session/Session;->openCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public final setAlreadyClosed(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/Session;->alreadyClosed:Z

    return-void
.end method

.method public final setClosedTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/gesture/session/Session;->closedTime:J

    return-void
.end method

.method public final setOpenedTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/gesture/session/Session;->openedTime:J

    return-void
.end method
