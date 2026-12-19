.class public final Lu7/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lu7/b;

.field public final b:Lu7/b;

.field public final c:Ljava/lang/String;

.field public final d:Lu7/c;


# direct methods
.method public constructor <init>(Lu7/b;Lu7/b;Ljava/lang/String;Lu7/c;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    iput-object p1, p0, Lu7/a;->a:Lu7/b;

    iput-object p2, p0, Lu7/a;->b:Lu7/b;

    iput-object p3, p0, Lu7/a;->c:Ljava/lang/String;

    iput-object p4, p0, Lu7/a;->d:Lu7/c;

    new-instance p2, Lv7/d;

    new-instance v0, Lv7/e;

    invoke-direct {v0, p3}, Lv7/e;-><init>(Ljava/lang/String;)V

    new-instance p3, Lv7/e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p4, p4, Lu7/c;->a:[Lu7/b;

    array-length v2, p4

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p4, v3

    iget-object v4, v4, Lu7/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const-string p4, ")"

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lu7/a;->b:Lu7/b;

    iget-object p0, p0, Lu7/b;->a:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Lv7/e;-><init>(Ljava/lang/String;)V

    invoke-direct {p2, v0, p3}, Lv7/d;-><init>(Lv7/e;Lv7/e;)V

    new-instance p0, Lv7/c;

    iget-object p1, p1, Lu7/b;->c:Lv7/f;

    invoke-direct {p0, p1, p2}, Lv7/c;-><init>(Lv7/f;Lv7/d;)V

    return-void

    :cond_1
    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lu7/a;

    if-eqz v0, :cond_0

    check-cast p1, Lu7/a;

    iget-object v0, p1, Lu7/a;->a:Lu7/b;

    iget-object v1, p0, Lu7/a;->a:Lu7/b;

    invoke-virtual {v0, v1}, Lu7/b;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lu7/a;->c:Ljava/lang/String;

    iget-object v1, p0, Lu7/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lu7/a;->d:Lu7/c;

    iget-object v1, p0, Lu7/a;->d:Lu7/c;

    invoke-virtual {v0, v1}, Lu7/c;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lu7/a;->b:Lu7/b;

    iget-object p0, p0, Lu7/a;->b:Lu7/b;

    invoke-virtual {p1, p0}, Lu7/b;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final hashCode()I
    .locals 3

    iget-object v0, p0, Lu7/a;->a:Lu7/b;

    invoke-virtual {v0}, Lu7/b;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0x20f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lu7/a;->c:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object v1, p0, Lu7/a;->d:Lu7/c;

    invoke-virtual {v1}, Lu7/c;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object p0, p0, Lu7/a;->b:Lu7/b;

    invoke-virtual {p0}, Lu7/b;->hashCode()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lu7/a;->a:Lu7/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lu7/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lu7/a;->d:Lu7/c;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
