.class public final Lxb/e;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SourceFile"


# instance fields
.field public final e:Lum/a;

.field public h:Landroid/view/MotionEvent;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Lxb/n;)V
    .locals 0

    iput-object p1, p0, Lxb/e;->i:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    iput-object p2, p0, Lxb/e;->e:Lum/a;

    return-void
.end method


# virtual methods
.method public final onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    const-string v0, "e"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lxb/e;->i:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    const-string v1, "onDoubleTap"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Lxb/e;->h:Landroid/view/MotionEvent;

    const/4 p0, 0x1

    return p0
.end method

.method public final onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_5

    iget-object v0, p0, Lxb/e;->e:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v3, p0, Lxb/e;->i:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz v0, :cond_0

    const-string p0, "isValidDoubleTap : in gesture event"

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v4

    iget-object v0, p0, Lxb/e;->h:Landroid/view/MotionEvent;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledDoubleTapSlop()I

    move-result v0

    int-to-long v6, v0

    const-wide/16 v8, 0x12c

    cmp-long v0, v4, v8

    if-lez v0, :cond_1

    const-string p0, "isValidDoubleTap time out double tap"

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    iget-object v0, p0, Lxb/e;->h:Landroid/view/MotionEvent;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v0, v4

    float-to-int v0, v0

    iget-object v4, p0, Lxb/e;->h:Landroid/view/MotionEvent;

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v4}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr v4, p1

    float-to-int p1, v4

    iget-object p0, p0, Lxb/e;->h:Landroid/view/MotionEvent;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getFlags()I

    move-result p0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_2

    move p0, v2

    goto :goto_0

    :cond_2
    move p0, v1

    :goto_0
    if-eqz p0, :cond_3

    const-wide/16 v4, 0x0

    goto :goto_1

    :cond_3
    mul-long v4, v6, v6

    :goto_1
    mul-int/2addr v0, v0

    mul-int/2addr p1, p1

    add-int/2addr p1, v0

    int-to-long p0, p1

    cmp-long p0, p0, v4

    if-ltz p0, :cond_4

    const-string p0, "isValidDoubleTap : touch slop exceed"

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_2
    move v2, v1

    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->g()V

    :cond_5
    return v1
.end method
