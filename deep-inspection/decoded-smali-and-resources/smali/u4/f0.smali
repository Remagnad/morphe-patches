.class public final Lu4/f0;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/f0;->s:Lu4/q;

    const-string p1, "get_hotseat_item_count"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final c()Landroid/os/Bundle;
    .locals 3

    invoke-super {p0}, Lu4/p;->c()Landroid/os/Bundle;

    move-result-object v0

    iget v1, p0, Lu4/p;->l:I

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lu4/p;->j()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "invocation_result"

    const/4 v1, -0x4

    invoke-virtual {v0, p0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v0

    :cond_1
    iget-object v1, p0, Lu4/f0;->s:Lu4/q;

    check-cast v1, Lu4/n;

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v1, v2, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    const/4 v2, 0x0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-interface {v1, v2, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const-string v1, "itemcount"

    invoke-virtual {v0, v1, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public final bridge synthetic get()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lu4/f0;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
