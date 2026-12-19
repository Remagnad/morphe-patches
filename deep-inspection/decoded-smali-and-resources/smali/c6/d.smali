.class public final Lc6/d;
.super Lc6/g;
.source "SourceFile"


# static fields
.field public static j:Lc6/d;


# instance fields
.field public g:Lb6/c;

.field public h:Ljava/lang/ref/WeakReference;

.field public i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x21

    invoke-direct {p0, p1, v0, p2, p3}, Lc6/g;-><init>(Landroid/content/Context;ILandroid/os/Handler;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final c(Lb6/c;)V
    .locals 5

    iput-object p1, p0, Lc6/d;->g:Lb6/c;

    iget-object p1, p0, Lc6/d;->h:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc6/b;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_4

    iget-object p0, p0, Lc6/d;->g:Lb6/c;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    iget-object v3, p1, Lc6/b;->k:Lq0/c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eq v0, v2, :cond_2

    const/4 v0, 0x4

    goto :goto_2

    :cond_2
    const/4 v0, 0x3

    :goto_2
    const/4 v2, 0x0

    const-string v4, "Connected"

    invoke-virtual {v3, v4, v0, v2}, Lq0/c;->d(Ljava/lang/String;IF)V

    iput-object p0, p1, Lc6/b;->o:Lb6/c;

    if-nez p0, :cond_3

    invoke-virtual {p1, v1}, Lc6/b;->h(I)V

    goto :goto_3

    :cond_3
    iget-object p0, p1, Lc6/b;->t:Landroid/view/WindowManager$LayoutParams;

    if-eqz p0, :cond_4

    invoke-virtual {p1}, Lc6/b;->f()V

    :cond_4
    :goto_3
    return-void
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    sget p1, Lb6/b;->e:I

    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string p1, "com.google.android.libraries.launcherclient.ILauncherOverlay"

    invoke-interface {p2, p1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p1

    instance-of v0, p1, Lb6/c;

    if-eqz v0, :cond_1

    check-cast p1, Lb6/c;

    goto :goto_0

    :cond_1
    new-instance p1, Lb6/a;

    invoke-direct {p1, p2}, Lb6/a;-><init>(Landroid/os/IBinder;)V

    :goto_0
    invoke-virtual {p0, p1}, Lc6/d;->c(Lb6/c;)V

    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lc6/d;->c(Lb6/c;)V

    iget-boolean p1, p0, Lc6/d;->i:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lc6/d;->g:Lb6/c;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lc6/g;->a()V

    :cond_0
    return-void
.end method
