.class public final Landroidx/dynamicanimation/animation/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/dynamicanimation/animation/b;->e:I

    iput-object p2, p0, Landroidx/dynamicanimation/animation/b;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final doFrame(J)V
    .locals 11

    const/4 p1, 0x1

    iget p2, p0, Landroidx/dynamicanimation/animation/b;->e:I

    iget-object v0, p0, Landroidx/dynamicanimation/animation/b;->h:Ljava/lang/Object;

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    check-cast v0, Landroidx/dynamicanimation/animation/c;

    iget-object p0, v0, Lw0/h;->h:Ljava/lang/Object;

    check-cast p0, Lj4/c;

    iget-object p2, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p2, Landroidx/dynamicanimation/animation/d;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p2, Landroidx/dynamicanimation/animation/d;->e:J

    iget-object p2, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p2, Landroidx/dynamicanimation/animation/d;

    iget-wide v0, p2, Landroidx/dynamicanimation/animation/d;->e:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    iget-object v6, p2, Landroidx/dynamicanimation/animation/d;->b:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v5, v7, :cond_5

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/dynamicanimation/animation/a;

    if-nez v6, :cond_0

    goto :goto_3

    :cond_0
    iget-object v7, p2, Landroidx/dynamicanimation/animation/d;->a:Landroidx/collection/k;

    invoke-virtual {v7, v6}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    if-nez v8, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v8, v8, v2

    if-gez v8, :cond_2

    invoke-virtual {v7, v6}, Landroidx/collection/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    move v7, p1

    goto :goto_2

    :cond_2
    move v7, v4

    :goto_2
    if-eqz v7, :cond_4

    check-cast v6, Landroidx/dynamicanimation/animation/k;

    iget-wide v7, v6, Landroidx/dynamicanimation/animation/k;->i:J

    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    if-nez v9, :cond_3

    iput-wide v0, v6, Landroidx/dynamicanimation/animation/k;->i:J

    iget v7, v6, Landroidx/dynamicanimation/animation/k;->b:F

    invoke-virtual {v6, v7}, Landroidx/dynamicanimation/animation/k;->f(F)V

    goto :goto_3

    :cond_3
    sub-long v7, v0, v7

    iput-wide v0, v6, Landroidx/dynamicanimation/animation/k;->i:J

    invoke-virtual {v6, v7, v8}, Landroidx/dynamicanimation/animation/k;->j(J)Z

    move-result v7

    iget v8, v6, Landroidx/dynamicanimation/animation/k;->b:F

    iget v9, v6, Landroidx/dynamicanimation/animation/k;->g:F

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    iput v8, v6, Landroidx/dynamicanimation/animation/k;->b:F

    iget v9, v6, Landroidx/dynamicanimation/animation/k;->h:F

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iput v8, v6, Landroidx/dynamicanimation/animation/k;->b:F

    invoke-virtual {v6, v8}, Landroidx/dynamicanimation/animation/k;->f(F)V

    if-eqz v7, :cond_4

    invoke-virtual {v6, v4}, Landroidx/dynamicanimation/animation/k;->d(Z)V

    :cond_4
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    iget-boolean p1, p2, Landroidx/dynamicanimation/animation/d;->f:Z

    if-eqz p1, :cond_8

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result p1

    :cond_6
    :goto_4
    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_7

    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_6

    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_4

    :cond_7
    iput-boolean v4, p2, Landroidx/dynamicanimation/animation/d;->f:Z

    :cond_8
    iget-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p1, Landroidx/dynamicanimation/animation/d;

    iget-object p1, p1, Landroidx/dynamicanimation/animation/d;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_a

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/dynamicanimation/animation/d;

    iget-object p1, p0, Landroidx/dynamicanimation/animation/d;->d:Landroidx/dynamicanimation/animation/c;

    if-nez p1, :cond_9

    new-instance p1, Landroidx/dynamicanimation/animation/c;

    iget-object p2, p0, Landroidx/dynamicanimation/animation/d;->c:Lj4/c;

    invoke-direct {p1, p2}, Landroidx/dynamicanimation/animation/c;-><init>(Lj4/c;)V

    iput-object p1, p0, Landroidx/dynamicanimation/animation/d;->d:Landroidx/dynamicanimation/animation/c;

    :cond_9
    iget-object p0, p0, Landroidx/dynamicanimation/animation/d;->d:Landroidx/dynamicanimation/animation/c;

    invoke-virtual {p0}, Landroidx/dynamicanimation/animation/c;->n()V

    :cond_a
    return-void

    :goto_5
    const-string p2, "doFrame : "

    move-object v1, v0

    check-cast v1, Lvb/h;

    iget-boolean v2, v1, Lvb/h;->k:Z

    if-nez v2, :cond_b

    const-string p0, "doFrame return : service is disconnected"

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_b
    iget v2, v1, Lvb/h;->l:I

    if-eq v2, p1, :cond_c

    const/4 p1, 0x2

    if-ne v2, p1, :cond_d

    :cond_c
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_d
    iget-object p0, v1, Lvb/h;->r:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_10

    :try_start_0
    move-object p0, v0

    check-cast p0, Lvb/h;

    iget-object p0, p0, Lvb/h;->r:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    const-string p1, "scrollPosition.poll()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    move-object p1, v0

    check-cast p1, Lvb/h;

    iget-object p1, p1, Lvb/h;->o:Landroid/view/View;

    if-eqz p1, :cond_f

    int-to-float v2, p0

    invoke-virtual {p1, v2}, Landroid/view/View;->setX(F)V

    move-object p1, v0

    check-cast p1, Lvb/h;

    iget-object p1, p1, Lvb/h;->t:Lum/c;

    if-eqz p1, :cond_e

    move-object v3, v0

    check-cast v3, Lvb/h;

    iget-object v3, v3, Lvb/h;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {p1, v2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e
    check-cast v0, Lvb/h;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :cond_f
    const-string p0, "contentView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "doFrame "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_10
    :goto_6
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
