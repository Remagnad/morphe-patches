.class public abstract Lcom/samsung/android/gtscell/log/GLoggerBase;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/gtscell/log/GLogger;


# instance fields
.field private final debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;Ljava/lang/String;)V
    .locals 1

    const-string v0, "debugLevel"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tag"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

    iput-object p2, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public varargs debug(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 4

    const-string v0, "msg"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "obj"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

    invoke-interface {v0}, Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;->getLevel()Lcom/samsung/android/gtscell/log/GLogger$Level;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gtscell/log/GLogger$Level;->DEBUG:Lcom/samsung/android/gtscell/log/GLogger$Level;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p1, 0x64

    const/16 v2, 0x36

    const-string v3, " "

    invoke-static {p2, v3, p1, v2}, Lnm/j;->j1([Ljava/lang/Object;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, v1, p1, p2}, Lcom/samsung/android/gtscell/log/GLoggerBase;->message(Lcom/samsung/android/gtscell/log/GLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public varargs error(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 4

    const-string v0, "msg"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "obj"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object v0, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

    invoke-interface {v0}, Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;->getLevel()Lcom/samsung/android/gtscell/log/GLogger$Level;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gtscell/log/GLogger$Level;->ERROR:Lcom/samsung/android/gtscell/log/GLogger$Level;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p1, 0x64

    const/16 v2, 0x36

    const-string v3, " "

    .line 7
    invoke-static {p2, v3, p1, v2}, Lnm/j;->j1([Ljava/lang/Object;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 8
    invoke-virtual {p0, v1, p1, p2}, Lcom/samsung/android/gtscell/log/GLoggerBase;->message(Lcom/samsung/android/gtscell/log/GLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public varargs error(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 4

    const-string v0, "throwable"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "msg"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "obj"

    invoke-static {p3, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

    invoke-interface {v0}, Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;->getLevel()Lcom/samsung/android/gtscell/log/GLogger$Level;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gtscell/log/GLogger$Level;->ERROR:Lcom/samsung/android/gtscell/log/GLogger$Level;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p2, 0x64

    const/16 v2, 0x36

    const-string v3, " "

    .line 3
    invoke-static {p3, v3, p2, v2}, Lnm/j;->j1([Ljava/lang/Object;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4
    invoke-virtual {p0, v1, p2, p1}, Lcom/samsung/android/gtscell/log/GLoggerBase;->message(Lcom/samsung/android/gtscell/log/GLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public varargs info(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 4

    const-string v0, "msg"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "obj"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

    invoke-interface {v0}, Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;->getLevel()Lcom/samsung/android/gtscell/log/GLogger$Level;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gtscell/log/GLogger$Level;->INFO:Lcom/samsung/android/gtscell/log/GLogger$Level;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p1, 0x64

    const/16 v2, 0x36

    const-string v3, " "

    invoke-static {p2, v3, p1, v2}, Lnm/j;->j1([Ljava/lang/Object;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, v1, p1, p2}, Lcom/samsung/android/gtscell/log/GLoggerBase;->message(Lcom/samsung/android/gtscell/log/GLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public abstract message(Lcom/samsung/android/gtscell/log/GLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V
.end method

.method public setLevel(Lcom/samsung/android/gtscell/log/GLogger$Level;)Lcom/samsung/android/gtscell/log/GLogger;
    .locals 1

    const-string v0, "level"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

    invoke-interface {v0, p1}, Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;->setLevel(Lcom/samsung/android/gtscell/log/GLogger$Level;)V

    return-object p0
.end method

.method public varargs warning(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 4

    const-string v0, "msg"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "obj"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object v0, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

    invoke-interface {v0}, Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;->getLevel()Lcom/samsung/android/gtscell/log/GLogger$Level;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gtscell/log/GLogger$Level;->WARNING:Lcom/samsung/android/gtscell/log/GLogger$Level;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p1, 0x64

    const/16 v2, 0x36

    const-string v3, " "

    .line 7
    invoke-static {p2, v3, p1, v2}, Lnm/j;->j1([Ljava/lang/Object;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 8
    invoke-virtual {p0, v1, p1, p2}, Lcom/samsung/android/gtscell/log/GLoggerBase;->message(Lcom/samsung/android/gtscell/log/GLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public varargs warning(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 4

    const-string v0, "throwable"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "msg"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "obj"

    invoke-static {p3, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->debugLevel:Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;

    invoke-interface {v0}, Lcom/samsung/android/gtscell/log/GLogger$DebugLevel;->getLevel()Lcom/samsung/android/gtscell/log/GLogger$Level;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gtscell/log/GLogger$Level;->WARNING:Lcom/samsung/android/gtscell/log/GLogger$Level;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/samsung/android/gtscell/log/GLoggerBase;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 p2, 0x64

    const/16 v2, 0x36

    const-string v3, " "

    .line 3
    invoke-static {p3, v3, p2, v2}, Lnm/j;->j1([Ljava/lang/Object;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 4
    invoke-virtual {p0, v1, p2, p1}, Lcom/samsung/android/gtscell/log/GLoggerBase;->message(Lcom/samsung/android/gtscell/log/GLogger$Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
