.class public final Lrn/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/List;

.field public final b:Lqn/e;

.field public final c:Lrn/d;

.field public final d:Lqn/b;

.field public final e:I

.field public final f:Lnn/y;

.field public final g:Lnn/x;

.field public final h:Lqh/a;

.field public final i:I

.field public final j:I

.field public final k:I

.field public l:I


# direct methods
.method public constructor <init>(Ljava/util/List;Lqn/e;Lrn/d;Lqn/b;ILnn/y;Lnn/x;Lqh/a;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrn/g;->a:Ljava/util/List;

    iput-object p4, p0, Lrn/g;->d:Lqn/b;

    iput-object p2, p0, Lrn/g;->b:Lqn/e;

    iput-object p3, p0, Lrn/g;->c:Lrn/d;

    iput p5, p0, Lrn/g;->e:I

    iput-object p6, p0, Lrn/g;->f:Lnn/y;

    iput-object p7, p0, Lrn/g;->g:Lnn/x;

    iput-object p8, p0, Lrn/g;->h:Lqh/a;

    iput p9, p0, Lrn/g;->i:I

    iput p10, p0, Lrn/g;->j:I

    iput p11, p0, Lrn/g;->k:I

    return-void
.end method


# virtual methods
.method public final a(Lnn/y;Lqn/e;Lrn/d;Lqn/b;)Lnn/a0;
    .locals 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lrn/g;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    iget v3, v0, Lrn/g;->e:I

    if-ge v3, v2, :cond_8

    iget v2, v0, Lrn/g;->l:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    iput v2, v0, Lrn/g;->l:I

    iget-object v2, v0, Lrn/g;->c:Lrn/d;

    const-string v5, "network interceptor "

    move-object/from16 v12, p1

    if-eqz v2, :cond_1

    iget-object v6, v12, Lnn/y;->a:Lnn/p;

    iget-object v7, v0, Lrn/g;->d:Lqn/b;

    invoke-virtual {v7, v6}, Lqn/b;->j(Lnn/p;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-int/2addr v3, v4

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " must retain the same host and port"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    const-string v15, " must call proceed() exactly once"

    if-eqz v2, :cond_3

    iget v2, v0, Lrn/g;->l:I

    if-gt v2, v4, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-int/2addr v3, v4

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_1
    new-instance v2, Lrn/g;

    iget-object v14, v0, Lrn/g;->a:Ljava/util/List;

    add-int/lit8 v11, v3, 0x1

    iget-object v13, v0, Lrn/g;->g:Lnn/x;

    iget-object v10, v0, Lrn/g;->h:Lqh/a;

    iget v9, v0, Lrn/g;->i:I

    iget v8, v0, Lrn/g;->j:I

    iget v0, v0, Lrn/g;->k:I

    move-object v6, v2

    move-object v7, v14

    move/from16 v16, v8

    move-object/from16 v8, p2

    move/from16 v17, v9

    move-object/from16 v9, p3

    move-object/from16 v18, v10

    move-object/from16 v10, p4

    move-object/from16 v12, p1

    move-object v4, v14

    move-object/from16 v14, v18

    move-object/from16 v19, v15

    move/from16 v15, v17

    move/from16 v17, v0

    invoke-direct/range {v6 .. v17}, Lrn/g;-><init>(Ljava/util/List;Lqn/e;Lrn/d;Lqn/b;ILnn/y;Lnn/x;Lqh/a;III)V

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnn/q;

    invoke-interface {v0, v2}, Lnn/q;->a(Lrn/g;)Lnn/a0;

    move-result-object v4

    if-eqz p3, :cond_5

    const/4 v6, 0x1

    add-int/2addr v3, v6

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_5

    iget v1, v2, Lrn/g;->l:I

    if-ne v1, v6, :cond_4

    goto :goto_2

    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v0, v19

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    :goto_2
    const-string v1, "interceptor "

    if-eqz v4, :cond_7

    iget-object v2, v4, Lnn/a0;->m:Lnn/c0;

    if-eqz v2, :cond_6

    return-object v4

    :cond_6
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " returned a response with no body"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_7
    new-instance v2, Ljava/lang/NullPointerException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " returned null"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_8
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
