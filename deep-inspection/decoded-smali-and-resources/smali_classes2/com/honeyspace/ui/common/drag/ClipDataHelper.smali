.class public final Lcom/honeyspace/ui/common/drag/ClipDataHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/ClipDataHelper$Companion;,
        Lcom/honeyspace/ui/common/drag/ClipDataHelper$WhenMappings;
    }
.end annotation


# static fields
.field public static final ADD_ICON_LABEL:Ljava/lang/String; = "add_icon_from_task_bar"

.field public static final ADD_SHORTCUT_LABEL:Ljava/lang/String; = "add_shortcut_from_add_item_activity"

.field public static final ADD_WIDGET_LABEL:Ljava/lang/String; = "add_widget_from_add_item_activity"

.field public static final CHECK_MAIN_ACTIVITY:Ljava/lang/String; = "check_main_activity"

.field public static final Companion:Lcom/honeyspace/ui/common/drag/ClipDataHelper$Companion;

.field private static final DEFAULT_SPAN_SIZE:I


# instance fields
.field private final applicationContext:Landroid/content/Context;

.field private clipDataView:Landroid/view/View;

.field private clipdataInfo:Lcom/honeyspace/ui/common/drag/DragInfo;

.field private final honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field private final pinItemRequestHolder:Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

.field private final shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->Companion:Lcom/honeyspace/ui/common/drag/ClipDataHelper$Companion;

    const/4 v0, 0x1

    sput v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->DEFAULT_SPAN_SIZE:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "applicationContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pinItemRequestHolder"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->applicationContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object p3, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p4, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->pinItemRequestHolder:Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    const-string p1, "ClipDataHelper"

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->tag:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$cancelCallBack(Lcom/honeyspace/ui/common/drag/ClipDataHelper;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->cancelCallBack(Z)V

    return-void
.end method

.method public static final synthetic access$successCallBack(Lcom/honeyspace/ui/common/drag/ClipDataHelper;Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->successCallBack(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-void
.end method

.method private final cancelCallBack(Z)V
    .locals 0

    const-string p1, "Pin Item drop cancelled"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->pinItemRequestHolder:Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->clearRequest()V

    return-void
.end method

.method public static synthetic clearDragItem$default(Lcom/honeyspace/ui/common/drag/ClipDataHelper;Lcom/honeyspace/sdk/HoneyType;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    sget-object p1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clearDragItem(Lcom/honeyspace/sdk/HoneyType;)V

    return-void
.end method

.method private final isMainActivity(Landroid/view/DragEvent;)Z
    .locals 0

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p0

    const/4 p1, 0x1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/ClipDescription;->getExtras()Landroid/os/PersistableBundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string p1, "check_main_activity"

    invoke-virtual {p0, p1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    :cond_0
    return p1
.end method

.method private final isPendingShortcutItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z
    .locals 0

    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p0, :cond_0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final makeEmptyItem(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;
    .locals 10

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "add_shortcut_from_add_item_activity"

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    const-string v0, "add_icon_from_task_bar"

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return-object p0

    :cond_1
    :goto_0
    new-instance p1, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v8, Lcom/honeyspace/ui/common/drag/DragItem;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipDataView:Landroid/view/View;

    new-instance p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;

    const/4 v3, 0x0

    sget v5, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->DEFAULT_SPAN_SIZE:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v2, p0

    move v4, v5

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/sdk/source/entity/EmptyItem;-><init>(IIIILkotlin/jvm/internal/f;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1c

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static {v8}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance p0, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v5, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    const/4 v6, 0x0

    const/16 v8, 0x1b

    const/4 v9, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v9}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V

    return-object p1
.end method

.method private final makePendingItem(Ljava/lang/String;)Lcom/honeyspace/ui/common/drag/DragInfo;
    .locals 12

    sget-object v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->Companion:Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, p1, v1, v2, v3}, Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;->getItem$default(Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;Ljava/lang/String;ZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object v6

    if-eqz v6, :cond_0

    const/4 p1, 0x1

    invoke-virtual {v6, p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setWidgetFromAddItemActivity(Z)V

    new-instance p1, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragItem;

    iget-object v5, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipDataView:Landroid/view/View;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/4 v11, 0x0

    move-object v4, v0

    invoke-direct/range {v4 .. v11}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v9, Lcom/honeyspace/ui/common/drag/DragType;

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v4, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1b

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v1, Lcom/honeyspace/ui/common/drag/ClipDataHelper$makePendingItem$1$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/drag/ClipDataHelper$makePendingItem$1$1;-><init>(Ljava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/ui/common/drag/ClipDataHelper$makePendingItem$1$2;

    invoke-direct {v2, p0}, Lcom/honeyspace/ui/common/drag/ClipDataHelper$makePendingItem$1$2;-><init>(Ljava/lang/Object;)V

    invoke-direct {p1, v0, v9, v1, v2}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    return-object p1

    :cond_0
    return-object v3
.end method

.method private final makeShortcutItem(Landroid/content/Intent;)Lcom/honeyspace/ui/common/drag/DragInfo;
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    const-string v3, "userid"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/UserHandleWrapper;->getMyUserId()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    invoke-virtual {v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getShortcutKey(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v4, v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {v4, v3}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutInfo(Lcom/honeyspace/sdk/source/entity/ShortcutKey;)Landroid/content/pm/ShortcutInfo;

    move-result-object v3

    if-eqz v3, :cond_0

    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v4, v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->applicationContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {v5, v3}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-direct {v7, v4, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    new-instance v23, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object/from16 v4, v23

    iget-object v5, v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v5

    new-instance v8, Landroidx/lifecycle/MutableLiveData;

    move-object v6, v8

    invoke-direct {v8, v7}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v8, Landroidx/lifecycle/MutableLiveData;

    move-object v7, v8

    invoke-virtual {v3}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v9

    invoke-direct {v8, v9}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v18, v1

    const-string v8, "intent.toUri(0)"

    invoke-static {v1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/pm/ShortcutInfo;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v20

    const/16 v21, 0x1ff8

    const/16 v22, 0x0

    move-object/from16 v19, v2

    const/4 v8, 0x0

    invoke-direct/range {v4 .. v22}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    new-instance v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v2, Lcom/honeyspace/ui/common/drag/DragItem;

    iget-object v9, v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipDataView:Landroid/view/View;

    const/4 v13, 0x0

    const/16 v14, 0x1c

    move-object v8, v2

    move-object/from16 v10, v23

    invoke-direct/range {v8 .. v15}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static {v2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v25

    new-instance v26, Lcom/honeyspace/ui/common/drag/DragType;

    const/4 v3, 0x0

    const/4 v4, 0x0

    sget-object v5, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1b

    const/4 v9, 0x0

    move-object/from16 v2, v26

    invoke-direct/range {v2 .. v9}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0xc

    const/16 v30, 0x0

    move-object/from16 v24, v1

    invoke-direct/range {v24 .. v30}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V

    return-object v1

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private final successCallBack(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz p2, :cond_0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result p2

    const/4 v0, -0x1

    if-eq p2, v0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Pin Widget drop success with widget id "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->pinItemRequestHolder:Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "appWidgetId"

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetId()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->acceptRequest(Landroid/os/Bundle;)V

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->pinItemRequestHolder:Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->clearRequest()V

    return-void
.end method


# virtual methods
.method public final clearDragInfo()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipDataView:Landroid/view/View;

    return-void
.end method

.method public final clearDragItem(Lcom/honeyspace/sdk/HoneyType;)V
    .locals 5

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipdataInfo:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/drag/DragItem;->from(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v1

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/common/drag/DragItem;->from(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/drag/DragItem;->from(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipdataInfo:Lcom/honeyspace/ui/common/drag/DragInfo;

    :cond_1
    return-void
.end method

.method public final getClipDataView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipDataView:Landroid/view/View;

    return-object p0
.end method

.method public final getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "add_widget_from_add_item_activity"

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipDescription;->getMimeTypeCount()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/content/ClipDescription;->getMimeType(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "event.clipDescription.getMimeType(0)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->makePendingItem(Ljava/lang/String;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipData()Landroid/content/ClipData;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/content/ClipData;->semGetItems()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipData$Item;

    invoke-virtual {v1}, Landroid/content/ClipData$Item;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    const-string v3, "add_shortcut_from_add_item_activity"

    invoke-static {v3, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->makeShortcutItem(Landroid/content/Intent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p0

    return-object p0

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipdataInfo:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->makeEmptyItem(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isInterestingData(Landroid/view/DragEvent;Lcom/honeyspace/sdk/HoneyType;)Z
    .locals 7

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const-string v0, "add_shortcut_from_add_item_activity"

    const-string v1, "text/vnd.android.intent"

    const-string v2, "Icon is not main activity"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq p2, v3, :cond_8

    const/4 v5, 0x2

    if-eq p2, v5, :cond_0

    const/4 v5, 0x3

    if-eq p2, v5, :cond_0

    return v4

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isMainActivity(Landroid/view/DragEvent;)Z

    move-result p2

    if-nez p2, :cond_1

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v4

    :cond_1
    invoke-virtual {p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object p2

    instance-of v2, p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 v5, 0x0

    if-eqz v2, :cond_2

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragInfo;

    goto :goto_0

    :cond_2
    move-object p2, v5

    :goto_0
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isInterestingData local: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    instance-of p1, p1, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-nez p1, :cond_4

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isPendingShortcutItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    move v3, v4

    :cond_4
    :goto_1
    return v3

    :cond_5
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "isInterestingData clip: "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    return v3

    :cond_6
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipdataInfo:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/DragItem;

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    :cond_7
    instance-of p0, v5, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p0, :cond_d

    return v3

    :cond_8
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isMainActivity(Landroid/view/DragEvent;)Z

    move-result p2

    if-nez p2, :cond_9

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v4

    :cond_9
    invoke-virtual {p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p0, :cond_a

    return v3

    :cond_a
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p0

    if-eqz p0, :cond_d

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    return v3

    :cond_b
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    const-string p2, "add_widget_from_add_item_activity"

    invoke-static {p2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    return v3

    :cond_c
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    const-string p1, "add_icon_from_task_bar"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    return v3

    :cond_d
    return v4
.end method

.method public final setClipDataView(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipDataView:Landroid/view/View;

    return-void
.end method

.method public final setDragInfo(Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 1

    const-string v0, "dragInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clipdataInfo:Lcom/honeyspace/ui/common/drag/DragInfo;

    return-void
.end method
