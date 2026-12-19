.class public final Landroidx/appcompat/widget/v4;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public b:I

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Ljava/io/Serializable;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, Landroidx/appcompat/widget/v4;->a:I

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 27
    iput-object v0, p0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    .line 28
    iput-object v0, p0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    const/4 v1, -0x1

    .line 29
    iput v1, p0, Landroidx/appcompat/widget/v4;->b:I

    .line 30
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    .line 31
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;Lh7/a;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Landroidx/appcompat/widget/v4;->a:I

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    .line 19
    iput-object p2, p0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    .line 20
    iput-object p3, p0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    .line 21
    iput-object p4, p0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    .line 22
    iput-object p5, p0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    .line 23
    iput-object p6, p0, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    .line 24
    iput-object p7, p0, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    .line 25
    iput p8, p0, Landroidx/appcompat/widget/v4;->b:I

    return-void
.end method

.method public constructor <init>(Lnn/a;Lr6/c;Lnn/x;Lqh/a;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Landroidx/appcompat/widget/v4;->a:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    .line 3
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    .line 5
    iput-object p1, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    .line 6
    iput-object p2, p0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    .line 7
    iput-object p3, p0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    .line 8
    iput-object p4, p0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    .line 9
    iget-object p2, p1, Lnn/a;->h:Ljava/net/Proxy;

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    .line 10
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    goto :goto_1

    .line 11
    :cond_0
    iget-object p2, p1, Lnn/a;->g:Ljava/net/ProxySelector;

    .line 12
    iget-object p1, p1, Lnn/a;->a:Lnn/p;

    invoke-virtual {p1}, Lnn/p;->m()Ljava/net/URI;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/net/ProxySelector;->select(Ljava/net/URI;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 13
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 14
    invoke-static {p1}, Lon/c;->m(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/net/Proxy;

    .line 15
    sget-object p2, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    aput-object p2, p1, p3

    invoke-static {p1}, Lon/c;->n([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    .line 16
    :goto_1
    iput p3, p0, Landroidx/appcompat/widget/v4;->b:I

    return-void
.end method


# virtual methods
.method public final a()Lnn/p;
    .locals 1

    iget-object v0, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Lnn/p;

    invoke-direct {v0, p0}, Lnn/p;-><init>(Landroidx/appcompat/widget/v4;)V

    return-object v0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "host == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "scheme == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b(Lnn/d0;Ljava/io/IOException;)V
    .locals 3

    iget-object v0, p1, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {v0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v0

    sget-object v1, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lnn/a;

    iget-object v1, v1, Lnn/a;->g:Ljava/net/ProxySelector;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lnn/a;

    iget-object v1, v1, Lnn/a;->g:Ljava/net/ProxySelector;

    check-cast v0, Lnn/a;

    iget-object v0, v0, Lnn/a;->a:Lnn/p;

    invoke-virtual {v0}, Lnn/p;->m()Ljava/net/URI;

    move-result-object v0

    iget-object v2, p1, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {v2}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object v2

    invoke-virtual {v1, v0, v2, p2}, Ljava/net/ProxySelector;->connectFailed(Ljava/net/URI;Ljava/net/SocketAddress;Ljava/io/IOException;)V

    :cond_0
    iget-object p0, p0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    check-cast p0, Lr6/c;

    monitor-enter p0

    :try_start_0
    iget-object p2, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p2, Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final c()V
    .locals 2

    invoke-virtual {p0}, Landroidx/appcompat/widget/v4;->d()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iget-object p0, p0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    invoke-interface {v0, p0}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public final d()Z
    .locals 0

    iget-object p0, p0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final e(Lnn/p;Ljava/lang/String;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v9, p2

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v10, 0x0

    invoke-static {v10, v2, v9}, Lon/c;->s(IILjava/lang/String;)I

    move-result v8

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v8, v2, v9}, Lon/c;->t(IILjava/lang/String;)I

    move-result v11

    sub-int v2, v11, v8

    const/4 v12, 0x2

    const/16 v13, 0x3a

    const/4 v14, -0x1

    const/4 v15, 0x1

    if-ge v2, v12, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5a

    const/16 v4, 0x7a

    const/16 v5, 0x41

    const/16 v6, 0x61

    if-lt v2, v6, :cond_1

    if-le v2, v4, :cond_2

    :cond_1
    if-lt v2, v5, :cond_8

    if-le v2, v3, :cond_2

    goto :goto_2

    :cond_2
    move v2, v8

    :goto_0
    add-int/2addr v2, v15

    if-ge v2, v11, :cond_8

    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_3

    if-le v7, v4, :cond_7

    :cond_3
    if-lt v7, v5, :cond_4

    if-le v7, v3, :cond_7

    :cond_4
    const/16 v3, 0x30

    if-lt v7, v3, :cond_5

    const/16 v3, 0x39

    if-le v7, v3, :cond_7

    :cond_5
    const/16 v3, 0x2b

    if-eq v7, v3, :cond_7

    const/16 v3, 0x2d

    if-eq v7, v3, :cond_7

    const/16 v3, 0x2e

    if-ne v7, v3, :cond_6

    goto :goto_1

    :cond_6
    if-ne v7, v13, :cond_8

    move v7, v2

    goto :goto_3

    :cond_7
    :goto_1
    const/16 v3, 0x5a

    goto :goto_0

    :cond_8
    :goto_2
    move v7, v14

    :goto_3
    if-eq v7, v14, :cond_b

    const/4 v3, 0x1

    const-string v5, "https:"

    const/4 v6, 0x0

    const/16 v16, 0x6

    move-object/from16 v2, p2

    move v4, v8

    move v15, v7

    move/from16 v7, v16

    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v2

    if-eqz v2, :cond_9

    const-string v2, "https"

    iput-object v2, v0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x6

    goto :goto_4

    :cond_9
    const/4 v3, 0x1

    const-string v5, "http:"

    const/4 v6, 0x0

    const/4 v7, 0x5

    move-object/from16 v2, p2

    move v4, v8

    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v2

    if-eqz v2, :cond_a

    const-string v2, "http"

    iput-object v2, v0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x5

    goto :goto_4

    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected URL scheme \'http\' or \'https\' but was \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v10, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    if-eqz v1, :cond_33

    iget-object v2, v1, Lnn/p;->a:Ljava/lang/String;

    iput-object v2, v0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    :goto_4
    move v2, v8

    move v3, v10

    :goto_5
    const/16 v15, 0x5c

    const/16 v7, 0x2f

    if-ge v2, v11, :cond_d

    invoke-virtual {v9, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v15, :cond_c

    if-ne v4, v7, :cond_d

    :cond_c
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_d
    const/16 v6, 0x3f

    const/16 v5, 0x23

    if-ge v3, v12, :cond_12

    if-eqz v1, :cond_12

    iget-object v2, v0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v4, v1, Lnn/p;->a:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_7

    :cond_e
    invoke-virtual/range {p1 .. p1}, Lnn/p;->h()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lnn/p;->d()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    iget-object v2, v1, Lnn/p;->d:Ljava/lang/String;

    iput-object v2, v0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    iget v2, v1, Lnn/p;->e:I

    iput v2, v0, Landroidx/appcompat/widget/v4;->b:I

    iget-object v2, v0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    iget-object v2, v0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-virtual/range {p1 .. p1}, Lnn/p;->f()Ljava/util/ArrayList;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eq v8, v11, :cond_f

    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v5, :cond_11

    :cond_f
    invoke-virtual/range {p1 .. p1}, Lnn/p;->g()Ljava/lang/String;

    move-result-object v17

    if-eqz v17, :cond_10

    const-string v18, " \"\'<>#"

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v22, 0x1

    invoke-static/range {v17 .. v22}, Lnn/p;->b(Ljava/lang/String;Ljava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnn/p;->l(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_6

    :cond_10
    const/4 v1, 0x0

    :goto_6
    iput-object v1, v0, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    :cond_11
    move v1, v10

    goto/16 :goto_11

    :cond_12
    :goto_7
    add-int/2addr v8, v3

    move v12, v8

    move/from16 v16, v10

    move/from16 v17, v16

    :goto_8
    const-string v1, "@/\\?#"

    invoke-static {v9, v12, v11, v1}, Lon/c;->i(Ljava/lang/String;IILjava/lang/String;)I

    move-result v8

    if-eq v8, v11, :cond_13

    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v1

    goto :goto_9

    :cond_13
    move v1, v14

    :goto_9
    if-eq v1, v14, :cond_18

    if-eq v1, v5, :cond_18

    if-eq v1, v7, :cond_18

    if-eq v1, v15, :cond_18

    if-eq v1, v6, :cond_18

    const/16 v2, 0x40

    if-eq v1, v2, :cond_14

    goto/16 :goto_b

    :cond_14
    const-string v4, "%40"

    if-nez v16, :cond_17

    invoke-static {v9, v12, v8, v13}, Lon/c;->h(Ljava/lang/String;IIC)I

    move-result v3

    const-string v18, " \"\':;<=>@[]^`{}|/\\?#"

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1

    move-object/from16 v1, p2

    move v2, v12

    move v12, v3

    move-object v15, v4

    move-object/from16 v4, v18

    move/from16 v5, v19

    move/from16 v6, v20

    move/from16 v7, v21

    move v14, v8

    move/from16 v8, v22

    invoke-static/range {v1 .. v8}, Lnn/p;->a(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v1

    if-eqz v17, :cond_15

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_15
    iput-object v1, v0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    if-eq v12, v14, :cond_16

    add-int/lit8 v2, v12, 0x1

    const-string v4, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object/from16 v1, p2

    move v3, v14

    invoke-static/range {v1 .. v8}, Lnn/p;->a(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    const/16 v16, 0x1

    :cond_16
    const/16 v17, 0x1

    goto :goto_a

    :cond_17
    move-object v15, v4

    move v14, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v15, 0x1

    move-object/from16 v1, p2

    move v2, v12

    move v3, v14

    move-object v12, v8

    move v8, v15

    invoke-static/range {v1 .. v8}, Lnn/p;->a(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    :goto_a
    add-int/lit8 v12, v14, 0x1

    :goto_b
    const/16 v5, 0x23

    const/16 v6, 0x3f

    const/16 v7, 0x2f

    const/4 v14, -0x1

    const/16 v15, 0x5c

    goto/16 :goto_8

    :cond_18
    move v14, v8

    move v8, v12

    :goto_c
    if-ge v8, v14, :cond_1d

    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, v13, :cond_1c

    const/16 v2, 0x5b

    if-eq v1, v2, :cond_19

    const/4 v1, 0x1

    goto :goto_d

    :cond_19
    const/4 v1, 0x1

    :cond_1a
    add-int/2addr v8, v1

    if-ge v8, v14, :cond_1b

    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x5d

    if-ne v2, v3, :cond_1a

    :cond_1b
    :goto_d
    add-int/2addr v8, v1

    goto :goto_c

    :cond_1c
    move v13, v8

    goto :goto_e

    :cond_1d
    move v13, v14

    :goto_e
    add-int/lit8 v15, v13, 0x1

    const/16 v8, 0x22

    if-ge v15, v14, :cond_20

    invoke-static {v9, v12, v10, v13}, Lnn/p;->i(Ljava/lang/String;IZI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lon/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    :try_start_0
    const-string v4, ""
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v16, 0x1

    move-object/from16 v1, p2

    move v2, v15

    move v3, v14

    move v10, v8

    move/from16 v8, v16

    :try_start_1
    invoke-static/range {v1 .. v8}, Lnn/p;->a(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    if-lez v1, :cond_1e

    const v2, 0xffff

    if-gt v1, v2, :cond_1e

    goto :goto_f

    :catch_0
    move v10, v8

    :catch_1
    :cond_1e
    const/4 v1, -0x1

    :goto_f
    iput v1, v0, Landroidx/appcompat/widget/v4;->b:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1f

    const/4 v1, 0x0

    goto :goto_10

    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid URL port: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v15, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_20
    move v1, v10

    move v10, v8

    invoke-static {v9, v12, v1, v13}, Lnn/p;->i(Ljava/lang/String;IZI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lon/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    iget-object v2, v0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lnn/p;->c(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Landroidx/appcompat/widget/v4;->b:I

    :goto_10
    iget-object v2, v0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_32

    move v8, v14

    :goto_11
    const-string v2, "?#"

    invoke-static {v9, v8, v11, v2}, Lon/c;->i(Ljava/lang/String;IILjava/lang/String;)I

    move-result v2

    if-ne v8, v2, :cond_21

    move-object v13, v9

    move-object/from16 v16, v13

    goto/16 :goto_1d

    :cond_21
    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const-string v4, ""

    const/16 v5, 0x2f

    if-eq v3, v5, :cond_23

    const/16 v5, 0x5c

    if-ne v3, v5, :cond_22

    goto :goto_12

    :cond_22
    iget-object v3, v0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    invoke-interface {v3, v5, v4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move v14, v2

    move v15, v14

    move-object v10, v4

    move v4, v8

    move-object v12, v9

    move-object v13, v12

    move-object/from16 v16, v13

    move/from16 v17, v11

    move-object v2, v0

    move-object/from16 v11, v16

    goto :goto_14

    :cond_23
    :goto_12
    const/4 v6, 0x1

    iget-object v3, v0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    iget-object v3, v0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v2

    move-object v10, v4

    move-object v3, v9

    move-object v4, v3

    move-object v5, v4

    move v12, v11

    move-object v2, v0

    move v11, v8

    move v8, v7

    :goto_13
    add-int/2addr v11, v6

    move-object v13, v5

    move v14, v7

    move v15, v8

    move-object/from16 v16, v9

    move/from16 v17, v12

    move-object v12, v4

    move v4, v11

    move-object v11, v3

    :goto_14
    if-ge v4, v15, :cond_2f

    const-string v3, "/\\"

    invoke-static {v12, v4, v15, v3}, Lon/c;->i(Ljava/lang/String;IILjava/lang/String;)I

    move-result v9

    if-ge v9, v15, :cond_24

    const/16 v19, 0x1

    goto :goto_15

    :cond_24
    move/from16 v19, v1

    :goto_15
    const/4 v7, 0x1

    const-string v6, " \"<>^`{}|/\\?#"

    const/4 v8, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1

    move-object v3, v11

    move v5, v9

    move/from16 v22, v9

    move/from16 v9, v20

    move-object v1, v10

    move/from16 v10, v21

    invoke-static/range {v3 .. v10}, Lnn/p;->a(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_26

    const-string v4, "%2e"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_25

    goto :goto_16

    :cond_25
    const/4 v4, 0x0

    goto :goto_17

    :cond_26
    :goto_16
    const/4 v4, 0x1

    :goto_17
    if-eqz v4, :cond_27

    :goto_18
    const/4 v6, -0x1

    goto/16 :goto_1c

    :cond_27
    const-string v4, ".."

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_29

    const-string v4, "%2e."

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_29

    const-string v4, ".%2e"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_29

    const-string v4, "%2e%2e"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_28

    goto :goto_19

    :cond_28
    const/4 v4, 0x0

    goto :goto_1a

    :cond_29
    :goto_19
    const/4 v4, 0x1

    :goto_1a
    if-eqz v4, :cond_2b

    iget-object v3, v2, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, -0x1

    add-int/2addr v4, v5

    invoke-interface {v3, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2a

    iget-object v3, v2, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2a

    iget-object v3, v2, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, -0x1

    add-int/2addr v4, v5

    invoke-interface {v3, v4, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :cond_2a
    iget-object v3, v2, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2b
    iget-object v4, v2, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, -0x1

    add-int/2addr v5, v6

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2c

    iget-object v4, v2, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    add-int/2addr v5, v6

    invoke-interface {v4, v5, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    :cond_2c
    iget-object v4, v2, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1b
    if-eqz v19, :cond_2d

    iget-object v3, v2, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2d
    :goto_1c
    move-object v10, v1

    if-eqz v19, :cond_2e

    move-object v3, v11

    move-object v4, v12

    move-object v5, v13

    move v7, v14

    move v8, v15

    move-object/from16 v9, v16

    move/from16 v12, v17

    move/from16 v11, v22

    const/4 v1, 0x0

    const/4 v6, 0x1

    goto/16 :goto_13

    :cond_2e
    move/from16 v4, v22

    const/4 v1, 0x0

    goto/16 :goto_14

    :cond_2f
    move v2, v14

    move/from16 v11, v17

    :goto_1d
    if-ge v2, v11, :cond_30

    invoke-virtual {v13, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x3f

    if-ne v1, v3, :cond_30

    const/16 v9, 0x23

    invoke-static {v13, v2, v11, v9}, Lon/c;->h(Ljava/lang/String;IIC)I

    move-result v10

    add-int/lit8 v2, v2, 0x1

    const-string v4, " \"\'<>#"

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x1

    move-object/from16 v1, v16

    move v3, v10

    invoke-static/range {v1 .. v8}, Lnn/p;->a(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnn/p;->l(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    move v2, v10

    goto :goto_1e

    :cond_30
    const/16 v9, 0x23

    :goto_1e
    if-ge v2, v11, :cond_31

    invoke-virtual {v13, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v9, :cond_31

    const/4 v1, 0x1

    add-int/2addr v2, v1

    const-string v4, ""

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v1, v16

    move v3, v11

    invoke-static/range {v1 .. v8}, Lnn/p;->a(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    :cond_31
    return-void

    :cond_32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid URL host: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v12, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_33
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Expected URL scheme \'http\' or \'https\' but no colon was found"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Landroidx/appcompat/widget/v4;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v1, "//"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    iget-object v1, p0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/16 v2, 0x3a

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    :cond_1
    iget-object v1, p0, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    iget-object v1, p0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    const/4 v3, -0x1

    if-eqz v1, :cond_5

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-eq v1, v3, :cond_4

    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    iget-object v1, p0, Landroidx/appcompat/widget/v4;->f:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    :goto_1
    iget v1, p0, Landroidx/appcompat/widget/v4;->b:I

    if-ne v1, v3, :cond_6

    iget-object v4, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_9

    :cond_6
    if-eq v1, v3, :cond_7

    goto :goto_2

    :cond_7
    iget-object v1, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lnn/p;->c(Ljava/lang/String;)I

    move-result v1

    :goto_2
    iget-object v3, p0, Landroidx/appcompat/widget/v4;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_8

    invoke-static {v3}, Lnn/p;->c(Ljava/lang/String;)I

    move-result v3

    if-eq v1, v3, :cond_9

    :cond_8
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_9
    iget-object v1, p0, Landroidx/appcompat/widget/v4;->g:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_3
    if-ge v4, v2, :cond_a

    const/16 v5, 0x2f

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_a
    iget-object v1, p0, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_d

    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/appcompat/widget/v4;->h:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    :goto_4
    if-ge v3, v2, :cond_d

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    add-int/lit8 v5, v3, 0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-lez v3, :cond_b

    const/16 v6, 0x26

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_b
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_c

    const/16 v4, 0x3d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    add-int/lit8 v3, v3, 0x2

    goto :goto_4

    :cond_d
    iget-object v1, p0, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_e

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/appcompat/widget/v4;->i:Ljava/io/Serializable;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
