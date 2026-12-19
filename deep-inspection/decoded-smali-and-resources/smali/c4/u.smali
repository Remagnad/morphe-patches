.class public final Lc4/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lc4/d;
.implements Ld4/a;


# instance fields
.field public final a:Z

.field public final b:Ljava/util/ArrayList;

.field public final c:I

.field public final d:Ld4/i;

.field public final e:Ld4/i;

.field public final f:Ld4/i;


# direct methods
.method public constructor <init>(Li4/b;Lh4/p;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc4/u;->b:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v0, p2, Lh4/p;->e:Z

    iput-boolean v0, p0, Lc4/u;->a:Z

    iget v0, p2, Lh4/p;->a:I

    iput v0, p0, Lc4/u;->c:I

    iget-object v0, p2, Lh4/p;->b:Lg4/b;

    invoke-virtual {v0}, Lg4/b;->o()Ld4/e;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ld4/i;

    iput-object v1, p0, Lc4/u;->d:Ld4/i;

    iget-object v1, p2, Lh4/p;->c:Lg4/b;

    invoke-virtual {v1}, Lg4/b;->o()Ld4/e;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ld4/i;

    iput-object v2, p0, Lc4/u;->e:Ld4/i;

    iget-object p2, p2, Lh4/p;->d:Lg4/b;

    invoke-virtual {p2}, Lg4/b;->o()Ld4/e;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Ld4/i;

    iput-object v2, p0, Lc4/u;->f:Ld4/i;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    invoke-virtual {p1, v1}, Li4/b;->g(Ld4/e;)V

    invoke-virtual {p1, p2}, Li4/b;->g(Ld4/e;)V

    invoke-virtual {v0, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {v1, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lc4/u;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ld4/a;

    invoke-interface {v1}, Ld4/a;->a()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final c(Ljava/util/List;Ljava/util/List;)V
    .locals 0

    return-void
.end method

.method public final d(Ld4/a;)V
    .locals 0

    iget-object p0, p0, Lc4/u;->b:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
