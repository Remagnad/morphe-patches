.class public abstract Lgk/a;
.super Landroid/os/Handler;
.source "SourceFile"


# instance fields
.field private final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-string p1, "blur"

    iput-object p1, p0, Lgk/a;->mName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    sget-boolean v0, Lxj/a;->x:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lgk/a;->mName:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0, p1}, Lgk/a;->handleMessageWithTrace(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0

    :cond_0
    invoke-virtual {p0, p1}, Lgk/a;->handleMessageWithTrace(Landroid/os/Message;)V

    :goto_0
    return-void
.end method

.method public abstract handleMessageWithTrace(Landroid/os/Message;)V
.end method
