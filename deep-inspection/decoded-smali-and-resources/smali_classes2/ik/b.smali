.class public final Lik/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Landroid/content/Context;

.field public final c:Landroid/content/res/Resources;

.field public final d:Lik/a;

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lik/b;->a:Landroid/os/Handler;

    const/4 v0, 0x0

    iput v0, p0, Lik/b;->e:I

    iput v0, p0, Lik/b;->f:I

    iput-object p1, p0, Lik/b;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Lik/b;->c:Landroid/content/res/Resources;

    new-instance p1, Lik/a;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    invoke-direct {p1, v0, v1}, Lik/a;-><init>(Ljava/util/concurrent/TimeUnit;Ljava/util/concurrent/LinkedBlockingQueue;)V

    iput-object p1, p0, Lik/b;->d:Lik/a;

    return-void
.end method


# virtual methods
.method public final a(Landroid/widget/ImageView;Lik/f;)V
    .locals 2

    new-instance v0, Lzh/a;

    invoke-direct {v0, p1, p2}, Lzh/a;-><init>(Landroid/widget/ImageView;Lik/f;)V

    invoke-static {v0}, Lzh/a;->b(Lzh/a;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lik/e;->b:Lik/e;

    invoke-virtual {v0}, Lzh/a;->h()Lik/f;

    move-result-object p2

    invoke-interface {p2}, Lik/f;->getUid()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p1, Lik/e;->a:Lik/d;

    monitor-enter v1

    :try_start_0
    iget-object p1, p1, Lik/e;->a:Lik/d;

    invoke-virtual {p1, p2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    iget-object p0, v0, Lzh/a;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lik/b;->d:Lik/a;

    invoke-virtual {p1}, Ljava/util/concurrent/ThreadPoolExecutor;->isShutdown()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lik/b;->d:Lik/a;

    new-instance p2, Landroid/support/v4/media/j;

    const/16 v1, 0xb

    invoke-direct {p2, v1, p0, v0}, Landroid/support/v4/media/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Lik/a;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method
