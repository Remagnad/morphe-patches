.class public final Lad/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldd/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final h:Ljava/lang/String;

.field public final i:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "honeyDataSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lad/e;->e:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string p1, "StackedWidgetRepositoryImpl"

    iput-object p1, p0, Lad/e;->h:Ljava/lang/String;

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PackageSource;->getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lad/e;->i:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method


# virtual methods
.method public final a(Lcd/f;Ljava/lang/String;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lcd/f;->p:Lcd/f;

    iget p1, p1, Lcd/f;->e:I

    iget-object p0, p0, Lad/e;->e:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "(widget in stacked widget) "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Lcd/f;I)V
    .locals 31

    move/from16 v22, p2

    invoke-virtual/range {p1 .. p1}, Lcd/f;->getId()I

    move-result v1

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual/range {p1 .. p1}, Lcd/f;->getComponent()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcd/f;->getAppWidgetId()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcd/f;->a()I

    move-result v17

    invoke-virtual/range {p1 .. p1}, Lcd/f;->getSpanX()I

    move-result v15

    invoke-virtual/range {p1 .. p1}, Lcd/f;->getSpanY()I

    move-result v16

    sget-object v21, Lcom/honeyspace/sdk/database/field/ContainerType;->STACK_WIDGET:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual/range {p1 .. p1}, Lcd/f;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v12

    new-instance v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v0, v14

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    move-object/from16 v30, v14

    move-object/from16 v14, v18

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const v28, 0x7ce37cc

    const/16 v29, 0x0

    invoke-direct/range {v0 .. v29}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    move-object/from16 v0, p0

    iget-object v0, v0, Lad/e;->e:Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-object/from16 v1, v30

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method public final c(Lcd/f;I)V
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lcd/f;->p:Lcd/f;

    iget v0, v0, Lcd/f;->e:I

    iget-object p0, p0, Lad/e;->e:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v1, p1, Lcd/f;->m:I

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget v1, p1, Lcd/f;->j:I

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setSpanX(I)V

    iget p1, p1, Lcd/f;->k:I

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setSpanY(I)V

    invoke-virtual {v0, p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object p1, Lcom/honeyspace/sdk/database/field/ContainerType;->STACK_WIDGET:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lad/e;->h:Ljava/lang/String;

    return-object p0
.end method
