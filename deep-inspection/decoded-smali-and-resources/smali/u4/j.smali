.class public final Lu4/j;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public A:I

.field public B:I

.field public C:Z

.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:Landroid/content/ComponentName;

.field public v:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public w:Landroid/appwidget/AppWidgetProviderInfo;

.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/j;->s:Lu4/q;

    iput-object p2, p0, Lu4/j;->t:Landroid/os/Bundle;

    const/16 p1, -0x3e7

    iput p1, p0, Lu4/j;->x:I

    const/4 p2, -0x1

    iput p2, p0, Lu4/j;->y:I

    iput p2, p0, Lu4/j;->z:I

    iput p1, p0, Lu4/j;->A:I

    iput p1, p0, Lu4/j;->B:I

    const-string p1, "add_widget"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 12

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/j;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lu4/p;->j()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    const-string v2, "component"

    const-class v3, Landroid/content/ComponentName;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ComponentName;

    iput-object v2, p0, Lu4/j;->u:Landroid/content/ComponentName;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_2

    move v5, v3

    goto :goto_0

    :cond_2
    move v5, v4

    :goto_0
    if-eqz v5, :cond_3

    const-string v1, "component name is null"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0

    :cond_3
    if-eqz v2, :cond_4

    new-instance v5, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v6, Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v8, "."

    invoke-static {v2, v8}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v7, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    const-string v7, "myUserHandle()"

    invoke-static {v2, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v5, v6, v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iput-object v5, p0, Lu4/j;->v:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    :cond_4
    iget-object v2, p0, Lu4/j;->s:Lu4/q;

    check-cast v2, Lu4/n;

    iget-object v2, v2, Lu4/n;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    const/4 v5, 0x0

    if-eqz v2, :cond_19

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PackageSource;->getWidgetMap()Ljava/util/Map;

    move-result-object v2

    iget-object v6, p0, Lu4/j;->v:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_7

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v7, v7, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    iget-object v8, p0, Lu4/j;->u:Landroid/content/ComponentName;

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    move-object v5, v6

    :cond_6
    check-cast v5, Landroid/appwidget/AppWidgetProviderInfo;

    iput-object v5, p0, Lu4/j;->w:Landroid/appwidget/AppWidgetProviderInfo;

    :cond_7
    iget-object v2, p0, Lu4/j;->w:Landroid/appwidget/AppWidgetProviderInfo;

    if-nez v2, :cond_8

    move v2, v3

    goto :goto_1

    :cond_8
    move v2, v4

    :goto_1
    if-eqz v2, :cond_9

    iget-object v0, p0, Lu4/j;->u:Landroid/content/ComponentName;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " is not exist"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lu4/p;->k(Ljava/lang/String;)V

    const/4 p0, -0x3

    return p0

    :cond_9
    const-string v2, "coordination_size"

    const-class v5, Landroid/graphics/Point;

    invoke-virtual {v1, v2, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    if-eqz v2, :cond_a

    iget v6, v2, Landroid/graphics/Point;->x:I

    iput v6, p0, Lu4/j;->A:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    iput v2, p0, Lu4/j;->B:I

    :cond_a
    const-string v2, "add_by_postposition"

    invoke-virtual {v1, v2, v4}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lu4/j;->C:Z

    const-string v2, "add_to_last_position"

    invoke-virtual {v1, v2, v4}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_b

    iput-boolean v3, p0, Lu4/p;->q:Z

    return v4

    :cond_b
    const-string v2, "add_to_empty_position"

    invoke-virtual {v1, v2, v4}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_c

    iput-boolean v3, p0, Lu4/p;->r:Z

    return v4

    :cond_c
    const-string v2, "page"

    const/16 v6, -0x3e7

    invoke-virtual {v1, v2, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/j;->x:I

    if-ltz v2, :cond_17

    const/4 v7, 0x5

    if-le v2, v7, :cond_d

    goto/16 :goto_4

    :cond_d
    const-string v2, "coordination_position"

    invoke-virtual {v1, v2, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    iget v2, p0, Lu4/j;->x:I

    if-eq v2, v6, :cond_e

    if-eqz v1, :cond_e

    iget v2, v1, Landroid/graphics/Point;->x:I

    iput v2, p0, Lu4/j;->y:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    iput v1, p0, Lu4/j;->z:I

    :cond_e
    invoke-virtual {p0}, Lu4/p;->g()I

    move-result v1

    invoke-virtual {p0}, Lu4/p;->h()I

    move-result v2

    iget v5, p0, Lu4/j;->y:I

    if-ltz v5, :cond_16

    iget v6, p0, Lu4/j;->z:I

    if-ltz v6, :cond_16

    iget v7, p0, Lu4/j;->A:I

    if-lez v7, :cond_16

    iget v8, p0, Lu4/j;->B:I

    if-gtz v8, :cond_f

    goto :goto_3

    :cond_f
    if-ge v5, v1, :cond_10

    if-ge v6, v2, :cond_10

    add-int/2addr v5, v7

    if-gt v5, v1, :cond_10

    add-int/2addr v6, v8

    if-le v6, v2, :cond_14

    :cond_10
    if-gt v7, v1, :cond_11

    if-le v8, v2, :cond_12

    :cond_11
    invoke-virtual {p0}, Lu4/j;->m()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    move-result-object v5

    if-eqz v5, :cond_12

    iget v6, p0, Lu4/j;->A:I

    iget v7, p0, Lu4/j;->B:I

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getMinSpanX()I

    move-result v8

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getMinSpanY()I

    move-result v9

    const-string v10, "span XY exceed current grid. use min span xy "

    const-string v11, " "

    invoke-static {v10, v6, v11, v7, v11}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lu4/p;->k(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getMinSpanX()I

    move-result v6

    iput v6, p0, Lu4/j;->A:I

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getMinSpanY()I

    move-result v5

    iput v5, p0, Lu4/j;->B:I

    :cond_12
    iget v5, p0, Lu4/j;->A:I

    if-gt v5, v1, :cond_15

    iget v1, p0, Lu4/j;->B:I

    if-le v1, v2, :cond_13

    goto :goto_2

    :cond_13
    const-string v1, "request position exceed current grid. so add to empty position"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    const/4 v1, -0x1

    iput v1, p0, Lu4/j;->y:I

    iput v1, p0, Lu4/j;->z:I

    iput-boolean v3, p0, Lu4/p;->r:Z

    :cond_14
    move v3, v4

    goto :goto_5

    :cond_15
    :goto_2
    const-string v1, "invalid span xy"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    goto :goto_5

    :cond_16
    :goto_3
    const-string v1, "request position is not valid"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    goto :goto_5

    :cond_17
    :goto_4
    const-string v1, "exceed page request."

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    :goto_5
    if-eqz v3, :cond_18

    return v0

    :cond_18
    iget p0, p0, Lu4/p;->l:I

    return p0

    :cond_19
    const-string p0, "honeySystemSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final l()V
    .locals 41

    move-object/from16 v7, p0

    invoke-virtual/range {p0 .. p0}, Lu4/j;->m()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-boolean v1, v7, Lu4/p;->r:Z

    if-eqz v1, :cond_1

    iget v1, v7, Lu4/j;->A:I

    const/16 v2, -0x3e7

    if-eq v1, v2, :cond_0

    iget v1, v7, Lu4/j;->B:I

    if-ne v1, v2, :cond_1

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getMinSpanX()I

    move-result v1

    iput v1, v7, Lu4/j;->A:I

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getMinSpanY()I

    move-result v1

    iput v1, v7, Lu4/j;->B:I

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getSupportedSpans()Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    move-result-object v1

    iget v2, v7, Lu4/j;->A:I

    iget v3, v7, Lu4/j;->B:I

    invoke-virtual {v1, v2, v3}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->isAvailableSize(II)Z

    move-result v1

    const/4 v8, -0x2

    if-eqz v1, :cond_a

    iget v1, v7, Lu4/j;->A:I

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getMinSpanX()I

    move-result v2

    if-lt v1, v2, :cond_a

    iget v1, v7, Lu4/j;->B:I

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->getMinSpanY()I

    move-result v0

    if-ge v1, v0, :cond_2

    goto/16 :goto_3

    :cond_2
    iget-object v0, v7, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v0, v1, :cond_3

    const/16 v0, 0x401

    goto :goto_0

    :cond_3
    const/16 v0, 0x400

    :goto_0
    new-instance v9, Landroid/appwidget/AppWidgetHost;

    iget-object v1, v7, Lu4/j;->s:Lu4/q;

    move-object v10, v1

    check-cast v10, Lu4/n;

    iget-object v1, v10, Lu4/n;->e:Landroid/content/Context;

    invoke-direct {v9, v1, v0}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v9}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v15

    iget-object v0, v7, Lu4/j;->u:Landroid/content/ComponentName;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v1, v10, Lu4/n;->e:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v15, v0}, Landroid/appwidget/AppWidgetManager;->bindAppWidgetIdIfAllowed(ILandroid/content/ComponentName;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    iget-object v1, v10, Lu4/n;->e:Landroid/content/Context;

    iget-object v2, v10, Lu4/n;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string v0, "remove widget - "

    invoke-static {v0, v15}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual {v9, v15}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget v1, v7, Lu4/j;->x:I

    iget-object v2, v7, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v7, v1, v2, v0}, Lu4/p;->f(ILcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/ArrayList;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v1

    if-nez v1, :cond_5

    const-string v0, "page is not exist"

    invoke-virtual {v7, v0}, Lu4/p;->k(Ljava/lang/String;)V

    iput v8, v7, Lu4/p;->l:I

    return-void

    :cond_5
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v33

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v10}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v12

    sget-object v13, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v14, 0x0

    const/4 v3, 0x0

    iget-object v4, v7, Lu4/j;->u:Landroid/content/ComponentName;

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_6
    const/4 v4, 0x0

    :goto_2
    move-object/from16 v16, v4

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    iget v4, v7, Lu4/j;->A:I

    move/from16 v26, v4

    iget v4, v7, Lu4/j;->B:I

    move/from16 v27, v4

    const/16 v28, 0x0

    const/16 v29, 0x0

    iget v4, v7, Lu4/j;->y:I

    move/from16 v30, v4

    iget v4, v7, Lu4/j;->z:I

    move/from16 v31, v4

    sget-object v32, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const v39, 0x7c33fcc

    const/16 v40, 0x0

    move-object v11, v2

    move v4, v15

    move-object v15, v3

    move/from16 v17, v4

    invoke-direct/range {v11 .. v40}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v10}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    iput v3, v7, Lu4/p;->o:I

    invoke-virtual/range {p0 .. p0}, Lu4/p;->i()Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v0, "skip to send event to view"

    invoke-virtual {v7, v0}, Lu4/p;->k(Ljava/lang/String;)V

    return-void

    :cond_7
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-string v4, "itemId"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    invoke-virtual {v3, v4, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "containerId"

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    invoke-virtual {v3, v2, v4}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "pageRank"

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v1

    invoke-virtual {v3, v2, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "positionX"

    iget v2, v7, Lu4/j;->y:I

    invoke-virtual {v3, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "positionY"

    iget v2, v7, Lu4/j;->z:I

    invoke-virtual {v3, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "add_by_postposition"

    iget-boolean v2, v7, Lu4/j;->C:Z

    invoke-virtual {v3, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_8

    invoke-static {v0}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v0

    const-string v1, "addedPage"

    invoke-virtual {v3, v1, v0}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    :cond_8
    invoke-virtual {v10}, Lu4/n;->d()Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    sget-object v4, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->ADD_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    invoke-direct {v1, v2, v4, v3}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;-><init>(Lcom/honeyspace/sdk/source/ExternalMethodTarget;Lcom/honeyspace/sdk/source/ExternalMethodActionType;Landroid/os/Bundle;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    iget-object v0, v7, Lu4/j;->u:Landroid/content/ComponentName;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fail bindAppWidget - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lu4/p;->k(Ljava/lang/String;)V

    iput v8, v7, Lu4/p;->l:I

    goto :goto_4

    :cond_a
    :goto_3
    iget-object v0, v7, Lu4/j;->u:Landroid/content/ComponentName;

    iget v1, v7, Lu4/j;->A:I

    iget v2, v7, Lu4/j;->B:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " is not supported "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " x "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " size"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lu4/p;->k(Ljava/lang/String;)V

    iput v8, v7, Lu4/p;->l:I

    :cond_b
    :goto_4
    return-void
.end method

.method public final m()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;
    .locals 4

    iget-object v0, p0, Lu4/j;->w:Landroid/appwidget/AppWidgetProviderInfo;

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/Point;

    iget-object p0, p0, Lu4/j;->s:Lu4/q;

    move-object v2, p0

    check-cast v2, Lu4/n;

    invoke-virtual {v2}, Lu4/n;->h()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    move-object v3, p0

    check-cast v3, Lu4/n;

    invoke-virtual {v3}, Lu4/n;->h()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    sget-object v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->Companion:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;

    check-cast p0, Lu4/n;

    iget-object p0, p0, Lu4/n;->e:Landroid/content/Context;

    invoke-virtual {v2, p0, v0, v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;->fromProviderInfo(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
