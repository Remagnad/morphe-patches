.class public final Lbl/c;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static q:Lf/l;


# instance fields
.field public e:J

.field public h:Lbl/d;

.field public i:Z

.field public j:Z

.field public k:Landroid/content/Context;

.field public l:Lbl/b;

.field public m:I

.field public n:I

.field public o:I

.field public final p:Lr6/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lbl/c;->j:Z

    new-instance v0, Lr6/c;

    const/16 v1, 0xa

    invoke-direct {v0, v1, p0}, Lr6/c;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lbl/c;->p:Lr6/c;

    new-instance v0, Lf/l;

    invoke-direct {v0, p0}, Lf/l;-><init>(Lbl/c;)V

    sput-object v0, Lbl/c;->q:Lf/l;

    iput-object p1, p0, Lbl/c;->k:Landroid/content/Context;

    return-void
.end method

.method private setHandlePosition(I)V
    .locals 0

    iget-object p0, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-static {p0, p1}, Lhk/y;->o(Landroid/content/Context;I)F

    move-result p1

    invoke-static {p0, p1}, Lk9/c;->I0(Landroid/content/Context;F)V

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 8

    iget-object v0, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/4 v1, 0x2

    div-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ge p1, v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    iget v4, p0, Lbl/c;->m:I

    if-eq v4, v0, :cond_1

    iget-object v4, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-static {}, Lhk/d;->a()Lhk/d;

    move-result-object v5

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v6, "active_edge_area"

    invoke-virtual {v5, v4, v1, v6, v0}, Lhk/d;->c(Landroid/content/ContentResolver;ILjava/lang/String;I)V

    :cond_1
    invoke-virtual {p0}, Lbl/c;->getLastPosition()Landroid/graphics/Point;

    move-result-object v4

    if-eqz v4, :cond_2

    iget v4, v4, Landroid/graphics/Point;->y:I

    iget v5, p0, Lbl/c;->o:I

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    float-to-int v5, v5

    iget-object v6, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-static {v6}, Lhk/y;->a(Landroid/content/Context;)I

    move-result v7

    invoke-static {v6}, Lhk/y;->f(Landroid/content/Context;)I

    move-result v6

    add-int/2addr v6, v7

    add-int/2addr v4, v5

    sub-int/2addr v4, v6

    iget-object v5, p0, Lbl/c;->h:Lbl/d;

    iget-boolean v5, v5, Lbl/a;->l:Z

    if-nez v5, :cond_3

    iget v5, p0, Lbl/c;->n:I

    if-eq v4, v5, :cond_3

    invoke-direct {p0, v4}, Lbl/c;->setHandlePosition(I)V

    iget-object v4, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-static {v4}, Lk9/c;->P0(Landroid/content/Context;)V

    goto :goto_1

    :cond_2
    const-string v4, "Edge.HandlerDragView"

    const-string v5, "finish() point is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    iget v4, p0, Lbl/c;->m:I

    if-eq v4, v0, :cond_4

    move v0, v3

    goto :goto_2

    :cond_4
    move v0, v2

    :goto_2
    iget-object v4, p0, Lbl/c;->h:Lbl/d;

    if-nez v4, :cond_5

    goto :goto_7

    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lbl/c;->e:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    cmp-long v4, v4, v6

    if-ltz v4, :cond_6

    move v4, v3

    goto :goto_3

    :cond_6
    move v4, v2

    :goto_3
    if-eqz v4, :cond_9

    iget-object v4, p0, Lbl/c;->h:Lbl/d;

    iget-object v5, v4, Lbl/a;->e:Landroid/graphics/Point;

    iget-object v6, v4, Lbl/a;->h:Landroid/graphics/Point;

    iget-object v7, v4, Lbl/a;->a:Landroid/content/Context;

    invoke-static {v7}, Lhk/y;->c(Landroid/content/Context;)I

    move-result v7

    iget v4, v4, Lbl/a;->i:I

    sub-int/2addr v7, v4

    iget v4, v5, Landroid/graphics/Point;->y:I

    iget v5, v6, Landroid/graphics/Point;->y:I

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    div-int/lit8 v7, v7, 0x19

    if-lt v4, v7, :cond_7

    move v4, v3

    goto :goto_4

    :cond_7
    move v4, v2

    :goto_4
    if-eqz v4, :cond_8

    const-string v0, "Up and down"

    goto :goto_5

    :cond_8
    if-eqz v0, :cond_b

    const-string v0, "Right or Left"

    goto :goto_5

    :cond_9
    const-string v0, "Not intend"

    :goto_5
    iget-object v4, p0, Lbl/c;->k:Landroid/content/Context;

    invoke-static {v4, v3}, Lhi/a;->K(Landroid/content/Context;I)Landroid/content/ComponentName;

    move-result-object v4

    if-nez v4, :cond_a

    const-string v4, "null"

    goto :goto_6

    :cond_a
    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    :goto_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    new-array v1, v1, [Ljava/lang/String;

    aput-object v4, v1, v2

    aput-object v0, v1, v3

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->getCustomDimen([Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "EG_0008"

    invoke-static {v5, v1, v0}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->sendEventLogWithoutSI(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    :cond_b
    :goto_7
    iget-object v0, p0, Lbl/c;->h:Lbl/d;

    iget-object v0, v0, Lbl/a;->f:Landroid/graphics/Point;

    iget-object p0, p0, Lbl/c;->k:Landroid/content/Context;

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {p0}, Lhi/a;->Q(Landroid/content/Context;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\n\nHandler move - "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Landroid/icu/text/SimpleDateFormat;

    const-string v5, "MM-dd HH:mm:ss.SSS"

    invoke-direct {v4, v5}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Landroid/icu/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nstartX : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", startY : "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nfinishX : "

    const-string v4, ", finishY : "

    invoke-static {v3, v0, v1, p1, v4}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\nActive area : "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lk9/c;->F(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\nHandler position : "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lk9/c;->L(Landroid/content/Context;)F

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "handler_move"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final b()V
    .locals 4

    const-string v0, "Edge.HandlerDragView"

    const-string v1, "long press handle dismiss"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v1, p0, Lbl/c;->i:Z

    if-nez v1, :cond_0

    const-string p0, "already dismissed"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v0, p0, Lbl/c;->h:Lbl/d;

    if-eqz v0, :cond_1

    iget v1, v0, Lbl/d;->p:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iput-boolean v3, v0, Lbl/a;->l:Z

    iget-object v1, v0, Lbl/a;->b:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, v0, Lbl/a;->o:Lr6/c;

    invoke-virtual {v0}, Lr6/c;->onDismiss()V

    goto :goto_1

    :goto_0
    iput-boolean v3, v0, Lbl/a;->l:Z

    iget-object v1, v0, Lbl/a;->b:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, v0, Lbl/a;->o:Lr6/c;

    invoke-virtual {v0}, Lr6/c;->onDismiss()V

    :cond_1
    :goto_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lbl/c;->i:Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lbl/c;->i:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lbl/c;->b()V

    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lbl/c;->i:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iget-object p0, p0, Lbl/c;->h:Lbl/d;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0, p1}, Lbl/d;->a(II)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public getLastPosition()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lbl/c;->h:Lbl/d;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbl/a;->h:Landroid/graphics/Point;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public setOnHandlerDragViewChanged(Lbl/b;)V
    .locals 0

    iput-object p1, p0, Lbl/c;->l:Lbl/b;

    return-void
.end method
