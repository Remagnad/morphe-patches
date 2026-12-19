.class public final Lm7/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li7/d;


# instance fields
.field public final a:Landroid/os/Handler;

.field public b:Z

.field public c:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lm7/i;->a:Landroid/os/Handler;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lm7/i;->b:Z

    iput-boolean v0, p0, Lm7/i;->c:Z

    return-void
.end method
