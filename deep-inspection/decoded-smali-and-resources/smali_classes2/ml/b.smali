.class public final Lml/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/gtscell/data/GtsSupplier;


# instance fields
.field public final synthetic a:Lml/c;


# direct methods
.method public constructor <init>(Lml/c;)V
    .locals 0

    iput-object p1, p0, Lml/b;->a:Lml/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lcom/samsung/android/gtscell/data/GtsItemBuilder;

    const-string v0, "t"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lml/b;->a:Lml/c;

    invoke-virtual {p0}, Lml/c;->a()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/samsung/android/gtscell/data/GtsItemBuilder;->setText(Ljava/lang/String;)Lcom/samsung/android/gtscell/data/GtsItemBuilder;

    move-result-object p0

    new-instance p1, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;

    invoke-direct {p1}, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;-><init>()V

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const-string v1, "device_type"

    invoke-virtual {p1, v1, v0}, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->setInt(Ljava/lang/String;I)Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/gtscell/data/GtsEmbeddedItemBuilder;->build()Lcom/samsung/android/gtscell/data/GtsItem;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/samsung/android/gtscell/data/GtsItemBuilder;->addEmbeddedItem(Lcom/samsung/android/gtscell/data/GtsItem;)Lcom/samsung/android/gtscell/data/GtsItemBuilder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/GtsItemBuilder;->build()Lcom/samsung/android/gtscell/data/GtsItem;

    move-result-object p0

    return-object p0
.end method
