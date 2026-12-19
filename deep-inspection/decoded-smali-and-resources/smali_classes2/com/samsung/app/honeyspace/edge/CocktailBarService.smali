.class public Lcom/samsung/app/honeyspace/edge/CocktailBarService;
.super Lcom/samsung/android/app/SemUiSupportService;
.source "SourceFile"


# static fields
.field public static final p:Z


# instance fields
.field public e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

.field public final h:Landroid/os/Binder;

.field public i:Lai/c;

.field public j:Lai/c;

.field public k:Lai/c;

.field public l:Lai/c;

.field public m:Lf/l;

.field public n:Z

.field public o:Lyk/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->p:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/samsung/android/app/SemUiSupportService;-><init>()V

    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->h:Landroid/os/Binder;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->n:Z

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 2

    :try_start_0
    sget-object v0, Lzn/a;->q:Lbk/b;

    if-nez v0, :cond_0

    new-instance v0, Lbk/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbk/b;-><init>(I)V

    sput-object v0, Lzn/a;->q:Lbk/b;

    :cond_0
    sget-object v0, Lzn/a;->q:Lbk/b;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->h:Landroid/os/Binder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, p0, v1, p1}, Lbk/b;->e(Landroid/os/Binder;IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "cant set to foreground"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Edge.CocktailBarService"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public final createLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 3

    const-string v0, "Edge.CocktailBarService"

    const-string v1, "createLayoutParams"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lzn/a;->D()Lfk/a;

    move-result-object v1

    iget v1, v1, Lfk/a;->e:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v1

    invoke-virtual {v1, v0}, Lhk/f;->c(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lhi/a;->B(Landroid/content/Context;Ljava/lang/String;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    return-object p0
.end method

.method public final dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    sget-boolean v0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->p:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dispatchGenericMotionEvent="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.CocktailBarService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-super {p0, p1}, Lcom/samsung/android/app/SemUiSupportService;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    sget-boolean v0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->p:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dispatchKeyEvent="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.CocktailBarService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-super {p0, p1}, Lcom/samsung/android/app/SemUiSupportService;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    sget-boolean v0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->p:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dispatchTouchEvent="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.CocktailBarService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->n:Z

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    if-nez v0, :cond_2

    invoke-super {p0, p1}, Lcom/samsung/android/app/SemUiSupportService;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_2
    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->n:Z

    const/4 v1, 0x1

    if-nez v0, :cond_3

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->n:Z

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->setAction(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->dispatchTouchToChildContainer(Landroid/view/MotionEvent;)Z

    :cond_3
    return v1

    :cond_4
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->dispatchTouchToChildContainer(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->dump(Ljava/io/PrintWriter;)V

    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/samsung/android/app/SemUiSupportService;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/samsung/android/app/SemUiSupportService;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->callOnConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_1
    return-void
.end method

.method public final onCreate()V
    .locals 12

    sget-boolean v0, Lxj/a;->h:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void

    :cond_0
    invoke-static {p0}, Lhi/a;->o0(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "Edge.CocktailBarService"

    if-nez v0, :cond_1

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "onCreate : current is not runnable user"

    invoke-static {p0, v1, v0}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v0, "onCreate"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0}, Lcom/samsung/android/app/SemUiSupportService;->onCreate()V

    sget-boolean v0, Lxj/a;->x:Z

    if-eqz v0, :cond_2

    new-instance v0, Lhk/b0;

    invoke-virtual {p0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Lhk/b0;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0}, Lhk/b0;->b()V

    invoke-virtual {v0}, Lhk/b0;->a()V

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lzn/a;->D()Lfk/a;

    move-result-object v2

    iget v2, v2, Lfk/a;->e:I

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f140233

    invoke-virtual {v0, v2}, Landroid/content/Context;->setTheme(I)V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "cocktailbar_shared_prefs"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "setting_migrated"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    goto/16 :goto_4

    :cond_3
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->o:Lyk/b;

    if-nez v2, :cond_4

    new-instance v2, Lyk/b;

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Lyk/b;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->o:Lyk/b;

    new-instance v5, Ln0/f;

    const/16 v6, 0xc

    invoke-direct {v5, v6, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object v5, v2, Lyk/b;->b:Ln0/f;

    :cond_4
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->o:Lyk/b;

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Lyk/b;->j:Landroid/net/Uri;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    const/4 v6, -0x1

    if-eqz v2, :cond_5

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0

    :cond_5
    if-eqz v2, :cond_6

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_6
    move v7, v6

    :goto_1
    if-ne v7, v6, :cond_7

    goto :goto_3

    :cond_7
    if-ne v7, v3, :cond_8

    move v2, v3

    goto :goto_2

    :cond_8
    move v2, v4

    :goto_2
    invoke-static {v5, v2}, Lk9/c;->G0(Landroid/content/Context;Z)V

    :goto_3
    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->o:Lyk/b;

    sget-object v5, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v6, v4, [Ljava/lang/Void;

    invoke-virtual {v2, v5, v6}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/j;->m(Landroid/content/Context;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_4
    new-instance v2, Lf/l;

    invoke-direct {v2, p0}, Lf/l;-><init>(Lcom/samsung/app/honeyspace/edge/CocktailBarService;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->m:Lf/l;

    invoke-static {v0}, Lk9/c;->k0(Landroid/content/Context;)V

    invoke-static {v0}, Lk9/c;->j0(Landroid/content/Context;)V

    invoke-static {v0}, Lhk/p;->a(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lzn/a;->M(Landroid/content/Context;)Z

    move-result v2

    invoke-static {v2}, Lhk/j;->r(Z)V

    new-instance v2, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-direct {v2, v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lk9/a;->r0(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v2

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "onCreate : setServiceForeGround true"

    invoke-static {v5, v1, v2}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->a(Z)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setWindow(Landroid/view/Window;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->callOnCreate()V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->i:Lai/c;

    if-eqz v1, :cond_9

    goto :goto_5

    :cond_9
    new-instance v1, Lai/c;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-direct {v1, p0, v2, v4}, Lai/c;-><init>(Lcom/samsung/app/honeyspace/edge/CocktailBarService;Landroid/os/Handler;I)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->i:Lai/c;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "edge_enable"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->i:Lai/c;

    invoke-virtual {v1, v2, v4, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :goto_5
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->j:Lai/c;

    if-eqz v1, :cond_a

    goto :goto_6

    :cond_a
    new-instance v1, Lai/c;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-direct {v1, p0, v2, v3}, Lai/c;-><init>(Lcom/samsung/app/honeyspace/edge/CocktailBarService;Landroid/os/Handler;I)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->j:Lai/c;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "easy_mode_switch"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->j:Lai/c;

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :goto_6
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->k:Lai/c;

    if-eqz v1, :cond_b

    goto :goto_7

    :cond_b
    new-instance v1, Lai/c;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getHandler()Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x2

    invoke-direct {v1, p0, v2, v3}, Lai/c;-><init>(Lcom/samsung/app/honeyspace/edge/CocktailBarService;Landroid/os/Handler;I)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->k:Lai/c;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "new_dex"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->k:Lai/c;

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :goto_7
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->l:Lai/c;

    if-eqz v1, :cond_c

    goto :goto_8

    :cond_c
    new-instance v1, Lai/c;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getHandler()Landroid/os/Handler;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v1, p0, v2, v3}, Lai/c;-><init>(Lcom/samsung/app/honeyspace/edge/CocktailBarService;Landroid/os/Handler;I)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->l:Lai/c;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "shopdemo"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->l:Lai/c;

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :goto_8
    invoke-static {}, Lhk/j;->n()V

    invoke-static {}, Lhk/j;->o()V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lzn/a;->L(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v0, v1}, Lhk/j;->s(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Luh/a;->W(Landroid/content/Context;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 4

    sget-boolean v0, Lxj/a;->h:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->o:Lyk/b;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->o:Lyk/b;

    invoke-virtual {v0}, Lyk/b;->a()V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->o:Lyk/b;

    :cond_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->m:Lf/l;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->m:Lf/l;

    :cond_2
    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Edge.CocktailBarService"

    const-string v3, "onDestroy : setServiceForeGround false"

    invoke-static {v1, v0, v3}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->a(Z)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->callOnDestroy()V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lk9/a;->r0(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    :cond_3
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->i:Lai/c;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->i:Lai/c;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->i:Lai/c;

    :cond_4
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->j:Lai/c;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->j:Lai/c;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->j:Lai/c;

    :cond_5
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->k:Lai/c;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->k:Lai/c;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->k:Lai/c;

    :cond_6
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->l:Lai/c;

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->l:Lai/c;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->l:Lai/c;

    :cond_7
    invoke-static {p0}, Lwk/a;->b(Landroid/content/Context;)Lwk/e;

    move-result-object v0

    invoke-virtual {v0}, Lwk/e;->b()V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ltm/a;->M(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v1

    invoke-static {v1, v0}, Ltm/a;->p0(Landroid/os/Bundle;Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lwk/a;->c(Landroid/content/Context;)Lwk/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lwk/a;->g()V

    invoke-super {p0}, Lcom/samsung/android/app/SemUiSupportService;->onDestroy()V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .locals 5

    sget-boolean v0, Lxj/a;->h:Z

    const/4 v1, 0x2

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return v1

    :cond_0
    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onStartCommand: intent="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ",flags="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",starId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Edge.CocktailBarService"

    invoke-static {v2, v0, v3}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/j;->k(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->a(Z)V

    invoke-virtual {p0, v3}, Landroid/app/Service;->stopForeground(Z)V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return v1

    :cond_1
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    if-nez v1, :cond_2

    new-instance v1, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v2

    invoke-virtual {v2}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lk9/a;->r0(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    :cond_2
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setWindow(Landroid/view/Window;)V

    :cond_3
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isMainWindowCreated()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-super {p0, p1, p2, p3}, Lcom/samsung/android/app/SemUiSupportService;->onStartCommand(Landroid/content/Intent;II)I

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object p1

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "onStartCommand : setServiceForeGround true"

    invoke-static {p2, v0, p1}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->a(Z)V

    :cond_4
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->callOnStartCommand()I

    move-result p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0, v3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->setMainWindowCreated(Z)V

    return p1
.end method

.method public final onTrimMemory(I)V
    .locals 1

    invoke-super {p0, p1}, Lcom/samsung/android/app/SemUiSupportService;->onTrimMemory(I)V

    const/16 v0, 0xf

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->e:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {p0}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->onTrimMemory(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method
