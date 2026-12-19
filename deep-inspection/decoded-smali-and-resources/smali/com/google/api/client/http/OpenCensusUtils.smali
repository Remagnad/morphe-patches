.class public Lcom/google/api/client/http/OpenCensusUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final SPAN_NAME_HTTP_REQUEST_EXECUTE:Ljava/lang/String;

.field private static final idGenerator:Ljava/util/concurrent/atomic/AtomicLong;

.field private static volatile isRecordEvent:Z

.field private static final logger:Ljava/util/logging/Logger;

.field static volatile propagationTextFormat:Lkm/b;

.field static volatile propagationTextFormatSetter:Lkm/a;

.field private static final tracer:Lim/r;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const-class v0, Lcom/google/api/client/http/OpenCensusUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/google/api/client/http/OpenCensusUtils;->logger:Ljava/util/logging/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Sent."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v1, Lcom/google/api/client/http/HttpRequest;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".execute"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/api/client/http/OpenCensusUtils;->SPAN_NAME_HTTP_REQUEST_EXECUTE:Ljava/lang/String;

    sget-object v0, Lim/t;->b:Lim/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lim/r;->a:Lim/q;

    sput-object v0, Lcom/google/api/client/http/OpenCensusUtils;->tracer:Lim/r;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/google/api/client/http/OpenCensusUtils;->idGenerator:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/api/client/http/OpenCensusUtils;->isRecordEvent:Z

    const/4 v1, 0x0

    sput-object v1, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormat:Lkm/b;

    sput-object v1, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormatSetter:Lkm/a;

    :try_start_0
    new-instance v1, Lhm/a;

    invoke-direct {v1}, Lhm/a;-><init>()V

    sput-object v1, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormat:Lkm/b;

    new-instance v1, Lcom/google/api/client/http/OpenCensusUtils$1;

    invoke-direct {v1}, Lcom/google/api/client/http/OpenCensusUtils$1;-><init>()V

    sput-object v1, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormatSetter:Lkm/a;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    sget-object v2, Lcom/google/api/client/http/OpenCensusUtils;->logger:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v4, "Cannot initialize default OpenCensus HTTP propagation text format."

    invoke-virtual {v2, v3, v4, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    :try_start_1
    sget-object v1, Lim/t;->b:Lim/n;

    iget-object v1, v1, Lim/n;->a:Lw6/f;

    iget-object v1, v1, Lw6/f;->h:Ljava/lang/Object;

    check-cast v1, Lxn/s;

    sget-object v2, Lcom/google/api/client/http/OpenCensusUtils;->SPAN_NAME_HTTP_REQUEST_EXECUTE:Ljava/lang/String;

    sget-object v3, Lq7/o;->h:Lq7/m;

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    if-eqz v2, :cond_0

    new-instance v2, Lq7/d0;

    invoke-direct {v2, v0, v3}, Lq7/d0;-><init>(I[Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Lxn/s;->Z(Lq7/d0;)V

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "at index 0"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    move-exception v0

    sget-object v1, Lcom/google/api/client/http/OpenCensusUtils;->logger:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v3, "Cannot register default OpenCensus span names for collection."

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getEndSpanOptions(Ljava/lang/Integer;)Lim/f;
    .locals 2

    sget-object v0, Lim/f;->a:Lim/a;

    new-instance v0, Lzh/a;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lzh/a;-><init>(I)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, v0, Lzh/a;->h:Ljava/lang/Object;

    if-nez p0, :cond_0

    sget-object p0, Lim/m;->e:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/google/api/client/http/HttpStatusCodes;->isSuccess(I)Z

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 v1, 0x190

    if-eq p0, v1, :cond_6

    const/16 v1, 0x191

    if-eq p0, v1, :cond_5

    const/16 v1, 0x193

    if-eq p0, v1, :cond_4

    const/16 v1, 0x194

    if-eq p0, v1, :cond_3

    const/16 v1, 0x19c

    if-eq p0, v1, :cond_2

    const/16 v1, 0x1f4

    if-eq p0, v1, :cond_1

    sget-object p0, Lim/m;->e:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    sget-object p0, Lim/m;->k:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    goto :goto_0

    :cond_2
    sget-object p0, Lim/m;->j:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    goto :goto_0

    :cond_3
    sget-object p0, Lim/m;->g:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    goto :goto_0

    :cond_4
    sget-object p0, Lim/m;->h:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    goto :goto_0

    :cond_5
    sget-object p0, Lim/m;->i:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    goto :goto_0

    :cond_6
    sget-object p0, Lim/m;->f:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    goto :goto_0

    :cond_7
    sget-object p0, Lim/m;->d:Lim/m;

    iput-object p0, v0, Lzh/a;->i:Ljava/lang/Object;

    :goto_0
    invoke-virtual {v0}, Lzh/a;->d()Lim/a;

    move-result-object p0

    return-object p0
.end method

.method public static getTracer()Lim/r;
    .locals 1

    sget-object v0, Lcom/google/api/client/http/OpenCensusUtils;->tracer:Lim/r;

    return-object v0
.end method

.method public static isRecordEvent()Z
    .locals 1

    sget-boolean v0, Lcom/google/api/client/http/OpenCensusUtils;->isRecordEvent:Z

    return v0
.end method

.method public static propagateTracingContext(Lim/i;Lcom/google/api/client/http/HttpHeaders;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const-string v3, "span should not be null."

    invoke-static {v2, v3}, Lcom/google/api/client/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    const-string v1, "headers should not be null."

    invoke-static {v0, v1}, Lcom/google/api/client/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    sget-object v0, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormat:Lkm/b;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormatSetter:Lkm/a;

    if-eqz v0, :cond_2

    sget-object v0, Lim/d;->c:Lim/d;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormat:Lkm/b;

    iget-object p0, p0, Lim/i;->a:Lim/j;

    sget-object v1, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormatSetter:Lkm/a;

    invoke-virtual {v0, p0, p1, v1}, Lkm/b;->a(Lim/j;Ljava/lang/Object;Lkm/a;)V

    :cond_2
    return-void
.end method

.method public static recordMessageEvent(Lim/i;JLim/g;)V
    .locals 6

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "span should not be null."

    invoke-static {v0, v1}, Lcom/google/api/client/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    move-wide p1, v0

    :cond_1
    sget-object v2, Lcom/google/api/client/http/OpenCensusUtils;->idGenerator:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v2

    new-instance v4, Lw8/h0;

    const/16 v5, 0x17

    invoke-direct {v4, v5}, Lw8/h0;-><init>(I)V

    if-eqz p3, :cond_7

    iput-object p3, v4, Lw8/h0;->a:Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    iput-object p3, v4, Lw8/h0;->b:Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    iput-object p3, v4, Lw8/h0;->c:Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    iput-object p3, v4, Lw8/h0;->d:Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, v4, Lw8/h0;->c:Ljava/lang/Object;

    iget-object p1, v4, Lw8/h0;->a:Ljava/lang/Object;

    check-cast p1, Lim/g;

    if-nez p1, :cond_2

    const-string p1, " type"

    goto :goto_1

    :cond_2
    const-string p1, ""

    :goto_1
    iget-object p2, v4, Lw8/h0;->b:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Long;

    if-nez p2, :cond_3

    const-string p2, " messageId"

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_3
    iget-object p2, v4, Lw8/h0;->c:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Long;

    if-nez p2, :cond_4

    const-string p2, " uncompressedMessageSize"

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_4
    iget-object p2, v4, Lw8/h0;->d:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Long;

    if-nez p2, :cond_5

    const-string p2, " compressedMessageSize"

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6

    iget-object p1, v4, Lw8/h0;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    iget-object p1, v4, Lw8/h0;->c:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    iget-object p1, v4, Lw8/h0;->d:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    check-cast p0, Lim/d;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p2, "Missing required properties:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "type"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static recordReceivedMessageEvent(Lim/i;J)V
    .locals 1

    sget-object v0, Lim/g;->h:Lim/g;

    invoke-static {p0, p1, p2, v0}, Lcom/google/api/client/http/OpenCensusUtils;->recordMessageEvent(Lim/i;JLim/g;)V

    return-void
.end method

.method public static recordSentMessageEvent(Lim/i;J)V
    .locals 1

    sget-object v0, Lim/g;->e:Lim/g;

    invoke-static {p0, p1, p2, v0}, Lcom/google/api/client/http/OpenCensusUtils;->recordMessageEvent(Lim/i;JLim/g;)V

    return-void
.end method

.method public static setIsRecordEvent(Z)V
    .locals 0

    sput-boolean p0, Lcom/google/api/client/http/OpenCensusUtils;->isRecordEvent:Z

    return-void
.end method

.method public static setPropagationTextFormat(Lkm/b;)V
    .locals 0

    sput-object p0, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormat:Lkm/b;

    return-void
.end method

.method public static setPropagationTextFormatSetter(Lkm/a;)V
    .locals 0

    sput-object p0, Lcom/google/api/client/http/OpenCensusUtils;->propagationTextFormatSetter:Lkm/a;

    return-void
.end method
