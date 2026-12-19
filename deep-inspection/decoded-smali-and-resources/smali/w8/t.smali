.class public final Lw8/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lw8/x;


# direct methods
.method public synthetic constructor <init>(Lw8/x;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, Lw8/t;->a:I

    iput-object p1, p0, Lw8/t;->c:Lw8/x;

    iput-object p2, p0, Lw8/t;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lmm/n;
    .locals 5

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lw8/t;->a:I

    iget-object v2, p0, Lw8/t;->b:Ljava/lang/String;

    const/4 v3, 0x1

    iget-object p0, p0, Lw8/t;->c:Lw8/x;

    packed-switch v1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    iget-object v1, p0, Lw8/x;->j:Lw8/p;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v4

    if-nez v2, :cond_0

    invoke-interface {v4, v3}, Lk3/g;->L(I)V

    goto :goto_0

    :cond_0
    invoke-interface {v4, v3, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_0
    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v4}, Lk3/j;->l()I

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v4}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v4}, Lk/d;->h(Lk3/j;)V

    throw v0

    :pswitch_1
    iget-object v1, p0, Lw8/x;->h:Lw8/p;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v4

    if-nez v2, :cond_1

    invoke-interface {v4, v3}, Lk3/g;->L(I)V

    goto :goto_1

    :cond_1
    invoke-interface {v4, v3, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_1
    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->c()V

    :try_start_1
    invoke-interface {v4}, Lk3/j;->l()I

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v4}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_1
    move-exception v0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v4}, Lk/d;->h(Lk3/j;)V

    throw v0

    :goto_2
    iget-object v1, p0, Lw8/x;->l:Lw8/p;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v4

    if-nez v2, :cond_2

    invoke-interface {v4, v3}, Lk3/g;->L(I)V

    goto :goto_3

    :cond_2
    invoke-interface {v4, v3, v2}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_3
    iget-object p0, p0, Lw8/x;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->c()V

    :try_start_2
    invoke-interface {v4}, Lk3/j;->l()I

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v4}, Lk/d;->h(Lk3/j;)V

    return-object v0

    :catchall_2
    move-exception v0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v4}, Lk/d;->h(Lk3/j;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic call()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lw8/t;->a:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lw8/t;->a()Lmm/n;

    return-object v1

    :pswitch_1
    invoke-virtual {p0}, Lw8/t;->a()Lmm/n;

    return-object v1

    :goto_0
    invoke-virtual {p0}, Lw8/t;->a()Lmm/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
