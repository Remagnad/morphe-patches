.class public final Lu4/a1;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:I


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/a1;->s:Lu4/q;

    iput-object p2, p0, Lu4/a1;->t:Landroid/os/Bundle;

    const/4 p1, -0x1

    iput p1, p0, Lu4/a1;->u:I

    const-string p1, "remove_hotseat_item"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 4

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/a1;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lu4/p;->j()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    const-string v2, "index"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lu4/a1;->u:I

    if-ne v1, v3, :cond_2

    return v0

    :cond_2
    const/16 v0, -0x64

    if-eq v1, v0, :cond_3

    invoke-virtual {p0}, Lu4/p;->e()I

    move-result v0

    iget p0, p0, Lu4/a1;->u:I

    if-ge v0, p0, :cond_3

    const/4 p0, -0x2

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final l()V
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lu4/a1;->s:Lu4/q;

    check-cast v1, Lu4/n;

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v2, v3, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    const/4 v4, 0x1

    if-eqz v3, :cond_6

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v6

    invoke-interface {v2, v5, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/16 v7, -0x64

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget v8, p0, Lu4/a1;->u:I

    if-eq v8, v7, :cond_1

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v7

    iget v8, p0, Lu4/a1;->u:I

    if-ne v7, v8, :cond_0

    :cond_1
    const-string v7, "by external method"

    invoke-interface {v2, v6, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iget v5, p0, Lu4/a1;->u:I

    if-eq v5, v7, :cond_6

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-interface {v2, v5, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v3

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v7

    iget v8, p0, Lu4/a1;->u:I

    if-le v7, v8, :cond_4

    move v7, v4

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    if-eqz v7, :cond_3

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v5, v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-interface {v2, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto :goto_3

    :cond_6
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v4

    if-eqz v2, :cond_8

    invoke-virtual {p0}, Lu4/p;->i()Z

    move-result v2

    if-eqz v2, :cond_7

    const-string v0, "skip to send event to view"

    invoke-virtual {p0, v0}, Lu4/p;->k(Ljava/lang/String;)V

    return-void

    :cond_7
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    invoke-static {v0}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v0

    const-string v2, "IdList"

    invoke-virtual {p0, v2, v0}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    invoke-virtual {v1}, Lu4/n;->d()Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->HOTSEAT:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    sget-object v3, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REMOVE_SHORTCUT:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    invoke-direct {v1, v2, v3, p0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;-><init>(Lcom/honeyspace/sdk/source/ExternalMethodTarget;Lcom/honeyspace/sdk/source/ExternalMethodActionType;Landroid/os/Bundle;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    const/4 v0, -0x3

    iput v0, p0, Lu4/p;->l:I

    :goto_4
    return-void
.end method
