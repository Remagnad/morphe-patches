.class public final Lcom/honeyspace/ui/common/model/IconItemDataCreator;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final badgeDataSource:Lcom/honeyspace/sdk/source/BadgeDataSource;

.field private final context:Landroid/content/Context;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/BadgeDataSource;Landroid/content/Context;)V
    .locals 1
    .param p3    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "honeySystemSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "badgeDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->badgeDataSource:Lcom/honeyspace/sdk/source/BadgeDataSource;

    iput-object p3, p0, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->context:Landroid/content/Context;

    return-void
.end method

.method public static synthetic createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 6

    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_0

    const/4 p3, 0x0

    :cond_0
    move-object v3, p3

    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_1

    const/4 p4, 0x0

    :cond_1
    move v4, p4

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v5, p5

    .line 2
    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem(ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILjava/lang/String;ILcom/honeyspace/sdk/source/entity/IconStyle;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 6

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    const/4 p4, 0x0

    :cond_0
    move-object v4, p4

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v5, p5

    .line 1
    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem(ILjava/lang/String;ILcom/honeyspace/sdk/source/entity/IconStyle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;
    .locals 9

    move/from16 v0, p11

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    move v1, p2

    :goto_0
    and-int/lit8 v2, v0, 0x4

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    move-object v2, v3

    goto :goto_1

    :cond_1
    move-object v2, p3

    :goto_1
    and-int/lit8 v4, v0, 0x8

    if-eqz v4, :cond_2

    const-string v4, ""

    goto :goto_2

    :cond_2
    move-object v4, p4

    :goto_2
    and-int/lit8 v5, v0, 0x10

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    move-object v3, p5

    :goto_3
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_4

    const/4 v5, 0x0

    goto :goto_4

    :cond_4
    move v5, p6

    :goto_4
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_5

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    goto :goto_5

    :cond_5
    move-object/from16 v6, p7

    :goto_5
    and-int/lit16 v7, v0, 0x80

    if-eqz v7, :cond_6

    sget-object v7, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/UserHandleWrapper;->getMyUserId()I

    move-result v7

    goto :goto_6

    :cond_6
    move/from16 v7, p8

    :goto_6
    and-int/lit16 v8, v0, 0x100

    if-eqz v8, :cond_7

    sget-object v8, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createFolderItem$1;->INSTANCE:Lcom/honeyspace/ui/common/model/IconItemDataCreator$createFolderItem$1;

    goto :goto_7

    :cond_7
    move-object/from16 v8, p9

    :goto_7
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_8

    sget-object v0, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createFolderItem$2;->INSTANCE:Lcom/honeyspace/ui/common/model/IconItemDataCreator$createFolderItem$2;

    goto :goto_8

    :cond_8
    move-object/from16 v0, p10

    :goto_8
    move-object p2, p0

    move p3, p1

    move p4, v1

    move-object p5, v2

    move-object p6, v4

    move-object/from16 p7, v3

    move/from16 p8, v5

    move-object/from16 p9, v6

    move/from16 p10, v7

    move-object/from16 p11, v8

    move-object/from16 p12, v0

    invoke-virtual/range {p2 .. p12}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem(IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final createAppItem(ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Lcom/honeyspace/sdk/source/entity/IconStyle;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p5

    instance-of v3, v2, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;

    iget v4, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->label:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->label:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;

    invoke-direct {v3, v0, v2}, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;-><init>(Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 2
    iget v5, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->label:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget v0, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->I$0:I

    iget-object v1, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->L$2:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    iget-object v4, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->L$1:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v3, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v15, v4

    move-object/from16 v23, v2

    move v2, v0

    move-object v0, v3

    move-object/from16 v3, v23

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    .line 3
    iget-object v2, v0, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v2

    iput-object v0, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->L$1:Ljava/lang/Object;

    move-object/from16 v5, p3

    iput-object v5, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->L$2:Ljava/lang/Object;

    move/from16 v7, p1

    iput v7, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->I$0:I

    iput v6, v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator$createAppItem$2;->label:I

    const/4 v6, 0x0

    move/from16 v8, p4

    invoke-interface {v2, v1, v6, v8, v3}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_3

    return-object v4

    :cond_3
    move-object v15, v1

    move-object v3, v2

    move-object v1, v5

    move v2, v7

    .line 4
    :goto_1
    check-cast v3, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    .line 5
    new-instance v21, Lcom/honeyspace/sdk/source/entity/AppItem;

    .line 6
    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v6, v0, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v8

    goto :goto_2

    :cond_4
    move-object v8, v7

    :goto_2
    invoke-direct {v5, v6, v8}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {v4, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    .line 7
    new-instance v14, Landroidx/lifecycle/MutableLiveData;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v7

    :cond_5
    invoke-direct {v14, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v5, 0x0

    .line 8
    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    move-object v6, v3

    iget-object v0, v0, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->badgeDataSource:Lcom/honeyspace/sdk/source/BadgeDataSource;

    invoke-interface {v0, v15}, Lcom/honeyspace/sdk/source/BadgeDataSource;->get(Lcom/honeyspace/sdk/source/entity/ComponentKey;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v3, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v7, 0x0

    .line 9
    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    move-object v8, v0

    invoke-direct {v0, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v0, 0x0

    move-object/from16 v22, v14

    move-object v14, v0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const v19, 0x1dfa8

    const/16 v20, 0x0

    move-object/from16 v1, v21

    move-object v3, v4

    move-object/from16 v4, v22

    .line 10
    invoke-direct/range {v1 .. v20}, Lcom/honeyspace/sdk/source/entity/AppItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/ArrayList;ZIILkotlin/jvm/internal/f;)V

    return-object v21
.end method

.method public final createAppItem(ILjava/lang/String;ILcom/honeyspace/sdk/source/entity/IconStyle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "I",
            "Lcom/honeyspace/sdk/source/entity/IconStyle;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-direct {v2, p2, p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move-object v3, p4

    move-object v5, p5

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final createFolderItem(IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;)Lcom/honeyspace/sdk/source/entity/FolderItem;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/source/entity/IconStyle;",
            "I",
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/IconItem;",
            "Ljava/lang/Integer;",
            ">;I",
            "Lum/c;",
            "Lum/e;",
            ")",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;"
        }
    .end annotation

    move-object/from16 v0, p9

    move-object/from16 v1, p10

    const-string v2, "children"

    move-object/from16 v6, p7

    invoke-static {v6, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "labelChangedCallback"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "folderRemoveCallback"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-interface/range {p7 .. p7}, Ljava/util/Map;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface/range {p7 .. p7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    instance-of v7, v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v7, :cond_1

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v9, v4

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/IconState;->isGrayOrDimState()Z

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_3

    goto :goto_3

    :cond_3
    move v8, v4

    :goto_3
    if-eqz v8, :cond_4

    goto :goto_4

    :cond_4
    move-object/from16 v7, p0

    iget-object v8, v7, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->badgeDataSource:Lcom/honeyspace/sdk/source/BadgeDataSource;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v10

    invoke-interface {v8, v10}, Lcom/honeyspace/sdk/source/BadgeDataSource;->get(Lcom/honeyspace/sdk/source/entity/ComponentKey;)I

    move-result v8

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getBadgeCount()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    add-int/2addr v9, v8

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    :goto_4
    move-object/from16 v7, p0

    goto :goto_2

    :cond_6
    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    move-object v5, v2

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v2, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    move-object v7, v2

    move-object/from16 v3, p3

    invoke-direct {v2, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    move-object v8, v2

    move-object/from16 v3, p4

    invoke-direct {v2, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    move-object v10, v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v2, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    move-object v12, v2

    move-object/from16 v3, p5

    invoke-direct {v2, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-object v3, v2

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const v23, 0x67ea0

    const/16 v24, 0x0

    move/from16 v4, p1

    move/from16 v6, p6

    move/from16 v19, p8

    move-object/from16 v20, p7

    invoke-direct/range {v3 .. v24}, Lcom/honeyspace/sdk/source/entity/FolderItem;-><init>(ILandroidx/lifecycle/MutableLiveData;ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;ILjava/util/Map;Landroidx/lifecycle/MutableLiveData;Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->setLabelChanged(Lum/c;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->setRemoveFolder(Lum/e;)V

    return-object v2
.end method

.method public final createPairItem(ILjava/lang/String;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;
    .locals 18

    move/from16 v1, p1

    move-object/from16 v14, p2

    const-string v0, "data"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v17, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-object/from16 v0, v17

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v15, 0x1ffe

    const/16 v16, 0x0

    invoke-direct/range {v0 .. v16}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    return-object v17
.end method
