.class public final Lg4/b;
.super Lw0/h;
.source "SourceFile"


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lw0/h;-><init>(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final o()Ld4/e;
    .locals 1

    new-instance v0, Ld4/i;

    iget-object p0, p0, Lw0/h;->h:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, p0}, Ld4/i;-><init>(Ljava/util/List;)V

    return-object v0
.end method
