.class public final Li1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxm/c;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lum/c;

.field public final c:Lkotlinx/coroutines/CoroutineScope;

.field public final d:Ljava/lang/Object;

.field public volatile e:Lj1/c;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lum/c;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li1/b;->a:Ljava/lang/String;

    iput-object p2, p0, Li1/b;->b:Lum/c;

    iput-object p3, p0, Li1/b;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li1/b;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;
    .locals 5

    check-cast p1, Landroid/content/Context;

    const-string v0, "thisRef"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "property"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Li1/b;->e:Lj1/c;

    if-nez p2, :cond_1

    iget-object p2, p0, Li1/b;->d:Ljava/lang/Object;

    monitor-enter p2

    :try_start_0
    iget-object v0, p0, Li1/b;->e:Lj1/c;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Li1/b;->b:Lum/c;

    const-string v1, "applicationContext"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iget-object v1, p0, Li1/b;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Li1/a;

    const/4 v3, 0x0

    invoke-direct {v2, v3, p1, p0}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const-string p1, "migrations"

    invoke-static {v0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "scope"

    invoke-static {v1, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lg1/y;

    const/4 v3, 0x1

    invoke-direct {p1, v3, v2}, Lg1/y;-><init>(ILjava/lang/Object;)V

    new-instance v2, Lqh/a;

    invoke-direct {v2}, Lqh/a;-><init>()V

    new-instance v3, Lg1/d;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lg1/d;-><init>(Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v3, Lg1/k0;

    invoke-direct {v3, p1, v0, v2, v1}, Lg1/k0;-><init>(Lg1/y;Ljava/util/List;Lqh/a;Lkotlinx/coroutines/CoroutineScope;)V

    new-instance p1, Lj1/c;

    invoke-direct {p1, v3}, Lj1/c;-><init>(Lg1/k0;)V

    iput-object p1, p0, Li1/b;->e:Lj1/c;

    :cond_0
    iget-object p0, p0, Li1/b;->e:Lj1/c;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p2

    move-object p2, p0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit p2

    throw p0

    :cond_1
    :goto_0
    return-object p2
.end method
