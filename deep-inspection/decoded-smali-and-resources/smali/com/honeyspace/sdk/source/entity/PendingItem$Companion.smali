.class public final Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/PendingItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;-><init>()V

    return-void
.end method

.method public static synthetic getItem$default(Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;Ljava/lang/String;ZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/PendingItem;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;->getItem(Ljava/lang/String;Z)Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final copy(Lcom/honeyspace/sdk/source/entity/PendingItem;)Lcom/honeyspace/sdk/source/entity/PendingItem;
    .locals 17

    const-string v0, "item"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getId()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellX()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getCellY()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getPageId()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getRank()I

    move-result v11

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result v12

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getIntent()Landroid/content/Intent;

    move-result-object v13

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getActivityInfo()Landroid/content/pm/LauncherActivityInfo;

    move-result-object v14

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getFolderTargetView()Landroid/view/View;

    move-result-object v15

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetFromAddItemActivity()Z

    move-result v16

    move-object v1, v0

    invoke-direct/range {v1 .. v16}, Lcom/honeyspace/sdk/source/entity/PendingItem;-><init>(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;Z)V

    return-object v0
.end method

.method public final getItem(Ljava/lang/String;Z)Lcom/honeyspace/sdk/source/entity/PendingItem;
    .locals 22

    move-object/from16 v0, p1

    const-string v1, "data"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ";"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    return-object v3

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v7

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    sget-object v1, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    const/4 v2, 0x3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v10

    if-eqz v7, :cond_1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    const/4 v5, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x7fc0

    const/16 v21, 0x0

    move-object v4, v0

    move/from16 v6, p2

    invoke-direct/range {v4 .. v21}, Lcom/honeyspace/sdk/source/entity/PendingItem;-><init>(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;ZILkotlin/jvm/internal/f;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v0

    :catch_0
    :cond_1
    return-object v3
.end method
