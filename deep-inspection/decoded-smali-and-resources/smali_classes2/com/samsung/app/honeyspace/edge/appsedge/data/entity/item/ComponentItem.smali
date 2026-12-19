.class public final Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/ComponentItem;
.super Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lui/i;)V
    .locals 3

    const-string v0, "_data"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;-><init>()V

    invoke-static {p1}, Lui/i;->a(Lui/i;)Lui/i;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->setData(Lui/i;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p1

    invoke-virtual {p1}, Lui/i;->c()I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p1

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v0

    invoke-virtual {p1, v0}, Lui/i;->e(I)V

    :cond_0
    new-instance p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v0

    invoke-virtual {v0}, Lui/i;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v1

    invoke-virtual {v1}, Lui/i;->c()I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v1

    const-string v2, "semOf(data.userId)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v0, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->setComponentKey(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->setKey(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/ComponentItem;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/ComponentItem;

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
