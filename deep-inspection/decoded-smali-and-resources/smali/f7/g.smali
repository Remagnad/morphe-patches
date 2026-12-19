.class public final Lf7/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field public final synthetic a:Lf7/i;


# direct methods
.method public constructor <init>(Lf7/i;)V
    .locals 0

    iput-object p1, p0, Lf7/g;->a:Lf7/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBindingDied(Landroid/content/ComponentName;)V
    .locals 1

    new-instance p1, Landroid/support/v4/media/n;

    sget-object v0, Lf7/h;->m:Lf7/h;

    invoke-direct {p1, v0}, Landroid/support/v4/media/n;-><init>(Lf7/h;)V

    iget-object p0, p0, Lf7/g;->a:Lf7/i;

    invoke-virtual {p0, p1}, Lf7/i;->c(Landroid/support/v4/media/n;)V

    return-void
.end method

.method public final onNullBinding(Landroid/content/ComponentName;)V
    .locals 1

    new-instance p1, Landroid/support/v4/media/n;

    sget-object v0, Lf7/h;->l:Lf7/h;

    invoke-direct {p1, v0}, Landroid/support/v4/media/n;-><init>(Lf7/h;)V

    iget-object p0, p0, Lf7/g;->a:Lf7/i;

    invoke-virtual {p0, p1}, Lf7/i;->c(Landroid/support/v4/media/n;)V

    return-void
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    sget-object p1, Lf7/h;->j:Lf7/h;

    if-nez p2, :cond_0

    sget-object p1, Lf7/h;->k:Lf7/h;

    sget-object v0, Lf7/i;->e:Lj7/a;

    const-string v1, "Binder is null when onServiceConnected was called!"

    invoke-virtual {v0, v1}, Lj7/a;->c(Ljava/lang/String;)V

    :cond_0
    new-instance v0, Landroid/support/v4/media/n;

    sget v1, Le7/b;->e:I

    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    const-string v1, "com.google.android.setupcompat.ISetupCompatService"

    invoke-interface {p2, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    if-eqz v1, :cond_2

    instance-of v2, v1, Le7/c;

    if-eqz v2, :cond_2

    move-object p2, v1

    check-cast p2, Le7/c;

    goto :goto_0

    :cond_2
    new-instance v1, Le7/a;

    invoke-direct {v1, p2}, Le7/a;-><init>(Landroid/os/IBinder;)V

    move-object p2, v1

    :goto_0
    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Landroid/support/v4/media/n;-><init>(Lf7/h;Le7/c;I)V

    iget-object p0, p0, Lf7/g;->a:Lf7/i;

    invoke-virtual {p0, v0}, Lf7/i;->c(Landroid/support/v4/media/n;)V

    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    new-instance p1, Landroid/support/v4/media/n;

    sget-object v0, Lf7/h;->k:Lf7/h;

    invoke-direct {p1, v0}, Landroid/support/v4/media/n;-><init>(Lf7/h;)V

    iget-object p0, p0, Lf7/g;->a:Lf7/i;

    invoke-virtual {p0, p1}, Lf7/i;->c(Landroid/support/v4/media/n;)V

    return-void
.end method
