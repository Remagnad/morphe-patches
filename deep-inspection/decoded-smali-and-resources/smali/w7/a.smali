.class public final Lw7/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field public static final j:Ljava/util/HashMap;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Lw7/c;

.field public final i:Lw7/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x1f4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lw7/a;->j:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lw7/c;Lw7/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    iput-object p1, p0, Lw7/a;->e:Ljava/lang/String;

    iput-object p2, p0, Lw7/a;->h:Lw7/c;

    iput-object p3, p0, Lw7/a;->i:Lw7/b;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "returnType == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a(Lw7/a;)I
    .locals 7

    const/4 v0, 0x0

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p1, Lw7/a;->h:Lw7/c;

    iget-object v2, p0, Lw7/a;->h:Lw7/c;

    iget-object v2, v2, Lw7/c;->e:Ljava/lang/String;

    iget-object v1, v1, Lw7/c;->e:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    return v1

    :cond_1
    iget-object p0, p0, Lw7/a;->i:Lw7/b;

    iget-object v1, p0, Lx7/a;->h:[Ljava/lang/Object;

    array-length v1, v1

    iget-object p1, p1, Lw7/a;->i:Lw7/b;

    iget-object v2, p1, Lx7/a;->h:[Ljava/lang/Object;

    array-length v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_3

    invoke-virtual {p0, v4}, Lw7/b;->c(I)Lw7/c;

    move-result-object v5

    invoke-virtual {p1, v4}, Lw7/b;->c(I)Lw7/c;

    move-result-object v6

    iget-object v5, v5, Lw7/c;->e:Ljava/lang/String;

    iget-object v6, v6, Lw7/c;->e:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_2

    return v5

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-ge v1, v2, :cond_4

    const/4 p0, -0x1

    return p0

    :cond_4
    if-le v1, v2, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    return v0
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lw7/a;

    invoke-virtual {p0, p1}, Lw7/a;->a(Lw7/a;)I

    move-result p0

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    instance-of v0, p1, Lw7/a;

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    check-cast p1, Lw7/a;

    iget-object p1, p1, Lw7/a;->e:Ljava/lang/String;

    iget-object p0, p0, Lw7/a;->e:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .locals 0

    iget-object p0, p0, Lw7/a;->e:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lw7/a;->e:Ljava/lang/String;

    return-object p0
.end method
