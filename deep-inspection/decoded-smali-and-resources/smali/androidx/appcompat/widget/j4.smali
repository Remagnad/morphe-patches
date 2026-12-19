.class public final Landroidx/appcompat/widget/j4;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public b:Z

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lha/o;ZZI)V
    .locals 9

    and-int/lit8 v0, p4, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p2, v1

    :cond_0
    const/4 v0, 0x4

    and-int/2addr p4, v0

    if-eqz p4, :cond_1

    move p3, v1

    :cond_1
    const-string p4, "deviceType"

    .line 1
    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Landroidx/appcompat/widget/j4;->c:Ljava/lang/Object;

    .line 4
    iput-boolean p2, p0, Landroidx/appcompat/widget/j4;->a:Z

    .line 5
    iput-boolean p3, p0, Landroidx/appcompat/widget/j4;->b:Z

    .line 6
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/j4;->d:Ljava/lang/Object;

    .line 7
    iget-object p2, p0, Landroidx/appcompat/widget/j4;->c:Ljava/lang/Object;

    check-cast p2, Lha/o;

    .line 8
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    const p3, 0x3be56042    # 0.007f

    const p4, 0x3d178d50    # 0.037f

    const v1, 0x3ba3d70a    # 0.005f

    const v2, 0x3d89374c    # 0.067f

    const/4 v3, 0x6

    const v4, 0x3ca3d70a    # 0.02f

    const/4 v5, 0x5

    if-eqz p2, :cond_6

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eq p2, v6, :cond_5

    const/4 v6, 0x2

    const/4 v8, 0x3

    if-eq p2, v6, :cond_2

    if-eq p2, v8, :cond_6

    goto/16 :goto_0

    .line 9
    :cond_2
    iget-boolean p2, p0, Landroidx/appcompat/widget/j4;->a:Z

    const v6, 0x3d03126f    # 0.032f

    if-eqz p2, :cond_3

    .line 10
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v8, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 15
    :cond_3
    iget-boolean p0, p0, Landroidx/appcompat/widget/j4;->b:Z

    if-eqz p0, :cond_4

    .line 16
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v8, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v1, p4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v1, p4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v1, p4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, p3, v4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, p3, v4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 21
    :cond_4
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v4, v7, v6}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v3, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    const p3, 0x3ce56042    # 0.028f

    const p4, 0x3cdd2f1b    # 0.027f

    invoke-direct {p2, v4, p3, p4}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v3, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    const p3, 0x3cbc6a7f    # 0.023f

    invoke-direct {p2, p3, v7, p4}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 27
    :cond_5
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    const p3, 0x3c343958    # 0.011f

    const p4, 0x3c75c28f    # 0.015f

    invoke-direct {p2, p3, v7, p4}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v3, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    const p3, 0x3bc49ba6    # 0.006f

    invoke-direct {p2, p3, v7, p4}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    new-instance p0, Landroid/graphics/Point;

    const/16 p2, 0x8

    invoke-direct {p0, p2, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, p3, v7, p4}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    new-instance p0, Landroid/graphics/Point;

    const/16 p2, 0xa

    invoke-direct {p0, p2, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    const p3, 0x3d072b02    # 0.033f

    invoke-direct {p2, p3, v7, p4}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 31
    :cond_6
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v1, p4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, v1, p4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v0, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, p3, v4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0, v5, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lha/b;

    invoke-direct {p2, p3, v4, v2}, Lha/b;-><init>(FFF)V

    invoke-virtual {p1, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public constructor <init>(Lnn/i;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iget-boolean v0, p1, Lnn/i;->a:Z

    iput-boolean v0, p0, Landroidx/appcompat/widget/j4;->a:Z

    .line 39
    iget-object v0, p1, Lnn/i;->c:[Ljava/lang/String;

    iput-object v0, p0, Landroidx/appcompat/widget/j4;->c:Ljava/lang/Object;

    .line 40
    iget-object v0, p1, Lnn/i;->d:[Ljava/lang/String;

    iput-object v0, p0, Landroidx/appcompat/widget/j4;->d:Ljava/lang/Object;

    .line 41
    iget-boolean p1, p1, Lnn/i;->b:Z

    iput-boolean p1, p0, Landroidx/appcompat/widget/j4;->b:Z

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-boolean p1, p0, Landroidx/appcompat/widget/j4;->a:Z

    return-void
.end method


# virtual methods
.method public final varargs a([Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Landroidx/appcompat/widget/j4;->a:Z

    if-eqz v0, :cond_1

    array-length v0, p1

    if-eqz v0, :cond_0

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Landroidx/appcompat/widget/j4;->c:Ljava/lang/Object;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "At least one cipher suite is required"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "no cipher suites for cleartext connections"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final varargs b([Lnn/g;)V
    .locals 3

    iget-boolean v0, p0, Landroidx/appcompat/widget/j4;->a:Z

    if-eqz v0, :cond_1

    array-length v0, p1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    aget-object v2, p1, v1

    iget-object v2, v2, Lnn/g;->a:Ljava/lang/String;

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/j4;->a([Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "no cipher suites for cleartext connections"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final c(Landroid/graphics/Point;)Lha/b;
    .locals 3

    const-string v0, "grid"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/appcompat/widget/j4;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_6

    iget-object p1, p0, Landroidx/appcompat/widget/j4;->c:Ljava/lang/Object;

    check-cast p1, Lha/o;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const v0, 0x3d89374c    # 0.067f

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p1, v1, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 p0, 0x3

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    iget-boolean p1, p0, Landroidx/appcompat/widget/j4;->a:Z

    const v1, 0x3ca3d70a    # 0.02f

    if-eqz p1, :cond_2

    new-instance p0, Lha/b;

    const p1, 0x3d03126f    # 0.032f

    invoke-direct {p0, v1, v2, p1}, Lha/b;-><init>(FFF)V

    goto :goto_1

    :cond_2
    iget-boolean p0, p0, Landroidx/appcompat/widget/j4;->b:Z

    if-eqz p0, :cond_3

    new-instance p0, Lha/b;

    const p1, 0x3be56042    # 0.007f

    invoke-direct {p0, p1, v1, v0}, Lha/b;-><init>(FFF)V

    goto :goto_1

    :cond_3
    new-instance p0, Lha/b;

    const p1, 0x3ce56042    # 0.028f

    const v0, 0x3cdd2f1b    # 0.027f

    invoke-direct {p0, v1, p1, v0}, Lha/b;-><init>(FFF)V

    goto :goto_1

    :cond_4
    new-instance p0, Lha/b;

    const p1, 0x3bc49ba6    # 0.006f

    const v0, 0x3c75c28f    # 0.015f

    invoke-direct {p0, p1, v2, v0}, Lha/b;-><init>(FFF)V

    goto :goto_1

    :cond_5
    :goto_0
    new-instance p0, Lha/b;

    const p1, 0x3ba3d70a    # 0.005f

    const v1, 0x3d178d50    # 0.037f

    invoke-direct {p0, p1, v1, v0}, Lha/b;-><init>(FFF)V

    :goto_1
    move-object p1, p0

    :cond_6
    check-cast p1, Lha/b;

    return-object p1
.end method

.method public final varargs d([Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Landroidx/appcompat/widget/j4;->a:Z

    if-eqz v0, :cond_1

    array-length v0, p1

    if-eqz v0, :cond_0

    invoke-virtual {p1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Landroidx/appcompat/widget/j4;->d:Ljava/lang/Object;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "At least one TLS version is required"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "no TLS versions for cleartext connections"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final varargs e([Lnn/e0;)V
    .locals 3

    iget-boolean v0, p0, Landroidx/appcompat/widget/j4;->a:Z

    if-eqz v0, :cond_1

    array-length v0, p1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    aget-object v2, p1, v1

    iget-object v2, v2, Lnn/e0;->e:Ljava/lang/String;

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/j4;->d([Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "no TLS versions for cleartext connections"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
