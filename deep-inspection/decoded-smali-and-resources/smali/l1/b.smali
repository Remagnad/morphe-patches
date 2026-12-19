.class public final Ll1/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static d:Ll1/b;


# instance fields
.field public a:I

.field public b:I

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 9

    const/4 v0, 0x3

    if-eq p1, v0, :cond_4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ll1/b;->c:Ljava/lang/Object;

    const/16 v0, 0x168

    .line 3
    iput v0, p0, Ll1/b;->a:I

    .line 4
    iput v0, p0, Ll1/b;->b:I

    .line 5
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 6
    new-instance v1, Lyj/a;

    const/16 v2, 0x249

    const/16 v3, 0x140

    invoke-direct {v1, v2, v3}, Lyj/a;-><init>(II)V

    const-string v4, "zodiac"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    new-instance v1, Lyj/a;

    invoke-direct {v1, v2, v3}, Lyj/a;-><init>(II)V

    const-string v2, "winner"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    new-instance v1, Lyj/a;

    const/16 v2, 0x2a1

    invoke-direct {v1, v2, v3}, Lyj/a;-><init>(II)V

    const-string v4, "f2q"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    new-instance v1, Lyj/a;

    invoke-direct {v1, v2, v3}, Lyj/a;-><init>(II)V

    const-string v4, "victory"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    new-instance v1, Lyj/a;

    const/16 v4, 0x261

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v5, "gts6"

    invoke-virtual {p1, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    new-instance v1, Lyj/a;

    invoke-direct {v1, v2, v0}, Lyj/a;-><init>(II)V

    const-string v5, "gts7l"

    invoke-virtual {p1, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    new-instance v1, Lyj/a;

    const/16 v5, 0x2e1

    invoke-direct {v1, v5, v0}, Lyj/a;-><init>(II)V

    const-string v6, "gts7xl"

    invoke-virtual {p1, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    new-instance v1, Lyj/a;

    const/16 v6, 0x215

    invoke-direct {v1, v6, v0}, Lyj/a;-><init>(II)V

    const-string v7, "gtactive3"

    invoke-virtual {p1, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    new-instance v1, Lyj/a;

    const/16 v7, 0x258

    invoke-direct {v1, v7, v0}, Lyj/a;-><init>(II)V

    const-string v8, "gtactive5"

    invoke-virtual {p1, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    new-instance v1, Lyj/a;

    const/16 v8, 0x2ad

    invoke-direct {v1, v8, v0}, Lyj/a;-><init>(II)V

    const-string v8, "gta4xl"

    invoke-virtual {p1, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    new-instance v1, Lyj/a;

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v4, "gts4lv"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    new-instance v1, Lyj/a;

    invoke-direct {v1, v6, v0}, Lyj/a;-><init>(II)V

    const-string v4, "gta7lite"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    new-instance v1, Lyj/a;

    invoke-direct {v1, v6, v0}, Lyj/a;-><init>(II)V

    const-string v4, "wisdom"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    new-instance v1, Lyj/a;

    const/16 v4, 0x320

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v8, "gta4l"

    invoke-virtual {p1, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    new-instance v1, Lyj/a;

    const/16 v8, 0x280

    invoke-direct {v1, v8, v0}, Lyj/a;-><init>(II)V

    const-string v8, "gta4s"

    invoke-virtual {p1, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    new-instance v1, Lyj/a;

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v8, "gta3xl"

    invoke-virtual {p1, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    new-instance v1, Lyj/a;

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v8, "gtactivexl"

    invoke-virtual {p1, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    new-instance v1, Lyj/a;

    invoke-direct {v1, v6, v0}, Lyj/a;-><init>(II)V

    const-string v6, "gto"

    invoke-virtual {p1, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    new-instance v1, Lyj/a;

    invoke-direct {v1, v2, v3}, Lyj/a;-><init>(II)V

    const-string v6, "q2"

    invoke-virtual {p1, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    new-instance v1, Lyj/a;

    invoke-direct {v1, v2, v3}, Lyj/a;-><init>(II)V

    const-string v3, "v2q"

    invoke-virtual {p1, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    new-instance v1, Lyj/a;

    const/16 v3, 0x2f0

    invoke-direct {v1, v3, v0}, Lyj/a;-><init>(II)V

    const-string v6, "gts7fe"

    invoke-virtual {p1, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    new-instance v1, Lyj/a;

    invoke-direct {v1, v2, v0}, Lyj/a;-><init>(II)V

    const-string v2, "gts8"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    new-instance v1, Lyj/a;

    invoke-direct {v1, v5, v0}, Lyj/a;-><init>(II)V

    const-string v2, "gts8p"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    new-instance v1, Lyj/a;

    const/16 v2, 0x38e

    invoke-direct {v1, v2, v0}, Lyj/a;-><init>(II)V

    const-string v5, "gts8u"

    invoke-virtual {p1, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    new-instance v1, Lyj/a;

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v5, "gta8"

    invoke-virtual {p1, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    new-instance v1, Lyj/a;

    invoke-direct {v1, v7, v0}, Lyj/a;-><init>(II)V

    const-string v5, "gta9"

    invoke-virtual {p1, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    new-instance v1, Lyj/a;

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v5, "gta9p"

    invoke-virtual {p1, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    new-instance v1, Lyj/a;

    invoke-direct {v1, v7, v0}, Lyj/a;-><init>(II)V

    const-string v5, "gthh"

    invoke-virtual {p1, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    new-instance v1, Lyj/a;

    const/16 v5, 0x2b2

    const/16 v6, 0x158

    invoke-direct {v1, v5, v6}, Lyj/a;-><init>(II)V

    const-string v7, "q4q"

    invoke-virtual {p1, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    new-instance v1, Lyj/a;

    invoke-direct {v1, v5, v6}, Lyj/a;-><init>(II)V

    const-string v7, "v4q"

    invoke-virtual {p1, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    new-instance v1, Lyj/a;

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v4, "gtact4pro"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    new-instance v1, Lyj/a;

    const/16 v4, 0x2a5

    invoke-direct {v1, v4, v0}, Lyj/a;-><init>(II)V

    const-string v4, "birdie"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    new-instance v1, Lyj/a;

    invoke-direct {v1, v3, v0}, Lyj/a;-><init>(II)V

    const-string v4, "gts9"

    invoke-virtual {p1, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    new-instance v1, Lyj/a;

    invoke-direct {v1, v2, v0}, Lyj/a;-><init>(II)V

    const-string v2, "gts9u"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    new-instance v1, Lyj/a;

    const/16 v2, 0x338

    invoke-direct {v1, v2, v0}, Lyj/a;-><init>(II)V

    const-string v2, "gts9p"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    new-instance v1, Lyj/a;

    invoke-direct {v1, v3, v0}, Lyj/a;-><init>(II)V

    const-string v2, "gts9fe"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    new-instance v1, Lyj/a;

    invoke-direct {v1, v5, v6}, Lyj/a;-><init>(II)V

    const-string v2, "q5q"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    new-instance v1, Lyj/a;

    invoke-direct {v1, v5, v6}, Lyj/a;-><init>(II)V

    const-string v2, "v5q"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v1, Lxj/b;->a:Ljava/lang/String;

    const-string v1, "ro.product.vendor.device"

    .line 45
    invoke-static {v1}, Lhi/a;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 46
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    .line 47
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 48
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lyj/a;

    if-nez v2, :cond_2

    .line 49
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const v3, 0x7fffffff

    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 50
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 51
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v5, v6

    if-ge v5, v3, :cond_1

    .line 52
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    sub-int v3, v2, v3

    .line 53
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lyj/a;

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_3

    .line 54
    iget p1, v2, Lyj/a;->a:I

    iput p1, p0, Ll1/b;->a:I

    .line 55
    iget p1, v2, Lyj/a;->b:I

    iput p1, p0, Ll1/b;->b:I

    goto :goto_2

    .line 56
    :cond_3
    iput v0, p0, Ll1/b;->a:I

    .line 57
    iput v0, p0, Ll1/b;->b:I

    :goto_2
    return-void

    .line 58
    :cond_4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x100

    new-array p1, p1, [Ll1/b;

    .line 59
    iput-object p1, p0, Ll1/b;->c:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 60
    iput p1, p0, Ll1/b;->a:I

    .line 61
    iput p1, p0, Ll1/b;->b:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Ll1/b;->c:Ljava/lang/Object;

    .line 69
    iput p1, p0, Ll1/b;->a:I

    and-int/lit8 p1, p2, 0x7

    if-nez p1, :cond_0

    const/16 p1, 0x8

    .line 70
    :cond_0
    iput p1, p0, Ll1/b;->b:I

    return-void
.end method

.method public constructor <init>(Landroid/widget/EditText;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    .line 63
    iput v0, p0, Ll1/b;->a:I

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Ll1/b;->b:I

    if-eqz p1, :cond_0

    .line 65
    new-instance v0, Ll1/a;

    invoke-direct {v0, p1}, Ll1/a;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, Ll1/b;->c:Ljava/lang/Object;

    return-void

    .line 66
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "editText cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a()Ll1/b;
    .locals 2

    sget-object v0, Ll1/b;->d:Ll1/b;

    if-nez v0, :cond_0

    new-instance v0, Ll1/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ll1/b;-><init>(I)V

    sput-object v0, Ll1/b;->d:Ll1/b;

    :cond_0
    sget-object v0, Ll1/b;->d:Ll1/b;

    return-object v0
.end method
