.class Lcom/google/gson/internal/bind/TypeAdapters$18;
.super Lcom/google/gson/a0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/a0;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/google/gson/a0;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Lc8/a;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p1}, Lc8/a;->r0()I

    move-result p0

    const/16 v0, 0x9

    if-ne p0, v0, :cond_0

    invoke-virtual {p1}, Lc8/a;->n0()V

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/google/gson/internal/g;

    invoke-virtual {p1}, Lc8/a;->p0()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/gson/internal/g;-><init>(Ljava/lang/String;)V

    :goto_0
    return-object p0
.end method

.method public final c(Lc8/b;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Lcom/google/gson/internal/g;

    invoke-virtual {p1, p2}, Lc8/b;->k0(Ljava/lang/Number;)V

    return-void
.end method
