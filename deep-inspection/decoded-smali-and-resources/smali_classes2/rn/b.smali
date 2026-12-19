.class public final Lrn/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/u;


# instance fields
.field public final e:Lxn/u;


# direct methods
.method public constructor <init>(Lxn/u;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    iput-object p1, p0, Lrn/b;->e:Lxn/u;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "delegate == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final N()V
    .locals 0

    iget-object p0, p0, Lrn/b;->e:Lxn/u;

    invoke-interface {p0}, Lxn/u;->close()V

    return-void
.end method

.method public final R(Lxn/f;J)V
    .locals 0

    iget-object p0, p0, Lrn/b;->e:Lxn/u;

    invoke-interface {p0, p1, p2, p3}, Lxn/u;->R(Lxn/f;J)V

    return-void
.end method

.method public final U()V
    .locals 0

    iget-object p0, p0, Lrn/b;->e:Lxn/u;

    invoke-interface {p0}, Lxn/u;->flush()V

    return-void
.end method

.method public final Y()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lrn/b;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lrn/b;->e:Lxn/u;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lrn/b;->e:Lxn/u;

    invoke-interface {p0}, Lxn/u;->a()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic close()V
    .locals 0

    invoke-virtual {p0}, Lrn/b;->N()V

    return-void
.end method

.method public final bridge synthetic flush()V
    .locals 0

    invoke-virtual {p0}, Lrn/b;->U()V

    return-void
.end method

.method public final bridge synthetic toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lrn/b;->Y()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
