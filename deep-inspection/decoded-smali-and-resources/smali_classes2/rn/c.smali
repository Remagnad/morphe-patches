.class public final Lrn/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lnn/q;


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lrn/c;->a:Z

    return-void
.end method


# virtual methods
.method public final a(Lrn/g;)Lnn/a0;
    .locals 10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p1, Lrn/g;->h:Lqh/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p1, Lrn/g;->c:Lrn/d;

    iget-object v3, p1, Lrn/g;->f:Lnn/y;

    invoke-interface {v2, v3}, Lrn/d;->f(Lnn/y;)V

    iget-object v4, v3, Lnn/y;->b:Ljava/lang/String;

    invoke-static {v4}, Lgi/k;->L(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    iget-object v6, p1, Lrn/g;->b:Lqn/e;

    const/4 v7, 0x0

    if-eqz v4, :cond_3

    iget-object v4, v3, Lnn/y;->d:Landroidx/activity/result/j;

    if-eqz v4, :cond_3

    const-string v8, "Expect"

    invoke-virtual {v3, v8}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "100-continue"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_0

    invoke-interface {v2}, Lrn/d;->e()V

    invoke-interface {v2, v9}, Lrn/d;->c(Z)Lnn/z;

    move-result-object v7

    :cond_0
    if-nez v7, :cond_1

    iget p1, v4, Landroidx/activity/result/j;->e:I

    int-to-long v8, p1

    new-instance p1, Lrn/b;

    invoke-interface {v2, v3, v8, v9}, Lrn/d;->d(Lnn/y;J)Lxn/u;

    move-result-object v8

    invoke-direct {p1, v8}, Lrn/b;-><init>(Lxn/u;)V

    sget-object v8, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance v8, Lxn/p;

    invoke-direct {v8, p1}, Lxn/p;-><init>(Lxn/u;)V

    iget-object p1, v4, Landroidx/activity/result/j;->j:Ljava/lang/Object;

    check-cast p1, [B

    iget v9, v4, Landroidx/activity/result/j;->h:I

    iget v4, v4, Landroidx/activity/result/j;->e:I

    invoke-virtual {v8, p1, v9, v4}, Lxn/p;->U([BII)Lxn/g;

    invoke-virtual {v8}, Lxn/p;->close()V

    goto :goto_1

    :cond_1
    iget-object p1, p1, Lrn/g;->d:Lqn/b;

    iget-object p1, p1, Lqn/b;->h:Ltn/u;

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move v9, v5

    :goto_0
    if-nez v9, :cond_3

    invoke-virtual {v6}, Lqn/e;->f()V

    :cond_3
    :goto_1
    invoke-interface {v2}, Lrn/d;->a()V

    if-nez v7, :cond_4

    invoke-interface {v2, v5}, Lrn/d;->c(Z)Lnn/z;

    move-result-object v7

    :cond_4
    iput-object v3, v7, Lnn/z;->a:Lnn/y;

    invoke-virtual {v6}, Lqn/e;->b()Lqn/b;

    move-result-object p1

    iget-object p1, p1, Lqn/b;->f:Lnn/n;

    iput-object p1, v7, Lnn/z;->e:Lnn/n;

    iput-wide v0, v7, Lnn/z;->k:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iput-wide v8, v7, Lnn/z;->l:J

    invoke-virtual {v7}, Lnn/z;->a()Lnn/a0;

    move-result-object p1

    const/16 v4, 0x64

    iget v7, p1, Lnn/a0;->i:I

    if-ne v7, v4, :cond_5

    invoke-interface {v2, v5}, Lrn/d;->c(Z)Lnn/z;

    move-result-object p1

    iput-object v3, p1, Lnn/z;->a:Lnn/y;

    invoke-virtual {v6}, Lqn/e;->b()Lqn/b;

    move-result-object v3

    iget-object v3, v3, Lqn/b;->f:Lnn/n;

    iput-object v3, p1, Lnn/z;->e:Lnn/n;

    iput-wide v0, p1, Lnn/z;->k:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lnn/z;->l:J

    invoke-virtual {p1}, Lnn/z;->a()Lnn/a0;

    move-result-object p1

    iget v7, p1, Lnn/a0;->i:I

    :cond_5
    iget-boolean p0, p0, Lrn/c;->a:Z

    if-eqz p0, :cond_6

    const/16 p0, 0x65

    if-ne v7, p0, :cond_6

    new-instance p0, Lnn/z;

    invoke-direct {p0, p1}, Lnn/z;-><init>(Lnn/a0;)V

    sget-object p1, Lon/c;->c:Lnn/b0;

    iput-object p1, p0, Lnn/z;->g:Lnn/c0;

    invoke-virtual {p0}, Lnn/z;->a()Lnn/a0;

    move-result-object p0

    goto :goto_2

    :cond_6
    new-instance p0, Lnn/z;

    invoke-direct {p0, p1}, Lnn/z;-><init>(Lnn/a0;)V

    invoke-interface {v2, p1}, Lrn/d;->b(Lnn/a0;)Lnn/b0;

    move-result-object p1

    iput-object p1, p0, Lnn/z;->g:Lnn/c0;

    invoke-virtual {p0}, Lnn/z;->a()Lnn/a0;

    move-result-object p0

    :goto_2
    iget-object p1, p0, Lnn/a0;->e:Lnn/y;

    const-string v0, "Connection"

    invoke-virtual {p1, v0}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "close"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    invoke-virtual {p0, v0}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    :cond_7
    invoke-virtual {v6}, Lqn/e;->f()V

    :cond_8
    const/16 p1, 0xcc

    if-eq v7, p1, :cond_9

    const/16 p1, 0xcd

    if-ne v7, p1, :cond_a

    :cond_9
    iget-object p1, p0, Lnn/a0;->m:Lnn/c0;

    move-object v0, p1

    check-cast v0, Lnn/b0;

    iget-wide v0, v0, Lnn/b0;->h:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_b

    :cond_a
    return-object p0

    :cond_b
    new-instance p0, Ljava/net/ProtocolException;

    const-string v0, "HTTP "

    const-string v1, " had non-zero Content-Length: "

    invoke-static {v0, v7, v1}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    check-cast p1, Lnn/b0;

    iget-wide v1, p1, Lnn/b0;->h:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
