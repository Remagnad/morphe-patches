.class public final Lui/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lui/i;

.field public final synthetic c:Lui/h;


# direct methods
.method public synthetic constructor <init>(Lui/h;Lui/i;I)V
    .locals 0

    iput p3, p0, Lui/g;->a:I

    iput-object p1, p0, Lui/g;->c:Lui/h;

    iput-object p2, p0, Lui/g;->b:Lui/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lui/g;->a:I

    iget-object v1, p0, Lui/g;->b:Lui/i;

    iget-object p0, p0, Lui/g;->c:Lui/h;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lui/h;->a:Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_0
    iget-object p0, p0, Lui/h;->b:Lw8/e;

    invoke-virtual {p0}, Lk/d;->c()Lk3/j;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p0, v2, v1}, Lw8/e;->i(Lk3/j;Ljava/lang/Object;)V

    invoke-interface {v2}, Lk3/j;->V()J

    move-result-wide v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0, v2}, Lk/d;->h(Lk3/j;)V

    invoke-virtual {v0}, Lf3/d0;->p()V

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v0}, Lf3/d0;->l()V

    return-object p0

    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {p0, v2}, Lk/d;->h(Lk3/j;)V

    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    invoke-virtual {v0}, Lf3/d0;->l()V

    throw p0

    :goto_0
    iget-object v0, p0, Lui/h;->a:Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_4
    iget-object p0, p0, Lui/h;->c:Lfe/e;

    invoke-virtual {p0, v1}, Lf3/m;->j(Ljava/lang/Object;)I

    invoke-virtual {v0}, Lf3/d0;->p()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-virtual {v0}, Lf3/d0;->l()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_2
    move-exception p0

    invoke-virtual {v0}, Lf3/d0;->l()V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
