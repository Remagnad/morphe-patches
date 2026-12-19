.class public final Lvb/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lvb/d;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/common/log/SALogging;

.field public final i:Ljava/lang/String;

.field public j:Lig/c;

.field public k:Z

.field public l:I

.field public m:I

.field public n:Z

.field public o:Landroid/view/View;

.field public final p:Lvb/g;

.field public final q:Lvb/g;

.field public final r:Ljava/util/concurrent/LinkedBlockingQueue;

.field public s:Lcom/honeyspace/ui/common/SPayHandler;

.field public t:Lum/c;

.field public final u:Landroid/support/v4/media/k;

.field public final v:Landroidx/dynamicanimation/animation/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/log/SALogging;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvb/h;->e:Landroid/content/Context;

    iput-object p2, p0, Lvb/h;->h:Lcom/honeyspace/common/log/SALogging;

    const-string p1, "PageOverlayMover"

    iput-object p1, p0, Lvb/h;->i:Ljava/lang/String;

    new-instance p1, Lvb/g;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p0}, Lvb/g;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lvb/h;->p:Lvb/g;

    new-instance p1, Lvb/g;

    const/4 p2, 0x1

    invoke-direct {p1, p2, p0}, Lvb/g;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lvb/h;->q:Lvb/g;

    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object p1, p0, Lvb/h;->r:Ljava/util/concurrent/LinkedBlockingQueue;

    new-instance p1, Landroid/support/v4/media/k;

    const/4 v0, 0x2

    invoke-direct {p1, v0, p0}, Landroid/support/v4/media/k;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lvb/h;->u:Landroid/support/v4/media/k;

    new-instance p1, Landroidx/dynamicanimation/animation/b;

    invoke-direct {p1, p2, p0}, Landroidx/dynamicanimation/animation/b;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lvb/h;->v:Landroidx/dynamicanimation/animation/b;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;I)Z
    .locals 16

    move-object/from16 v1, p0

    const-string v0, "event"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v7

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v8

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getPressure()F

    move-result v9

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getSize()F

    move-result v10

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getMetaState()I

    move-result v11

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getXPrecision()F

    move-result v12

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getYPrecision()F

    move-result v13

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v14

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getEdgeFlags()I

    move-result v15

    move-wide v2, v3

    move-wide v4, v5

    move v6, v0

    invoke-static/range {v2 .. v15}, Landroid/view/MotionEvent;->obtain(JJIFFFFIFFII)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_b

    const/4 v4, 0x2

    const-string v5, "com.samsung.android.app.spage.service.IPageOverlay"

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eq v2, v6, :cond_7

    const/4 v8, 0x3

    if-eq v2, v4, :cond_0

    if-eq v2, v8, :cond_7

    goto/16 :goto_4

    :cond_0
    :try_start_0
    iget v2, v1, Lvb/h;->m:I

    if-nez v2, :cond_3

    const-string v2, "moveStart"

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v1, Lvb/h;->j:Lig/c;

    if-eqz v2, :cond_2

    check-cast v2, Lig/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v9
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v9, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, v9, v3}, Landroid/view/MotionEvent;->writeToParcel(Landroid/os/Parcel;I)V

    iget-object v2, v2, Lig/a;->e:Landroid/os/IBinder;

    invoke-interface {v2, v4, v9, v7, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_1

    sget v2, Lig/b;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :try_start_2
    invoke-virtual {v9}, Landroid/os/Parcel;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v9}, Landroid/os/Parcel;->recycle()V

    throw v0

    :cond_2
    :goto_0
    iput v6, v1, Lvb/h;->m:I

    :cond_3
    iget-object v2, v1, Lvb/h;->j:Lig/c;

    if-eqz v2, :cond_6

    if-lez p2, :cond_4

    move/from16 v4, p2

    goto :goto_1

    :cond_4
    move v4, v3

    :goto_1
    check-cast v2, Lig/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v9
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    invoke-virtual {v9, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, v9, v3}, Landroid/view/MotionEvent;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-virtual {v9, v4}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, v2, Lig/a;->e:Landroid/os/IBinder;

    invoke-interface {v0, v8, v9, v7, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-nez v0, :cond_5

    sget v0, Lig/b;->e:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_5
    :try_start_4
    invoke-virtual {v9}, Landroid/os/Parcel;->recycle()V

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-virtual {v9}, Landroid/os/Parcel;->recycle()V

    throw v0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Exception occurred while on move : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    :goto_2
    return v6

    :cond_7
    iget v2, v1, Lvb/h;->m:I

    if-ne v2, v6, :cond_c

    const-string v2, "moveFinish"

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v1, Lvb/h;->j:Lig/c;

    if-eqz v2, :cond_9

    check-cast v2, Lig/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8

    :try_start_5
    invoke-virtual {v8, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, v8, v3}, Landroid/view/MotionEvent;->writeToParcel(Landroid/os/Parcel;I)V

    iget-object v0, v2, Lig/a;->e:Landroid/os/IBinder;

    const/4 v2, 0x4

    invoke-interface {v0, v2, v8, v7, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-nez v0, :cond_8

    sget v0, Lig/b;->e:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_8
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    goto :goto_3

    :catchall_2
    move-exception v0

    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    throw v0

    :cond_9
    :goto_3
    iput v3, v1, Lvb/h;->m:I

    iget-object v0, v1, Lvb/h;->s:Lcom/honeyspace/ui/common/SPayHandler;

    if-eqz v0, :cond_a

    invoke-static {v0, v3, v3, v4, v7}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler$default(Lcom/honeyspace/ui/common/SPayHandler;ZZILjava/lang/Object;)V

    goto :goto_4

    :cond_a
    const-string v0, "sPayHandler"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :cond_b
    invoke-virtual/range {p0 .. p0}, Lvb/h;->g()V

    :cond_c
    :goto_4
    return v3
.end method

.method public final b()V
    .locals 5

    invoke-virtual {p0}, Lvb/h;->j()V

    :try_start_0
    iget-object v0, p0, Lvb/h;->j:Lig/c;

    if-eqz v0, :cond_1

    check-cast v0, Lig/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v2, "com.samsung.android.app.spage.service.IPageOverlay"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v0, v0, Lig/a;->e:Landroid/os/IBinder;

    const/4 v2, 0x1

    const/16 v3, 0xd

    const/4 v4, 0x0

    invoke-interface {v0, v3, v1, v4, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-nez v0, :cond_0

    sget v0, Lig/b;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :try_start_2
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "exception while calling onDeselect "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final c()V
    .locals 2

    iget-boolean v0, p0, Lvb/h;->k:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lvb/h;->n:Z

    invoke-virtual {p0}, Lvb/h;->h()V

    return-void

    :cond_0
    invoke-virtual {p0, v1}, Lvb/h;->i(I)V

    return-void
.end method

.method public final configurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lvb/h;->j:Lig/c;

    if-eqz v0, :cond_0

    check-cast v0, Lig/a;

    invoke-virtual {v0, p1}, Lig/a;->Y(Landroid/content/res/Configuration;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "configurationChanged: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public final d()V
    .locals 0

    invoke-virtual {p0}, Lvb/h;->h()V

    return-void
.end method

.method public final e(Z)V
    .locals 4

    iget-boolean v0, p0, Lvb/h;->k:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eqz p1, :cond_1

    move p1, v1

    goto :goto_0

    :cond_1
    move p1, v0

    :goto_0
    :try_start_0
    iget-object v2, p0, Lvb/h;->j:Lig/c;

    if-eqz v2, :cond_3

    iput v1, p0, Lvb/h;->l:I

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    iget-object v3, p0, Lvb/h;->v:Landroidx/dynamicanimation/animation/b;

    invoke-virtual {v1, v3}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    check-cast v2, Lig/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v3, "com.samsung.android.app.spage.service.IPageOverlay"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p1, v2, Lig/a;->e:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-interface {p1, v3, v1, v2, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    if-nez p1, :cond_2

    sget p1, Lig/b;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    :try_start_2
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "closeMinusOnePage : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final f()V
    .locals 0

    return-void
.end method

.method public final g()V
    .locals 10

    invoke-virtual {p0}, Lvb/h;->h()V

    iget-object v0, p0, Lvb/h;->h:Lcom/honeyspace/common/log/SALogging;

    iget-object v1, p0, Lvb/h;->e:Landroid/content/Context;

    const-string v2, "101"

    const-string v3, "1062"

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lvb/h;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final h()V
    .locals 4

    iget-boolean v0, p0, Lvb/h;->k:Z

    if-nez v0, :cond_0

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.android.app.spage.action.BIND_PAGE_OVERLAY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.samsung.android.app.spage"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lvb/h;->e:Landroid/content/Context;

    iget-object v2, p0, Lvb/h;->u:Landroid/support/v4/media/k;

    const/16 v3, 0x201

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    const-string v0, "bindOverlayService"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bindOverlayService SecurityException : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public final i(I)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lvb/h;->j:Lig/c;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    iput v1, p0, Lvb/h;->l:I

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v2

    iget-object v3, p0, Lvb/h;->v:Landroidx/dynamicanimation/animation/b;

    invoke-virtual {v2, v3}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    check-cast v0, Lig/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v3, "com.samsung.android.app.spage.service.IPageOverlay"

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p1, v0, Lig/a;->e:Landroid/os/IBinder;

    const/4 v0, 0x0

    const/4 v3, 0x7

    invoke-interface {p1, v3, v2, v0, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    if-nez p1, :cond_0

    sget p1, Lig/b;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :try_start_2
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p1
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startMinusOnePage : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final j()V
    .locals 2

    iget-boolean v0, p0, Lvb/h;->k:Z

    if-eqz v0, :cond_0

    const-string v0, "unbindOverlayService"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lvb/h;->u:Landroid/support/v4/media/k;

    iget-object v1, p0, Lvb/h;->e:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lvb/h;->k:Z

    :cond_0
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 0

    invoke-virtual {p0}, Lvb/h;->h()V

    return-void
.end method

.method public final onDestroy()V
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "updateActivityLifecycleState : 5"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lvb/h;->j:Lig/c;

    if-eqz v1, :cond_1

    check-cast v1, Lig/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v3, "com.samsung.android.app.spage.service.IPageOverlay"

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v1, v1, Lig/a;->e:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x6

    invoke-interface {v1, v4, v2, v0, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    if-nez v1, :cond_0

    sget v1, Lig/b;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :try_start_2
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw v1
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDestroy : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_0
    iput-object v0, p0, Lvb/h;->j:Lig/c;

    invoke-virtual {p0}, Lvb/h;->j()V

    return-void
.end method
