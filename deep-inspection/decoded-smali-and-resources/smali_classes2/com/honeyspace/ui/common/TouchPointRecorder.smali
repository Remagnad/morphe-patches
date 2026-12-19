.class public final Lcom/honeyspace/ui/common/TouchPointRecorder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private first:Landroid/graphics/PointF;

.field private history:Ljava/lang/StringBuilder;

.field private last:Landroid/graphics/PointF;

.field private startTime:J


# direct methods
.method public constructor <init>(Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 1

    const-string v0, "first"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "last"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->first:Landroid/graphics/PointF;

    iput-object p2, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->last:Landroid/graphics/PointF;

    .line 2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->history:Ljava/lang/StringBuilder;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/graphics/PointF;Landroid/graphics/PointF;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    move-object p2, p1

    .line 3
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/TouchPointRecorder;-><init>(Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-void
.end method

.method private final saveHistory(FFJ)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->history:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 p1, 0x2c

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-wide p0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->startTime:J

    sub-long/2addr p3, p0

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "ms"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7c

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->first:Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->last:Landroid/graphics/PointF;

    invoke-virtual {v0, v1, v1}, Landroid/graphics/PointF;->set(FF)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->startTime:J

    iget-object p0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->history:Ljava/lang/StringBuilder;

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    return-void
.end method

.method public final getDeltaX()F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->last:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object p0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->first:Landroid/graphics/PointF;

    iget p0, p0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, p0

    return v0
.end method

.method public final getDeltaY()F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->last:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iget-object p0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->first:Landroid/graphics/PointF;

    iget p0, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, p0

    return v0
.end method

.method public final getHistory()Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->history:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public final getLastX()F
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->last:Landroid/graphics/PointF;

    iget p0, p0, Landroid/graphics/PointF;->x:F

    return p0
.end method

.method public final getLastY()F
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->last:Landroid/graphics/PointF;

    iget p0, p0, Landroid/graphics/PointF;->y:F

    return p0
.end method

.method public final getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->startTime:J

    return-wide v0
.end method

.method public final setFirst(FF)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->first:Landroid/graphics/PointF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->last:Landroid/graphics/PointF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/PointF;->set(FF)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->startTime:J

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/honeyspace/ui/common/TouchPointRecorder;->saveHistory(FFJ)V

    return-void
.end method

.method public final setHistory(Ljava/lang/StringBuilder;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->history:Ljava/lang/StringBuilder;

    return-void
.end method

.method public final setStartTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->startTime:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->history:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "history.toString()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final updateLast(FF)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/TouchPointRecorder;->last:Landroid/graphics/PointF;

    iput p1, v0, Landroid/graphics/PointF;->x:F

    iput p2, v0, Landroid/graphics/PointF;->y:F

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/honeyspace/ui/common/TouchPointRecorder;->saveHistory(FFJ)V

    return-void
.end method
