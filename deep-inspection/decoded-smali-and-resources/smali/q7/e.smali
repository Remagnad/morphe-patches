.class public abstract Lq7/e;
.super Lq7/c;
.source "SourceFile"

# interfaces
.implements Lq7/o0;


# instance fields
.field public final i:Ljava/util/Comparator;

.field public transient j:Lq7/d;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    sget-object v0, Lq7/b0;->e:Lq7/b0;

    .line 5
    invoke-direct {p0, v0}, Lq7/e;-><init>(Ljava/util/Comparator;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Comparator;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lq7/c;-><init>()V

    .line 2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    iput-object p1, p0, Lq7/e;->i:Ljava/util/Comparator;

    return-void
.end method


# virtual methods
.method public final bridge synthetic a()Ljava/util/NavigableSet;
    .locals 0

    invoke-virtual {p0}, Lq7/e;->k()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public final c()Lq7/o0;
    .locals 1

    iget-object v0, p0, Lq7/e;->j:Lq7/d;

    if-nez v0, :cond_0

    new-instance v0, Lq7/d;

    invoke-direct {v0, p0}, Lq7/d;-><init>(Lq7/e;)V

    iput-object v0, p0, Lq7/e;->j:Lq7/d;

    :cond_0
    return-object v0
.end method

.method public final comparator()Ljava/util/Comparator;
    .locals 0

    iget-object p0, p0, Lq7/e;->i:Ljava/util/Comparator;

    return-object p0
.end method

.method public final e()Lq7/x;
    .locals 3

    check-cast p0, Lq7/y0;

    new-instance v0, Lq7/t0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lq7/t0;-><init>(Lq7/y0;I)V

    invoke-virtual {v0}, Lq7/t0;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lq7/t0;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq7/x;

    invoke-virtual {p0}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lq7/x;->a()I

    move-result p0

    new-instance v2, Lq7/z;

    invoke-direct {v2, p0, v1}, Lq7/z;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0}, Lq7/t0;->remove()V

    return-object v2

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final f()Lq7/x;
    .locals 2

    check-cast p0, Lq7/y0;

    new-instance v0, Lq7/t0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lq7/t0;-><init>(Lq7/y0;I)V

    invoke-virtual {v0}, Lq7/t0;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lq7/t0;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq7/x;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final g()Lq7/x;
    .locals 2

    check-cast p0, Lq7/y0;

    new-instance v0, Lq7/t0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lq7/t0;-><init>(Lq7/y0;I)V

    invoke-virtual {v0}, Lq7/t0;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lq7/t0;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq7/x;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final k()Ljava/util/NavigableSet;
    .locals 1

    iget-object v0, p0, Lq7/c;->e:Lq7/q0;

    if-nez v0, :cond_0

    new-instance v0, Lq7/q0;

    invoke-direct {v0, p0}, Lq7/q0;-><init>(Lq7/o0;)V

    iput-object v0, p0, Lq7/c;->e:Lq7/q0;

    :cond_0
    return-object v0
.end method

.method public final m()Lq7/x;
    .locals 3

    check-cast p0, Lq7/y0;

    new-instance v0, Lq7/t0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lq7/t0;-><init>(Lq7/y0;I)V

    invoke-virtual {v0}, Lq7/t0;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Lq7/t0;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq7/x;

    invoke-virtual {p0}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lq7/x;->a()I

    move-result p0

    new-instance v2, Lq7/z;

    invoke-direct {v2, p0, v1}, Lq7/z;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0}, Lq7/t0;->remove()V

    return-object v2

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final o(Ljava/lang/Object;Lq7/f;Ljava/lang/Object;Lq7/f;)Lq7/o0;
    .locals 0

    check-cast p0, Lq7/y0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->q(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    check-cast p0, Lq7/y0;

    invoke-virtual {p0, p3, p4}, Lq7/y0;->n(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    return-object p0
.end method
