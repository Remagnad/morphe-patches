.class public final Lw8/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:I

.field public final synthetic c:Lw8/o;


# direct methods
.method public constructor <init>(Lw8/o;Ljava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lw8/j;->c:Lw8/o;

    iput-object p2, p0, Lw8/j;->a:Ljava/lang/String;

    iput p3, p0, Lw8/j;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, Lw8/j;->c:Lw8/o;

    iget-object v1, v0, Lw8/o;->e:Lw8/n;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v2

    const/4 v3, 0x1

    iget-object v4, p0, Lw8/j;->a:Ljava/lang/String;

    if-nez v4, :cond_0

    invoke-interface {v2, v3}, Lk3/g;->L(I)V

    goto :goto_0

    :cond_0
    invoke-interface {v2, v3, v4}, Lk3/g;->i(ILjava/lang/String;)V

    :goto_0
    iget p0, p0, Lw8/j;->b:I

    int-to-long v3, p0

    const/4 p0, 0x2

    invoke-interface {v2, p0, v3, v4}, Lk3/g;->x(IJ)V

    iget-object p0, v0, Lw8/o;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v2}, Lk3/j;->l()I

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    throw v0
.end method
