.class public final Lw8/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lw8/x;


# direct methods
.method public synthetic constructor <init>(Lw8/x;I)V
    .locals 0

    iput p2, p0, Lw8/v;->a:I

    iput-object p1, p0, Lw8/v;->b:Lw8/x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lmm/n;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lw8/v;->a:I

    iget-object p0, p0, Lw8/v;->b:Lw8/x;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v1, p0, Lw8/x;->k:Lw8/p;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v2

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v2}, Lk3/j;->l()I

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    throw v0

    :pswitch_1
    iget-object v1, p0, Lw8/x;->i:Lw8/p;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v2

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->c()V

    :try_start_1
    invoke-interface {v2}, Lk3/j;->l()I

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_1
    move-exception v0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    throw v0

    :goto_0
    iget-object v1, p0, Lw8/x;->m:Lw8/p;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v2

    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->c()V

    :try_start_2
    invoke-interface {v2}, Lk3/j;->l()I

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_2
    move-exception v0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic call()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lw8/v;->a:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lw8/v;->a()Lmm/n;

    return-object v1

    :pswitch_1
    invoke-virtual {p0}, Lw8/v;->a()Lmm/n;

    return-object v1

    :goto_0
    invoke-virtual {p0}, Lw8/v;->a()Lmm/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
