.class public final Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

.field private final hideItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation
.end field

.field private final showItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/field/HiddenType;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;)V"
        }
    .end annotation

    const-string v0, "hiddenType"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hideItems"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "showItems"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hideItems:Ljava/util/List;

    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->showItems:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hideItems:Ljava/util/List;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->showItems:Ljava/util/List;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->copy(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

    return-object p0
.end method

.method public final component2()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hideItems:Ljava/util/List;

    return-object p0
.end method

.method public final component3()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->showItems:Ljava/util/List;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/field/HiddenType;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;)",
            "Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;"
        }
    .end annotation

    const-string p0, "hiddenType"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "hideItems"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "showItems"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;-><init>(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hideItems:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hideItems:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->showItems:Ljava/util/List;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->showItems:Ljava/util/List;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getHiddenType()Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

    return-object p0
.end method

.method public final getHideItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hideItems:Ljava/util/List;

    return-object p0
.end method

.method public final getShowItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->showItems:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hideItems:Ljava/util/List;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->showItems:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hiddenType:Lcom/honeyspace/sdk/database/field/HiddenType;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->hideItems:Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;->showItems:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HideAppsSharedEventData(hiddenType="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", hideItems="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", showItems="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
