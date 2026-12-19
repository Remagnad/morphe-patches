.class public abstract Lj5/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final e:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lj5/i;->e:I

    return-void
.end method


# virtual methods
.method public abstract N()Lj5/f;
.end method

.method public abstract U()D
.end method

.method public abstract Y()I
.end method

.method public abstract Z()Ljava/lang/String;
.end method

.method public final a0(Lj5/h;)Z
    .locals 0

    iget p1, p1, Lj5/h;->h:I

    iget p0, p0, Lj5/i;->e:I

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public abstract b0()Lj5/l;
.end method
