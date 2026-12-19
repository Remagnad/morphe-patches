.class public abstract Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public componentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public data:Lui/i;

.field public key:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    instance-of v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p0

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->componentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "componentKey"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getData()Lui/i;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->data:Lui/i;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "data"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->key:Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "key"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public hashCode()I
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p0

    invoke-virtual {p0}, Lui/i;->hashCode()I

    move-result p0

    return p0
.end method

.method public final setComponentKey(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->componentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-void
.end method

.method public final setData(Lui/i;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->data:Lui/i;

    return-void
.end method

.method public final setKey(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->key:Ljava/lang/String;

    return-void
.end method
