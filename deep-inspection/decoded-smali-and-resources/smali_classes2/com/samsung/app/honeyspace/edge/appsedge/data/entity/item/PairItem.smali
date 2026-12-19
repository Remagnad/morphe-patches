.class public final Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/PairItem;
.super Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lui/i;)V
    .locals 1

    const-string v0, "_data"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;-><init>()V

    invoke-static {p1}, Lui/i;->a(Lui/i;)Lui/i;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->setData(Lui/i;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p1

    iget-object p1, p1, Lui/i;->j:Ljava/lang/String;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    if-eqz p1, :cond_2

    const-string p1, ""

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p1

    iget-object p1, p1, Lui/i;->j:Ljava/lang/String;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    :goto_2
    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->setKey(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/PairItem;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/PairItem;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getKey()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    invoke-super {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getKey()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
