.class public abstract Ljn/n0;
.super Ljn/a;
.source "SourceFile"


# instance fields
.field public final a:Lgn/b;

.field public final b:Lgn/b;


# direct methods
.method public constructor <init>(Lgn/b;Lgn/b;)V
    .locals 0

    invoke-direct {p0}, Ljn/a;-><init>()V

    iput-object p1, p0, Ljn/n0;->a:Lgn/b;

    iput-object p2, p0, Ljn/n0;->b:Lgn/b;

    return-void
.end method


# virtual methods
.method public final bridge synthetic f(Lin/a;ILjava/lang/Object;Z)V
    .locals 0

    check-cast p3, Ljava/util/Map;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljn/n0;->i(Lin/a;ILjava/util/Map;Z)V

    return-void
.end method

.method public final i(Lin/a;ILjava/util/Map;Z)V
    .locals 5

    const-string v0, "builder"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Ljn/x;

    iget-object v0, v0, Ljn/x;->d:Ljn/w;

    iget-object v1, p0, Ljn/n0;->a:Lgn/b;

    const/4 v2, 0x0

    invoke-interface {p1, v0, p2, v1, v2}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x1

    if-eqz p4, :cond_2

    invoke-interface {p1, v0}, Lin/a;->a(Lhn/g;)I

    move-result p4

    add-int/lit8 v4, p2, 0x1

    if-ne p4, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    const-string p0, "Value must follow key in a map, index for key: "

    const-string p1, ", returned index for value: "

    invoke-static {p0, p2, p1, p4}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    add-int/lit8 p4, p2, 0x1

    :goto_1
    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    iget-object p0, p0, Ljn/n0;->b:Lgn/b;

    if-eqz p2, :cond_3

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p2

    invoke-interface {p2}, Lhn/g;->e()Lhn/k;

    move-result-object p2

    instance-of p2, p2, Lhn/f;

    if-nez p2, :cond_3

    invoke-static {p3, v1}, Lzn/a;->y(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, v0, p4, p0, p2}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_2

    :cond_3
    invoke-interface {p1, v0, p4, p0, v2}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_2
    invoke-interface {p3, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 6

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljn/a;->d(Ljava/lang/Object;)I

    move-object v0, p0

    check-cast v0, Ljn/x;

    check-cast p1, Lln/m;

    const-string v1, "descriptor"

    iget-object v0, v0, Ljn/x;->d:Ljn/w;

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lln/m;->a(Lhn/g;)Lln/m;

    move-result-object p1

    invoke-virtual {p0, p2}, Ljn/a;->c(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v1, 0x1

    iget-object v5, p0, Ljn/n0;->a:Lgn/b;

    invoke-virtual {p1, v0, v1, v5, v3}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    add-int/lit8 v1, v4, 0x1

    iget-object v3, p0, Ljn/n0;->b:Lgn/b;

    invoke-virtual {p1, v0, v4, v3, v2}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Lln/m;->o(Lhn/g;)V

    return-void
.end method
