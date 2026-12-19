.class public final Lwk/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile g:Lwk/a;


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lwk/e;

.field public c:Lwk/g;

.field public d:Lwk/i;

.field public e:Lwk/j;

.field public f:Lwk/m;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwk/a;->a:Landroid/content/Context;

    const-string p1, "Edge.CocktailBarApplication"

    const-string v0, "initManager"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lwk/a;->a(I)Lwk/f;

    move-result-object p1

    check-cast p1, Lwk/e;

    iput-object p1, p0, Lwk/a;->b:Lwk/e;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lwk/a;->a(I)Lwk/f;

    move-result-object p1

    check-cast p1, Lwk/g;

    iput-object p1, p0, Lwk/a;->c:Lwk/g;

    iget-object v0, p0, Lwk/a;->b:Lwk/e;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lwk/a;->a(I)Lwk/f;

    move-result-object v1

    check-cast v1, Lwk/i;

    iput-object v0, v1, Lwk/i;->f:Lwk/e;

    iput-object p1, v1, Lwk/i;->g:Lwk/g;

    iput-object v1, p0, Lwk/a;->d:Lwk/i;

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lwk/a;->a(I)Lwk/f;

    move-result-object p1

    check-cast p1, Lwk/j;

    iput-object p1, p0, Lwk/a;->e:Lwk/j;

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lwk/a;->a(I)Lwk/f;

    move-result-object p1

    check-cast p1, Lwk/m;

    iput-object p1, p0, Lwk/a;->f:Lwk/m;

    iget-object p1, p0, Lwk/a;->b:Lwk/e;

    invoke-virtual {p1}, Lwk/e;->c()V

    iget-object p1, p0, Lwk/a;->c:Lwk/g;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lwk/a;->d:Lwk/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lwk/a;->e:Lwk/j;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lwk/a;->f:Lwk/m;

    iget-object p1, p0, Lwk/m;->e:Lwk/k;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lwk/k;

    invoke-direct {p1, p0}, Lwk/k;-><init>(Lwk/m;)V

    iput-object p1, p0, Lwk/m;->e:Lwk/k;

    iget-object p0, p0, Lwk/m;->d:Landroid/hardware/display/DisplayManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    :goto_0
    return-void
.end method

.method public static b(Landroid/content/Context;)Lwk/e;
    .locals 0

    invoke-static {p0}, Lwk/a;->c(Landroid/content/Context;)Lwk/a;

    move-result-object p0

    iget-object p0, p0, Lwk/a;->b:Lwk/e;

    return-object p0
.end method

.method public static c(Landroid/content/Context;)Lwk/a;
    .locals 2

    sget-object v0, Lwk/a;->g:Lwk/a;

    if-nez v0, :cond_1

    const-class v0, Lwk/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lwk/a;->g:Lwk/a;

    if-nez v1, :cond_0

    new-instance v1, Lwk/a;

    invoke-direct {v1, p0}, Lwk/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lwk/a;->g:Lwk/a;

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
    sget-object p0, Lwk/a;->g:Lwk/a;

    return-object p0
.end method

.method public static d(Landroid/content/Context;)Lwk/g;
    .locals 0

    invoke-static {p0}, Lwk/a;->c(Landroid/content/Context;)Lwk/a;

    move-result-object p0

    iget-object p0, p0, Lwk/a;->c:Lwk/g;

    return-object p0
.end method

.method public static e(Landroid/content/Context;)Lwk/i;
    .locals 0

    invoke-static {p0}, Lwk/a;->c(Landroid/content/Context;)Lwk/a;

    move-result-object p0

    iget-object p0, p0, Lwk/a;->d:Lwk/i;

    return-object p0
.end method

.method public static f(Landroid/content/Context;)Lwk/j;
    .locals 0

    invoke-static {p0}, Lwk/a;->c(Landroid/content/Context;)Lwk/a;

    move-result-object p0

    iget-object p0, p0, Lwk/a;->e:Lwk/j;

    return-object p0
.end method

.method public static g()V
    .locals 2

    const-class v0, Lwk/a;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-object v1, Lwk/a;->g:Lwk/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public final a(I)Lwk/f;
    .locals 1

    iget-object p0, p0, Lwk/a;->a:Landroid/content/Context;

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    new-instance p1, Lwk/g;

    invoke-direct {p1, p0}, Lwk/g;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "createManager : id is invalid. "

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p1, Lwk/m;

    invoke-direct {p1, p0}, Lwk/m;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_2
    new-instance p1, Lwk/j;

    invoke-direct {p1}, Lwk/j;-><init>()V

    goto :goto_0

    :cond_3
    new-instance p1, Lwk/i;

    invoke-direct {p1, p0}, Lwk/i;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_4
    new-instance p1, Lwk/e;

    invoke-direct {p1, p0}, Lwk/e;-><init>(Landroid/content/Context;)V

    :goto_0
    return-object p1
.end method
