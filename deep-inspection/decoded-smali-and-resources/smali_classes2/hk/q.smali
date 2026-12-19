.class public abstract Lhk/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lhk/v;

.field public static final b:Lhk/v;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lhk/v;

    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "model-loader"

    const/16 v3, 0xa

    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lhk/v;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lhk/q;->a:Lhk/v;

    new-instance v0, Lhk/v;

    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "binder-loader"

    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lhk/v;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lhk/q;->b:Lhk/v;

    return-void
.end method
