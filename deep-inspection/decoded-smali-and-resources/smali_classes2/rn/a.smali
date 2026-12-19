.class public final Lrn/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lnn/q;


# instance fields
.field public final a:Lnn/k;


# direct methods
.method public constructor <init>(Lqh/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrn/a;->a:Lnn/k;

    return-void
.end method


# virtual methods
.method public final a(Lrn/g;)Lnn/a0;
    .locals 16

    move-object/from16 v0, p1

    iget-object v1, v0, Lrn/g;->f:Lnn/y;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lw8/h;

    invoke-direct {v2, v1}, Lw8/h;-><init>(Lnn/y;)V

    const-string v3, "Content-Type"

    const-wide/16 v4, -0x1

    const-string v6, "Content-Length"

    iget-object v7, v1, Lnn/y;->d:Landroidx/activity/result/j;

    if-eqz v7, :cond_2

    iget-object v8, v7, Landroidx/activity/result/j;->i:Ljava/lang/Object;

    check-cast v8, Lnn/r;

    if-eqz v8, :cond_0

    iget-object v9, v2, Lw8/h;->j:Ljava/lang/Object;

    check-cast v9, Lc4/c;

    iget-object v8, v8, Lnn/r;->a:Ljava/lang/String;

    invoke-virtual {v9, v3, v8}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget v7, v7, Landroidx/activity/result/j;->e:I

    int-to-long v7, v7

    cmp-long v9, v7, v4

    const-string v10, "Transfer-Encoding"

    if-eqz v9, :cond_1

    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v2, Lw8/h;->j:Ljava/lang/Object;

    check-cast v8, Lc4/c;

    invoke-virtual {v8, v6, v7}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Lw8/h;->h(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v7, v2, Lw8/h;->j:Ljava/lang/Object;

    check-cast v7, Lc4/c;

    const-string v8, "chunked"

    invoke-virtual {v7, v10, v8}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Lw8/h;->h(Ljava/lang/String;)V

    :cond_2
    :goto_0
    const-string v7, "Host"

    invoke-virtual {v1, v7}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    iget-object v10, v1, Lnn/y;->a:Lnn/p;

    if-nez v8, :cond_3

    invoke-static {v10, v9}, Lon/c;->l(Lnn/p;Z)Ljava/lang/String;

    move-result-object v8

    iget-object v11, v2, Lw8/h;->j:Ljava/lang/Object;

    check-cast v11, Lc4/c;

    invoke-virtual {v11, v7, v8}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string v7, "Connection"

    invoke-virtual {v1, v7}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_4

    iget-object v8, v2, Lw8/h;->j:Ljava/lang/Object;

    check-cast v8, Lc4/c;

    const-string v11, "Keep-Alive"

    invoke-virtual {v8, v7, v11}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const-string v7, "Accept-Encoding"

    invoke-virtual {v1, v7}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v11, "gzip"

    if-nez v8, :cond_5

    const-string v8, "Range"

    invoke-virtual {v1, v8}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_5

    iget-object v8, v2, Lw8/h;->j:Ljava/lang/Object;

    check-cast v8, Lc4/c;

    invoke-virtual {v8, v7, v11}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x1

    move-object/from16 v8, p0

    goto :goto_1

    :cond_5
    move-object/from16 v8, p0

    move v7, v9

    :goto_1
    iget-object v8, v8, Lrn/a;->a:Lnn/k;

    move-object v12, v8

    check-cast v12, Lqh/a;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_8

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v14

    :goto_2
    if-ge v9, v14, :cond_7

    if-lez v9, :cond_6

    const-string v15, "; "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lnn/j;

    iget-object v4, v15, Lnn/j;->a:Ljava/lang/String;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x3d

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v4, v15, Lnn/j;->b:Ljava/lang/String;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    const-wide/16 v4, -0x1

    goto :goto_2

    :cond_7
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v2, Lw8/h;->j:Ljava/lang/Object;

    check-cast v5, Lc4/c;

    const-string v9, "Cookie"

    invoke-virtual {v5, v9, v4}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    const-string v4, "User-Agent"

    invoke-virtual {v1, v4}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_9

    iget-object v5, v2, Lw8/h;->j:Ljava/lang/Object;

    check-cast v5, Lc4/c;

    const-string v9, "okhttp/3.12.6"

    invoke-virtual {v5, v4, v9}, Lc4/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    invoke-virtual {v2}, Lw8/h;->a()Lnn/y;

    move-result-object v2

    iget-object v4, v0, Lrn/g;->d:Lqn/b;

    iget-object v5, v0, Lrn/g;->b:Lqn/e;

    iget-object v9, v0, Lrn/g;->c:Lrn/d;

    invoke-virtual {v0, v2, v5, v9, v4}, Lrn/g;->a(Lnn/y;Lqn/e;Lrn/d;Lqn/b;)Lnn/a0;

    move-result-object v0

    iget-object v2, v0, Lnn/a0;->l:Lnn/o;

    invoke-static {v8, v10, v2}, Lrn/f;->d(Lnn/k;Lnn/p;Lnn/o;)V

    new-instance v2, Lnn/z;

    invoke-direct {v2, v0}, Lnn/z;-><init>(Lnn/a0;)V

    iput-object v1, v2, Lnn/z;->a:Lnn/y;

    if-eqz v7, :cond_a

    const-string v1, "Content-Encoding"

    invoke-virtual {v0, v1}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-static {v0}, Lrn/f;->b(Lnn/a0;)Z

    move-result v4

    if-eqz v4, :cond_a

    new-instance v4, Lxn/k;

    iget-object v5, v0, Lnn/a0;->m:Lnn/c0;

    check-cast v5, Lnn/b0;

    iget-object v5, v5, Lnn/b0;->i:Lxn/h;

    invoke-direct {v4, v5}, Lxn/k;-><init>(Lxn/v;)V

    iget-object v5, v0, Lnn/a0;->l:Lnn/o;

    invoke-virtual {v5}, Lnn/o;->e()Lc4/c;

    move-result-object v5

    invoke-virtual {v5, v1}, Lc4/c;->c(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Lc4/c;->c(Ljava/lang/String;)V

    iget-object v1, v5, Lc4/c;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v5, Lc4/c;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, Lc4/c;-><init>(I)V

    iget-object v6, v5, Lc4/c;->a:Ljava/util/ArrayList;

    invoke-static {v6, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    iput-object v5, v2, Lnn/z;->f:Lc4/c;

    invoke-virtual {v0, v3}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lnn/b0;

    sget-object v3, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance v3, Lxn/q;

    invoke-direct {v3, v4}, Lxn/q;-><init>(Lxn/v;)V

    const-wide/16 v4, -0x1

    invoke-direct {v1, v0, v4, v5, v3}, Lnn/b0;-><init>(Ljava/lang/String;JLxn/q;)V

    iput-object v1, v2, Lnn/z;->g:Lnn/c0;

    :cond_a
    invoke-virtual {v2}, Lnn/z;->a()Lnn/a0;

    move-result-object v0

    return-object v0
.end method
