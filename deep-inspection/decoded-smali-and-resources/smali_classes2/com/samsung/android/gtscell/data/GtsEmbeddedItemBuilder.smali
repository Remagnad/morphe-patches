.class public final Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

.field private key:Ljava/lang/String;

.field private revision:I

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget-object v0, Lcom/samsung/android/gtscell/data/GtsItemFormat;->FORMAT_TEXT:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    const-string v0, ""

    .line 3
    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    .line 4
    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    const/4 v0, 0x1

    .line 5
    iput v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->revision:I

    return-void
.end method

.method public constructor <init>(Lcom/samsung/android/gtscell/data/GtsItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;-><init>()V

    .line 7
    invoke-virtual {p1}, Lcom/samsung/android/gtscell/data/GtsItem;->getFormat()Lcom/samsung/android/gtscell/data/GtsItemFormat;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    .line 8
    invoke-virtual {p1}, Lcom/samsung/android/gtscell/data/GtsItem;->getKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    .line 9
    invoke-virtual {p1}, Lcom/samsung/android/gtscell/data/GtsItem;->getValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    .line 10
    invoke-virtual {p1}, Lcom/samsung/android/gtscell/data/GtsItem;->getRevision()I

    move-result p1

    iput p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->revision:I

    return-void
.end method


# virtual methods
.method public final build()Lcom/samsung/android/gtscell/data/GtsItem;
    .locals 13

    new-instance v12, Lcom/samsung/android/gtscell/data/GtsItem;

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iget-object v3, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    iget-object v4, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    sget-object v5, Lnm/p;->e:Lnm/p;

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget v8, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->revision:I

    const/4 v9, 0x0

    const/16 v10, 0x100

    const/4 v11, 0x0

    move-object v0, v12

    invoke-direct/range {v0 .. v11}, Lcom/samsung/android/gtscell/data/GtsItem;-><init>(ILcom/samsung/android/gtscell/data/GtsItemFormat;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/Long;IIILkotlin/jvm/internal/f;)V

    return-object v12
.end method

.method public final getRevision()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->revision:I

    return p0
.end method

.method public final setBoolean(Ljava/lang/String;Z)Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsItemFormat;->FORMAT_BOOLEAN:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    return-object p0
.end method

.method public final setDouble(Ljava/lang/String;D)Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsItemFormat;->FORMAT_DOUBLE:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    return-object p0
.end method

.method public final setInt(Ljava/lang/String;I)Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsItemFormat;->FORMAT_INT:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    return-object p0
.end method

.method public final setLong(Ljava/lang/String;J)Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsItemFormat;->FORMAT_LONG:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    return-object p0
.end method

.method public final setRevision(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->revision:I

    return-void
.end method

.method public final setText(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsItemFormat;->FORMAT_TEXT:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    return-object p0
.end method

.method public final setUri(Ljava/lang/String;Landroid/net/Uri;)Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsItemFormat;->FORMAT_URI:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "value.toString()"

    invoke-static {p1, p2}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    return-object p0
.end method

.method public final setUrl(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsItemFormat;->FORMAT_URL:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->format:Lcom/samsung/android/gtscell/data/GtsItemFormat;

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->value:Ljava/lang/String;

    return-object p0
.end method
