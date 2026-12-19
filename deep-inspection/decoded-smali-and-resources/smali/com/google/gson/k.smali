.class public final Lcom/google/gson/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lcom/google/gson/internal/Excluder;

.field public final b:Lcom/google/gson/r;

.field public final c:Lcom/google/gson/a;

.field public final d:Ljava/util/HashMap;

.field public final e:Ljava/util/ArrayList;

.field public final f:Ljava/util/ArrayList;

.field public final g:I

.field public final h:I

.field public final i:Z

.field public j:Z

.field public final k:Z

.field public final l:Lcom/google/gson/u;

.field public final m:Lcom/google/gson/v;

.field public final n:Ljava/util/LinkedList;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/google/gson/internal/Excluder;->l:Lcom/google/gson/internal/Excluder;

    iput-object v0, p0, Lcom/google/gson/k;->a:Lcom/google/gson/internal/Excluder;

    sget-object v0, Lcom/google/gson/t;->e:Lcom/google/gson/r;

    iput-object v0, p0, Lcom/google/gson/k;->b:Lcom/google/gson/r;

    sget-object v0, Lcom/google/gson/h;->e:Lcom/google/gson/a;

    iput-object v0, p0, Lcom/google/gson/k;->c:Lcom/google/gson/a;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/gson/k;->d:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/gson/k;->e:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/gson/k;->f:Ljava/util/ArrayList;

    const/4 v0, 0x2

    iput v0, p0, Lcom/google/gson/k;->g:I

    iput v0, p0, Lcom/google/gson/k;->h:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/gson/k;->i:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/google/gson/k;->j:Z

    iput-boolean v0, p0, Lcom/google/gson/k;->k:Z

    sget-object v0, Lcom/google/gson/y;->e:Lcom/google/gson/u;

    iput-object v0, p0, Lcom/google/gson/k;->l:Lcom/google/gson/u;

    sget-object v0, Lcom/google/gson/y;->h:Lcom/google/gson/v;

    iput-object v0, p0, Lcom/google/gson/k;->m:Lcom/google/gson/v;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/google/gson/k;->n:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/gson/j;
    .locals 17

    move-object/from16 v0, p0

    new-instance v10, Ljava/util/ArrayList;

    iget-object v1, v0, Lcom/google/gson/k;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    iget-object v3, v0, Lcom/google/gson/k;->f:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/2addr v4, v2

    add-int/lit8 v4, v4, 0x3

    invoke-direct {v10, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v10}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v2}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-boolean v2, Lcom/google/gson/internal/sql/b;->a:Z

    sget-object v4, Lcom/google/gson/internal/bind/b;->b:Lcom/google/gson/internal/bind/a;

    iget v5, v0, Lcom/google/gson/k;->g:I

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1

    iget v7, v0, Lcom/google/gson/k;->h:I

    if-eq v7, v6, :cond_1

    invoke-virtual {v4, v5, v7}, Lcom/google/gson/internal/bind/b;->a(II)Lcom/google/gson/b0;

    move-result-object v4

    if-eqz v2, :cond_0

    sget-object v6, Lcom/google/gson/internal/sql/b;->c:Lcom/google/gson/internal/sql/a;

    invoke-virtual {v6, v5, v7}, Lcom/google/gson/internal/bind/b;->a(II)Lcom/google/gson/b0;

    move-result-object v6

    sget-object v8, Lcom/google/gson/internal/sql/b;->b:Lcom/google/gson/internal/sql/a;

    invoke-virtual {v8, v5, v7}, Lcom/google/gson/internal/bind/b;->a(II)Lcom/google/gson/b0;

    move-result-object v5

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    move-object v5, v6

    :goto_0
    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v2, :cond_1

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    new-instance v14, Lcom/google/gson/j;

    iget-object v2, v0, Lcom/google/gson/k;->a:Lcom/google/gson/internal/Excluder;

    iget-object v4, v0, Lcom/google/gson/k;->c:Lcom/google/gson/a;

    new-instance v5, Ljava/util/HashMap;

    iget-object v6, v0, Lcom/google/gson/k;->d:Ljava/util/HashMap;

    invoke-direct {v5, v6}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iget-boolean v6, v0, Lcom/google/gson/k;->i:Z

    iget-boolean v7, v0, Lcom/google/gson/k;->j:Z

    iget-boolean v8, v0, Lcom/google/gson/k;->k:Z

    iget-object v9, v0, Lcom/google/gson/k;->b:Lcom/google/gson/r;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v13, v0, Lcom/google/gson/k;->l:Lcom/google/gson/u;

    iget-object v15, v0, Lcom/google/gson/k;->m:Lcom/google/gson/v;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v0, v0, Lcom/google/gson/k;->n:Ljava/util/LinkedList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v14

    move-object v1, v2

    move-object v2, v4

    move-object/from16 v16, v3

    move-object v3, v5

    move v4, v6

    move v5, v7

    move v6, v8

    move-object v7, v9

    move-object v8, v11

    move-object v9, v12

    move-object v11, v13

    move-object v12, v15

    move-object/from16 v13, v16

    invoke-direct/range {v0 .. v13}, Lcom/google/gson/j;-><init>(Lcom/google/gson/internal/Excluder;Lcom/google/gson/a;Ljava/util/Map;ZZZLcom/google/gson/r;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/google/gson/u;Lcom/google/gson/v;Ljava/util/List;)V

    return-object v14
.end method

.method public final b()V
    .locals 3

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/google/gson/k;->a:Lcom/google/gson/internal/Excluder;

    invoke-virtual {v2}, Lcom/google/gson/internal/Excluder;->b()Lcom/google/gson/internal/Excluder;

    move-result-object v2

    iput-wide v0, v2, Lcom/google/gson/internal/Excluder;->e:D

    iput-object v2, p0, Lcom/google/gson/k;->a:Lcom/google/gson/internal/Excluder;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid version: 1.0"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
