.class public final Llb/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;


# instance fields
.field public final e:Lcom/honeyspace/sdk/source/entity/IconItem;

.field public h:Lcom/honeyspace/ui/common/util/GroupTask;

.field public i:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 1

    const-string v0, "_item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 p1, 0x0

    iput-object p1, p0, Llb/a;->h:Lcom/honeyspace/ui/common/util/GroupTask;

    const/4 p1, 0x0

    iput p1, p0, Llb/a;->i:I

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public final b()Lcom/honeyspace/ui/common/util/GroupTask;
    .locals 0

    iget-object p0, p0, Llb/a;->h:Lcom/honeyspace/ui/common/util/GroupTask;

    return-object p0
.end method

.method public final c(Lcom/honeyspace/ui/common/util/GroupTask;)V
    .locals 0

    iput-object p1, p0, Llb/a;->h:Lcom/honeyspace/ui/common/util/GroupTask;

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 5

    instance-of v0, p1, Llb/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Llb/a;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    const/4 v2, 0x0

    if-eqz v0, :cond_4

    iget-object v3, p0, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v0, v0, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v4, :cond_1

    instance-of v4, v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v4, :cond_1

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getData()Ljava/lang/String;

    move-result-object p0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    invoke-static {v3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p0, p0, Llb/a;->h:Lcom/honeyspace/ui/common/util/GroupTask;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object p0

    if-eqz p0, :cond_2

    iget-object p0, p0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz p0, :cond_2

    iget p0, p0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_1

    :cond_2
    move-object p0, v1

    :goto_1
    check-cast p1, Llb/a;

    iget-object p1, p1, Llb/a;->h:Lcom/honeyspace/ui/common/util/GroupTask;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    if-eqz p1, :cond_3

    iget p1, p1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_3
    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 v2, 0x1

    :cond_4
    return v2
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, Llb/a;->i:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object p0, p0, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
