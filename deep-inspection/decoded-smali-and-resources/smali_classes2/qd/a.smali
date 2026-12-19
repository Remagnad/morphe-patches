.class public final Lqd/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final h:Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

.field public final i:Lcom/honeyspace/ui/common/CellLayout;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/util/ArrayList;

.field public l:I

.field public final m:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;Lcom/honeyspace/ui/common/CellLayout;)V
    .locals 1

    const-string v0, "parentHoney"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqd/a;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p2, p0, Lqd/a;->h:Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

    iput-object p3, p0, Lqd/a;->i:Lcom/honeyspace/ui/common/CellLayout;

    const-string p1, "SuggestedAppsAdapter"

    iput-object p1, p0, Lqd/a;->j:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lqd/a;->k:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lqd/a;->m:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 44

    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createHoneyIcons : itemCount = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v0, Lqd/a;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    iget-object v2, v0, Lqd/a;->m:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v3, v0, Lqd/a;->i:Lcom/honeyspace/ui/common/CellLayout;

    const/4 v4, 0x1

    invoke-virtual {v3, v1, v4}, Lcom/honeyspace/ui/common/CellLayout;->setGridSize(II)V

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v1, :cond_1

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v5

    new-instance v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    move-object v9, v8

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object v11, v10

    const/4 v13, 0x0

    invoke-direct {v10, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object v12, v10

    invoke-direct {v10, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object v14, v10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v10, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v15, 0x0

    new-instance v10, Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v16, v10

    new-instance v13, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object/from16 v26, v13

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v25, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x7fff

    const/16 v43, 0x0

    const/16 v34, 0x0

    invoke-direct/range {v26 .. v43}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    invoke-direct {v10, v13}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    new-instance v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object/from16 v23, v10

    invoke-static {v5}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v13

    const-string v5, "semOf(0)"

    invoke-static {v13, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, ""

    invoke-direct {v10, v5, v13}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    const/16 v24, 0x0

    const/16 v26, 0x0

    const v27, 0x1dfa8

    const/16 v28, 0x0

    const/4 v10, -0x1

    const/4 v13, 0x0

    invoke-direct/range {v9 .. v28}, Lcom/honeyspace/sdk/source/entity/AppItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILkotlin/jvm/internal/f;)V

    aput-object v8, v7, v4

    invoke-static {v7}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v34

    iget-object v5, v0, Lqd/a;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v31, 0x0

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v32

    const/16 v33, 0x0

    const/16 v35, 0x5

    const/16 v36, 0x0

    move-object/from16 v30, v5

    invoke-static/range {v30 .. v36}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-interface {v5}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3, v7, v6}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    :cond_0
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    const/4 v5, 0x0

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lqd/a;->j:Ljava/lang/String;

    return-object p0
.end method
