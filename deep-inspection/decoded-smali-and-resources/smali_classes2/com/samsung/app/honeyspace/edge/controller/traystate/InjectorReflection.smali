.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "Edge.InjectorReflection"


# instance fields
.field private final mBinder:Landroid/os/IBinder;

.field private final mContext:Landroid/content/Context;

.field private mDownEvent:Landroid/view/MotionEvent;

.field private mDownX:I

.field private mDownY:I

.field private mIsInjected:Z

.field private final mMotionEvents:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/InputEvent;",
            ">;"
        }
    .end annotation
.end field

.field private mSpenGestureManagerReflection:Lek/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/IBinder;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mMotionEvents:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mBinder:Landroid/os/IBinder;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mContext:Landroid/content/Context;

    :try_start_0
    new-instance p1, Lek/b;

    invoke-direct {p1}, Lek/b;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mSpenGestureManagerReflection:Lek/b;
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public forceInject(Landroid/view/MotionEvent;)V
    .locals 10

    const-string v0, "forceInject :"

    const-string v1, "forceInject error :"

    monitor-enter p0

    :try_start_0
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/view/MotionEvent;->setLocation(FF)V

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mMotionEvents:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mMotionEvents:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mSpenGestureManagerReflection:Lek/b;

    if-eqz v3, :cond_0

    iget v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mDownX:I

    iget v5, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mDownY:I

    iget-object v6, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mMotionEvents:Ljava/util/ArrayList;

    iget-object v7, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mBinder:Landroid/os/IBinder;

    invoke-static {}, Ltm/a;->A()Lbk/b;

    move-result-object v2

    iget-object v8, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mSpenGestureManagerReflection:Lek/b;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8}, Lek/b;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v8, v9}, Lbk/b;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual/range {v3 .. v8}, Lek/b;->b(IILjava/util/ArrayList;Landroid/os/IBinder;Ljava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    iget-boolean v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mIsInjected:Z

    if-nez v2, :cond_1

    const-string v2, "Edge.InjectorReflection"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mIsInjected:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_1
    :try_start_2
    const-string v2, "Edge.InjectorReflection"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    :cond_1
    :goto_2
    :try_start_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    :cond_2
    monitor-exit p0

    return-void

    :goto_3
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    :cond_3
    throw v0

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public inject(Landroid/view/MotionEvent;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mIsInjected:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mDownEvent:Landroid/view/MotionEvent;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->forceInject(Landroid/view/MotionEvent;)V

    :cond_0
    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->forceInject(Landroid/view/MotionEvent;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setDownEvent(Landroid/view/MotionEvent;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setDownEvent :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.InjectorReflection"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mIsInjected:Z

    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mDownEvent:Landroid/view/MotionEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mDownX:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/InjectorReflection;->mDownY:I

    return-void
.end method
