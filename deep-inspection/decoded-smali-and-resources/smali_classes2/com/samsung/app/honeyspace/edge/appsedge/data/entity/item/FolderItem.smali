.class public final Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;
.super Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;
.source "SourceFile"


# instance fields
.field private final itemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lui/i;)V
    .locals 1

    const-string v0, "_data"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;->itemList:Ljava/util/List;

    invoke-static {p1}, Lui/i;->a(Lui/i;)Lui/i;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->setData(Lui/i;)V

    return-void
.end method


# virtual methods
.method public final addItem(Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;->itemList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final getItemList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;->itemList:Ljava/util/List;

    return-object p0
.end method
