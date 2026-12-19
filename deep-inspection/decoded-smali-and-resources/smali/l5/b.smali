.class public abstract Ll5/b;
.super Lj5/j;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lj5/i;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 1
    :cond_0
    invoke-virtual {p1}, Lj5/i;->N()Lj5/f;

    move-result-object p1

    .line 2
    :goto_0
    invoke-direct {p0, p2, p1, v0}, Lj5/j;-><init>(Ljava/lang/String;Lj5/f;Ljava/lang/NumberFormatException;)V

    return-void
.end method

.method public constructor <init>(Lj5/i;Ljava/lang/String;Ljava/lang/NumberFormatException;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {p1}, Lj5/i;->N()Lj5/f;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p2, p1, p3}, Lj5/j;-><init>(Ljava/lang/String;Lj5/f;Ljava/lang/NumberFormatException;)V

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 0

    invoke-super {p0}, Lj5/j;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
