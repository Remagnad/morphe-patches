.class public final Lgl/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneyPlugin;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Landroid/content/Context;

.field public honeyFactory:Lkl/a;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySpaceFactory:Lkl/b;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public i:Lcom/honeyspace/sdk/HoneySpace;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "DefaultPlugin"

    iput-object v0, p0, Lgl/z;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final createHoney(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;
    .locals 5

    const-string v0, "honeyInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p3, :cond_0

    const-string v0, "null"

    goto :goto_0

    :cond_0
    move-object v0, p3

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createHoney honeyInfo="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " honeyData="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " context="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p3, Lcom/honeyspace/common/plugin/PluginContextWrapper;

    const-string v1, "pluginContext"

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object p3, p0, Lgl/z;->h:Landroid/content/Context;

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    if-nez p3, :cond_4

    iget-object p3, p0, Lgl/z;->h:Landroid/content/Context;

    if-eqz p3, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_1
    instance-of v0, p3, Landroidx/lifecycle/LifecycleOwner;

    if-eqz v0, :cond_5

    move-object v0, p3

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    goto :goto_2

    :cond_5
    move-object v0, v2

    :goto_2
    if-eqz v0, :cond_6

    invoke-interface {v0}, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    goto :goto_3

    :cond_6
    move-object v0, v2

    :goto_3
    iget-object p0, p0, Lgl/z;->honeyFactory:Lkl/a;

    if-eqz p0, :cond_d

    iget-object p0, p0, Lkl/a;->e:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyComponent$Builder;

    invoke-interface {p0, p3}, Lcom/honeyspace/common/di/HoneyComponent$Builder;->setContext(Landroid/content/Context;)Lcom/honeyspace/common/di/HoneyComponent$Builder;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/honeyspace/common/di/HoneyComponent$Builder;->setLifeCycle(Landroidx/lifecycle/Lifecycle;)Lcom/honeyspace/common/di/HoneyComponent$Builder;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/common/di/HoneyComponent$Builder;->setHoneyInfo(Lcom/honeyspace/sdk/HoneyInfo;)Lcom/honeyspace/common/di/HoneyComponent$Builder;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/honeyspace/common/di/HoneyComponent$Builder;->setHoneyData(Lcom/honeyspace/sdk/HoneyData;)Lcom/honeyspace/common/di/HoneyComponent$Builder;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneyComponent$Builder;->build()Lcom/honeyspace/common/di/HoneyComponent;

    move-result-object p0

    invoke-static {}, Lcom/honeyspace/sdk/HoneyType;->values()[Lcom/honeyspace/sdk/HoneyType;

    move-result-object p2

    array-length p3, p2

    const/4 v0, 0x0

    :goto_4
    if-ge v0, p3, :cond_8

    aget-object v1, p2, v0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_5

    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_8
    move-object v1, v2

    :goto_5
    const-class p2, Lcom/honeyspace/common/di/HoneyComponentEntryPoint;

    invoke-static {p0, p2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/di/HoneyComponentEntryPoint;

    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneyComponentEntryPoint;->getHoneys()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljavax/inject/Provider;

    if-eqz p2, :cond_9

    invoke-interface {p2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/Honey;

    goto :goto_6

    :cond_9
    move-object p2, v2

    :goto_6
    instance-of p3, p2, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz p3, :cond_a

    move-object v2, p2

    check-cast v2, Lcom/honeyspace/ui/common/entity/HoneyPot;

    :cond_a
    if-nez v2, :cond_b

    goto :goto_7

    :cond_b
    invoke-virtual {v2, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setHiltComponent(Lcom/honeyspace/common/di/HoneyComponent;)V

    :goto_7
    if-eqz p2, :cond_c

    return-object p2

    :cond_c
    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object p0

    const-string p1, " Honey is not created"

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d
    const-string p0, "honeyFactory"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final createSpace(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneySpace;
    .locals 2

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "createSpace key="

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lgl/z;->honeySpaceFactory:Lkl/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-object v0, v0, Lkl/b;->honeySpaceMap:Ljava/util/Map;

    if-eqz v0, :cond_4

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/inject/Provider;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lcom/honeyspace/sdk/HoneySpace;

    :cond_0
    iget-object p1, p0, Lgl/z;->i:Lcom/honeyspace/sdk/HoneySpace;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lgl/z;->i:Lcom/honeyspace/sdk/HoneySpace;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySpace;->onDestroy()V

    :cond_1
    iput-object v1, p0, Lgl/z;->i:Lcom/honeyspace/sdk/HoneySpace;

    :cond_2
    iget-object p0, p0, Lgl/z;->i:Lcom/honeyspace/sdk/HoneySpace;

    if-eqz p0, :cond_3

    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Space is not created"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    const-string p0, "honeySpaceMap"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    const-string p0, "honeySpaceFactory"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final getCurrentSpace(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneySpace;
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lgl/z;->i:Lcom/honeyspace/sdk/HoneySpace;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lgl/z;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onCreate(Landroid/content/Context;Landroid/content/Context;Lcom/honeyspace/sdk/HoneyFactory;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 1

    const-string v0, "applicationContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "pluginContext"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "honeyFactory"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "honeyDataSource"

    invoke-static {p4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "honeySystemSource"

    invoke-static {p5, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "honeySystemController"

    invoke-static {p6, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "honeySharedData"

    invoke-static {p7, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "onCreate"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p2, p0, Lgl/z;->h:Landroid/content/Context;

    return-void
.end method

.method public final onDestroy()V
    .locals 1

    const-string v0, "onDestroy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lgl/z;->i:Lcom/honeyspace/sdk/HoneySpace;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySpace;->onDestroy()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lgl/z;->i:Lcom/honeyspace/sdk/HoneySpace;

    return-void
.end method

.method public final setUiContext(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lgl/z;->h:Landroid/content/Context;

    if-eqz v0, :cond_1

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lgl/z;->i:Lcom/honeyspace/sdk/HoneySpace;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySpace;->clearHoney()V

    :cond_0
    iput-object p1, p0, Lgl/z;->h:Landroid/content/Context;

    return-void

    :cond_1
    const-string p0, "pluginContext"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
