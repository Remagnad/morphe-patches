.class public abstract Ljn/f0;
.super Ljn/a;
.source "SourceFile"


# instance fields
.field public final a:Lgn/b;


# direct methods
.method public constructor <init>(Lgn/b;)V
    .locals 0

    invoke-direct {p0}, Ljn/a;-><init>()V

    iput-object p1, p0, Ljn/f0;->a:Lgn/b;

    return-void
.end method


# virtual methods
.method public f(Lin/a;ILjava/lang/Object;Z)V
    .locals 2

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p4

    const/4 v0, 0x0

    iget-object v1, p0, Ljn/f0;->a:Lgn/b;

    invoke-interface {p1, p4, p2, v1, v0}, Lin/a;->p(Lhn/g;ILgn/a;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p2, p3, p1}, Ljn/f0;->i(ILjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public abstract i(ILjava/lang/Object;Ljava/lang/Object;)V
.end method

.method public serialize(Lin/d;Ljava/lang/Object;)V
    .locals 5

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljn/a;->d(Ljava/lang/Object;)I

    move-result v0

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v1

    check-cast p1, Lln/m;

    const-string v2, "descriptor"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lln/m;->a(Lhn/g;)Lln/m;

    move-result-object p1

    invoke-virtual {p0, p2}, Ljn/a;->c(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p0, Ljn/f0;->a:Lgn/b;

    invoke-virtual {p1, v2, v1, v4, v3}, Lln/m;->k(Lhn/g;ILgn/b;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p0

    invoke-virtual {p1, p0}, Lln/m;->o(Lhn/g;)V

    return-void
.end method
