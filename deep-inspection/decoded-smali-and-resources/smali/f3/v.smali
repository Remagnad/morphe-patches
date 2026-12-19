.class public final synthetic Lf3/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lf3/x;


# direct methods
.method public synthetic constructor <init>(Lf3/x;I)V
    .locals 0

    iput p2, p0, Lf3/v;->e:I

    iput-object p1, p0, Lf3/v;->h:Lf3/x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    const/4 v0, 0x0

    const-string v1, "observer"

    iget v2, p0, Lf3/v;->e:I

    iget-object p0, p0, Lf3/v;->h:Lf3/x;

    const-string v3, "this$0"

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object v2, p0, Lf3/x;->g:Lf3/q;

    if-eqz v2, :cond_1

    iget-object v3, p0, Lf3/x;->h:Lf3/w;

    iget-object v4, p0, Lf3/x;->a:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Lf3/q;->E(Lf3/o;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lf3/x;->e:I

    iget-object v2, p0, Lf3/x;->b:Lf3/u;

    iget-object p0, p0, Lf3/x;->f:Lf3/s;

    if-eqz p0, :cond_0

    invoke-virtual {v2, p0}, Lf3/u;->a(Lf3/s;)V

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    const-string v0, "ROOM"

    const-string v1, "Cannot register multi-instance invalidation callback"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void

    :goto_1
    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lf3/x;->f:Lf3/s;

    if-eqz v2, :cond_2

    iget-object p0, p0, Lf3/x;->b:Lf3/u;

    invoke-virtual {p0, v2}, Lf3/u;->c(Lf3/s;)V

    return-void

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
