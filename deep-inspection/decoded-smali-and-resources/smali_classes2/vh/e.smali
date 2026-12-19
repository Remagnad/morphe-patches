.class public final Lvh/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/net/Uri;

.field public final b:Ljava/util/concurrent/Executor;

.field public final c:Ln0/f;

.field public final d:Lvh/d;

.field public final synthetic e:Landroid/support/v4/media/n;


# direct methods
.method public constructor <init>(Landroid/support/v4/media/n;Landroid/net/Uri;Ljava/util/concurrent/Executor;Ln0/f;)V
    .locals 2

    iput-object p1, p0, Lvh/e;->e:Landroid/support/v4/media/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lvh/d;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, p0, v0}, Lvh/d;-><init>(Lvh/e;Landroid/os/Handler;)V

    iput-object p1, p0, Lvh/e;->d:Lvh/d;

    iput-object p2, p0, Lvh/e;->a:Landroid/net/Uri;

    iput-object p3, p0, Lvh/e;->b:Ljava/util/concurrent/Executor;

    iput-object p4, p0, Lvh/e;->c:Ln0/f;

    return-void
.end method
