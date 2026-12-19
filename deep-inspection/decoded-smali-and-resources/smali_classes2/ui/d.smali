.class public final Lui/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    iput p2, p0, Lui/d;->a:I

    iput-object p3, p0, Lui/d;->c:Ljava/lang/Object;

    iput p1, p0, Lui/d;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lmm/n;
    .locals 8

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lui/d;->a:I

    const/4 v2, 0x1

    iget v3, p0, Lui/d;->b:I

    iget-object p0, p0, Lui/d;->c:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    move-object v1, p0

    check-cast v1, Lui/h;

    iget-object v4, v1, Lui/h;->f:Lui/f;

    iget-object v5, v1, Lui/h;->f:Lui/f;

    invoke-virtual {v4}, Lk/d;->c()Lk3/j;

    move-result-object v4

    int-to-long v6, v3

    invoke-interface {v4, v2, v6, v7}, Lk3/g;->x(IJ)V

    iget-object v1, v1, Lui/h;->a:Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v4}, Lk3/j;->l()I

    check-cast p0, Lui/h;

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v5, v4}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v5, v4}, Lk/d;->h(Lk3/j;)V

    throw p0

    :pswitch_1
    move-object v1, p0

    check-cast v1, Lui/h;

    iget-object v4, v1, Lui/h;->e:Lui/f;

    iget-object v5, v1, Lui/h;->e:Lui/f;

    invoke-virtual {v4}, Lk/d;->c()Lk3/j;

    move-result-object v4

    int-to-long v6, v3

    invoke-interface {v4, v2, v6, v7}, Lk3/g;->x(IJ)V

    iget-object v1, v1, Lui/h;->a:Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_1
    invoke-interface {v4}, Lk3/j;->l()I

    check-cast p0, Lui/h;

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v5, v4}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v5, v4}, Lk/d;->h(Lk3/j;)V

    throw p0

    :goto_0
    move-object v1, p0

    check-cast v1, Lw8/o;

    iget-object v4, v1, Lw8/o;->d:Lw8/n;

    iget-object v5, v1, Lw8/o;->d:Lw8/n;

    invoke-virtual {v4}, Lk/d;->c()Lk3/j;

    move-result-object v4

    int-to-long v6, v3

    invoke-interface {v4, v2, v6, v7}, Lk3/g;->x(IJ)V

    iget-object v1, v1, Lw8/o;->a:Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->c()V

    :try_start_2
    invoke-interface {v4}, Lk3/j;->l()I

    check-cast p0, Lw8/o;

    iget-object p0, p0, Lw8/o;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v5, v4}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_2
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v5, v4}, Lk/d;->h(Lk3/j;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic call()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lui/d;->a:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lui/d;->a()Lmm/n;

    return-object v1

    :pswitch_1
    invoke-virtual {p0}, Lui/d;->a()Lmm/n;

    return-object v1

    :goto_0
    invoke-virtual {p0}, Lui/d;->a()Lmm/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
