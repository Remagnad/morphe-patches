.class public final Lgm/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgm/g;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lzh/a;Lim/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgm/f;->a:Ljava/lang/Object;

    iput-object p2, p0, Lgm/f;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(IILzh/a;)Ljava/lang/Object;
    .locals 0

    iget-object p1, p0, Lgm/f;->a:Ljava/lang/Object;

    if-ne p1, p3, :cond_0

    iget-object p0, p0, Lgm/f;->b:Ljava/lang/Object;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final b(Lzh/a;ILim/d;I)Lgm/g;
    .locals 3

    iget-object v0, p0, Lgm/f;->a:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    if-eq v1, p2, :cond_0

    new-instance v0, Lgm/f;

    invoke-direct {v0, p1, p3}, Lgm/f;-><init>(Lzh/a;Lim/d;)V

    invoke-static {v0, p2, p0, v1, p4}, Lgm/e;->c(Lgm/f;ILgm/g;II)Lgm/e;

    move-result-object p0

    return-object p0

    :cond_0
    if-ne v0, p1, :cond_1

    new-instance p0, Lgm/f;

    invoke-direct {p0, p1, p3}, Lgm/f;-><init>(Lzh/a;Lim/d;)V

    return-object p0

    :cond_1
    new-instance p2, Lgm/d;

    const/4 p4, 0x2

    new-array v1, p4, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p1, v1, v0

    new-array p1, p4, [Ljava/lang/Object;

    iget-object p0, p0, Lgm/f;->b:Ljava/lang/Object;

    aput-object p0, p1, v2

    aput-object p3, p1, v0

    invoke-direct {p2, v1, p1}, Lgm/d;-><init>([Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p2
.end method

.method public final size()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Lgm/f;->a:Ljava/lang/Object;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object p0, p0, Lgm/f;->b:Ljava/lang/Object;

    aput-object p0, v0, v1

    const-string p0, "Leaf(key=%s value=%s)"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
