.class public final Lw8/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lw8/k;->a:I

    iput-object p2, p0, Lw8/k;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lmm/n;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lw8/k;->a:I

    iget-object p0, p0, Lw8/k;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    move-object v1, p0

    check-cast v1, Lw8/o;

    iget-object v2, v1, Lw8/o;->f:Lw8/n;

    iget-object v3, v1, Lw8/o;->f:Lw8/n;

    invoke-virtual {v2}, Lk/d;->c()Lk3/j;

    move-result-object v2

    iget-object v1, v1, Lw8/o;->a:Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v2}, Lk3/j;->l()I

    check-cast p0, Lw8/o;

    iget-object p0, p0, Lw8/o;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v3, v2}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v3, v2}, Lk/d;->h(Lk3/j;)V

    throw p0

    :goto_0
    move-object v1, p0

    check-cast v1, Lui/h;

    iget-object v2, v1, Lui/h;->d:Lui/f;

    iget-object v3, v1, Lui/h;->d:Lui/f;

    invoke-virtual {v2}, Lk/d;->c()Lk3/j;

    move-result-object v2

    iget-object v1, v1, Lui/h;->a:Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_1
    invoke-interface {v2}, Lk3/j;->l()I

    check-cast p0, Lui/h;

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v3, v2}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v3, v2}, Lk/d;->h(Lk3/j;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic call()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lw8/k;->a:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lw8/k;->a()Lmm/n;

    return-object v1

    :goto_0
    invoke-virtual {p0}, Lw8/k;->a()Lmm/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
