.class public final Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;
.super Landroid/app/Service;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Ldagger/hilt/internal/GeneratedComponentManagerHolder;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# instance fields
.field public appLauncher:Lgi/a;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public volatile e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

.field public final h:Ljava/lang/Object;

.field public i:Z

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->h:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->i:Z

    const-string v0, "AppsEdge.AppLauncherService"

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->i:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->i:Z

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbi/a;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;

    check-cast v0, Lgl/r;

    iget-object v0, v0, Lgl/r;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->Q1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgi/a;

    iput-object v0, v1, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->appLauncher:Lgi/a;

    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public final componentManager()Ldagger/hilt/internal/GeneratedComponentManager;
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v1, :cond_0

    new-instance v1, Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;-><init>(Landroid/app/Service;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    return-object p0
.end method

.method public final generatedComponent()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v1, :cond_0

    new-instance v1, Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;-><init>(Landroid/app/Service;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-virtual {p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final bridge synthetic onCreate()V
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->a()V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .locals 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onStartCommand() intent = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x23ae8e94

    const-string v3, "appLauncher"

    const/4 v4, 0x0

    if-eq v1, v2, :cond_d

    const v2, -0xb84c5d0

    if-eq v1, v2, :cond_0

    goto/16 :goto_4

    :cond_0
    const-string v1, "com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_MULTI_ITEM"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_4

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->appLauncher:Lgi/a;

    if-eqz v0, :cond_c

    iget-object v1, v0, Lgi/a;->i:Lmi/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "context"

    iget-object v3, v0, Lgi/a;->e:Landroid/content/Context;

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v1, Lmi/e;->a:Lmi/a;

    if-nez v2, :cond_2

    new-instance v2, Lmi/a;

    invoke-direct {v2, v3}, Lmi/a;-><init>(Landroid/content/Context;)V

    iput-object v2, v1, Lmi/e;->a:Lmi/a;

    :cond_2
    iget-object v1, v1, Lmi/e;->a:Lmi/a;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v5, v3, v6

    iget-object v5, v1, Lmi/a;->i:Ljava/lang/Object;

    if-eqz v5, :cond_b

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v7, v1, Lmi/a;->e:Landroid/content/Context;

    aput-object v7, v4, v6

    const-string v7, "supportsMultiWindow"

    invoke-virtual {v1, v5, v7, v3, v4}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    move v1, v6

    goto :goto_0

    :cond_3
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :goto_0
    if-nez v1, :cond_4

    const-string v1, "multi window is not support"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_4
    const-string v1, "activity_launch_multi"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_5

    goto :goto_1

    :cond_5
    move v2, v6

    :cond_6
    :goto_1
    if-eqz v2, :cond_7

    const-string v1, "info is not valid"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_7
    const-string v2, "isRecentItem"

    invoke-virtual {p1, v2, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    iget-object v3, v0, Lgi/a;->h:Lli/b;

    if-eqz v2, :cond_a

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "info"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v2, :cond_8

    invoke-virtual {v3, v1}, Lli/b;->a(Ljava/lang/String;)Landroid/os/Message;

    move-result-object v2

    goto :goto_3

    :cond_8
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v3

    sget-boolean v4, Lki/c;->a:Z

    invoke-static {}, Lki/b;->c()Z

    move-result v4

    if-eqz v4, :cond_9

    const/4 v4, 0x6

    goto :goto_2

    :cond_9
    const/4 v4, 0x4

    :goto_2
    iput v4, v3, Landroid/os/Message;->what:I

    const-string v4, "leftTopTaskId"

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v7, "rightBottomTaskId"

    invoke-virtual {v2, v7, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    const-string v8, "cellTaskId"

    invoke-virtual {v2, v8, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    const-string v9, "appsStackedVertically"

    invoke-virtual {v2, v9, v6}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v9, "cellPosition"

    invoke-virtual {v2, v9, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-string v9, "dividerRatio"

    const/high16 v10, -0x40800000    # -1.0f

    invoke-virtual {v2, v9, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v9

    const-string v11, "cellDividerRatio"

    invoke-virtual {v2, v11, v10}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v2

    new-instance v10, Lli/d;

    invoke-direct {v10}, Lli/d;-><init>()V

    iput v4, v10, Lli/d;->c:I

    iput v7, v10, Lli/d;->d:I

    iput v8, v10, Lli/d;->e:I

    iput-boolean v6, v10, Lli/d;->j:Z

    iput v5, v10, Lli/d;->f:I

    iput v9, v10, Lli/d;->a:F

    iput v2, v10, Lli/d;->b:F

    invoke-virtual {v10}, Lli/d;->a()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    move-object v2, v3

    goto :goto_3

    :cond_a
    invoke-virtual {v3, v1}, Lli/b;->a(Ljava/lang/String;)Landroid/os/Message;

    move-result-object v2

    :goto_3
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lie/c0;

    const/4 v5, 0x2

    invoke-direct {v4, v5, v0, v2}, Lie/c0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget v2, v2, Landroid/os/Message;->arg1:I

    int-to-long v5, v2

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startMultiItem() info="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lgi/a;->l:Lgi/l;

    iget-object v0, v0, Lgi/a;->o:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_b
    const-string p0, "instance"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_c
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_d
    const-string v1, "com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_COMPONENT_ITEM"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppLauncherService;->appLauncher:Lgi/a;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1}, Lgi/a;->f(Landroid/content/Intent;)V

    goto :goto_4

    :cond_e
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_f
    :goto_4
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p0

    return p0
.end method
