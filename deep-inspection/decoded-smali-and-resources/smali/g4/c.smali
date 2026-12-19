.class public final Lg4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg4/e;


# instance fields
.field public final e:Lg4/b;

.field public final h:Lg4/b;


# direct methods
.method public constructor <init>(Lg4/b;Lg4/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg4/c;->e:Lg4/b;

    iput-object p2, p0, Lg4/c;->h:Lg4/b;

    return-void
.end method


# virtual methods
.method public final o()Ld4/e;
    .locals 2

    new-instance v0, Ld4/p;

    iget-object v1, p0, Lg4/c;->e:Lg4/b;

    invoke-virtual {v1}, Lg4/b;->o()Ld4/e;

    move-result-object v1

    iget-object p0, p0, Lg4/c;->h:Lg4/b;

    invoke-virtual {p0}, Lg4/b;->o()Ld4/e;

    move-result-object p0

    check-cast v1, Ld4/i;

    check-cast p0, Ld4/i;

    invoke-direct {v0, v1, p0}, Ld4/p;-><init>(Ld4/i;Ld4/i;)V

    return-object v0
.end method

.method public final q()Ljava/util/List;
    .locals 1

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Cannot call getKeyframes on AnimatableSplitDimensionPathValue."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final r()Z
    .locals 1

    iget-object v0, p0, Lg4/c;->e:Lg4/b;

    invoke-virtual {v0}, Lw0/h;->r()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lg4/c;->h:Lg4/b;

    invoke-virtual {p0}, Lw0/h;->r()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
