.class public abstract Ljn/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()Ljava/lang/Object;
.end method

.method public abstract b(Ljava/lang/Object;)I
.end method

.method public abstract c(Ljava/lang/Object;)Ljava/util/Iterator;
.end method

.method public abstract d(Ljava/lang/Object;)I
.end method

.method public deserialize(Lin/c;)Ljava/lang/Object;
    .locals 1

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljn/a;->e(Lin/c;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final e(Lin/c;)Ljava/lang/Object;
    .locals 4

    const-string v0, "decoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljn/a;->a()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljn/a;->b(Ljava/lang/Object;)I

    move-result v1

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v2

    invoke-interface {p1, v2}, Lin/c;->i(Lhn/g;)Lin/a;

    move-result-object p1

    invoke-interface {p1}, Lin/a;->t()V

    :goto_0
    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v2

    invoke-interface {p1, v2}, Lin/a;->a(Lhn/g;)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v1

    invoke-interface {p1, v1}, Lin/a;->f(Lhn/g;)V

    invoke-virtual {p0, v0}, Ljn/a;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/2addr v2, v1

    const/4 v3, 0x1

    invoke-virtual {p0, p1, v2, v0, v3}, Ljn/a;->f(Lin/a;ILjava/lang/Object;Z)V

    goto :goto_0
.end method

.method public abstract f(Lin/a;ILjava/lang/Object;Z)V
.end method

.method public abstract g(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public abstract h(Ljava/lang/Object;)Ljava/lang/Object;
.end method
