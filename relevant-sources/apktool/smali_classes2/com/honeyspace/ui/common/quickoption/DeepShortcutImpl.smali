.class public final Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/quickoption/DeepShortcut;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private callOnClick:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private callOnStartDrag:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field public clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private iconSize:I

.field private final saLogging:Lcom/honeyspace/common/log/SALogging;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/log/SALogging;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p6, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p7, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->saLogging:Lcom/honeyspace/common/log/SALogging;

    const-string p1, "DeepShortcut"

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->tag:Ljava/lang/String;

    const/16 p1, 0x64

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->iconSize:I

    sget-object p1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$callOnStartDrag$1;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$callOnStartDrag$1;

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->callOnStartDrag:Lum/a;

    sget-object p1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$callOnClick$1;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$callOnClick$1;

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->callOnClick:Lum/a;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->setIconSizeUpdateHandler()V

    return-void
.end method

.method public static final synthetic access$getIconSize$p(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->iconSize:I

    return p0
.end method

.method public static final synthetic access$getSaLogging$p(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;)Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->saLogging:Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method public static final synthetic access$setIconSize$p(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->iconSize:I

    return-void
.end method

.method private final createDragIcon(ILandroid/graphics/drawable/Drawable;Ljava/lang/String;)Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 20

    new-instance v0, Lcom/honeyspace/ui/common/iconview/IconView;

    move-object/from16 v1, p0

    iget-object v1, v1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->context:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/IconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setItemId(I)V

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    move-object/from16 v1, p3

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setLabel(Ljava/lang/String;)V

    new-instance v15, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v1, v15

    const/16 v2, 0xa7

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

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v19, v15

    move/from16 v15, v16

    const/16 v17, 0x7ffe

    const/16 v18, 0x0

    invoke-direct/range {v1 .. v18}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    return-object v0
.end method

.method private final createShortcutItem(Landroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;
    .locals 20

    new-instance v19, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iget-object v1, v1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v1

    new-instance v3, Landroidx/lifecycle/MutableLiveData;

    move-object v2, v3

    move-object/from16 v4, p2

    invoke-direct {v3, v4}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    move-object v3, v4

    invoke-virtual/range {p1 .. p1}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-direct {v4, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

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

    sget-object v14, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    move-object/from16 v15, p1

    invoke-virtual {v14, v15}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getIntent(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object v14

    const/4 v4, 0x0

    invoke-virtual {v14, v4}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v4

    move-object v14, v4

    const-string v5, "ShortcutKey.getIntent(this).toUri(0)"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    move-object v15, v4

    const-string v5, "userHandle"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v16, 0x0

    const v17, 0x9ff8

    const/16 v18, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v18}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/os/UserHandle;Landroid/os/PersistableBundle;ILkotlin/jvm/internal/f;)V

    return-object v19
.end method

.method private final getIconSupplier(Landroid/content/pm/ShortcutInfo;)Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;
    .locals 12

    new-instance v11, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->context:Landroid/content/Context;

    sget-object v0, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getShortcutKey(Landroid/content/pm/ShortcutInfo;)Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    move-result-object v2

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->iconSize:I

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v5, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v6, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xc0

    const/4 v10, 0x0

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;ILkotlin/jvm/internal/f;)V

    return-object v11
.end method

.method private final getIconWithAppIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->getIconSupplier(Landroid/content/pm/ShortcutInfo;)Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private final setIconSizeUpdateHandler()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "UpdateWorkspaceIconSize"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$setIconSizeUpdateHandler$1;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$setIconSizeUpdateHandler$1;-><init>(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method


# virtual methods
.method public final getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "clipDataHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onStartClick(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->callOnClick:Lum/a;

    return-void
.end method

.method public onStartDrag(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->callOnStartDrag:Lum/a;

    return-void
.end method

.method public final setClipDataHelper(Lcom/honeyspace/ui/common/drag/ClipDataHelper;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    return-void
.end method

.method public startClick()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->callOnClick:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public startDrag(Landroid/view/View;Landroid/content/pm/ShortcutInfo;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "target"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "shortcutInfo"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startDrag, "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {v0, v2}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->getIconWithAppIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->createShortcutItem(Landroid/content/pm/ShortcutInfo;Landroid/graphics/drawable/Drawable;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getId()I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v5

    const-string v7, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v5, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/String;

    invoke-direct {v0, v4, v3, v5}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->createDragIcon(ILandroid/graphics/drawable/Drawable;Ljava/lang/String;)Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v5

    new-instance v4, Landroid/content/ClipDescription;

    const-string v7, "text/vnd.android.intent"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "add_icon_from_task_bar"

    invoke-direct {v4, v8, v7}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    const-string v8, "android.intent.extra.USER"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    new-instance v12, Landroid/content/ClipData;

    new-instance v8, Landroid/content/ClipData$Item;

    invoke-direct {v8, v7}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    invoke-direct {v12, v4, v8}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setClipDataView(Landroid/view/View;)V

    new-instance v13, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$shadowBuilder$1;

    invoke-direct {v13, v5, v0, v3}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$shadowBuilder$1;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v14, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/16 v22, 0x0

    const/4 v11, 0x0

    move-object v4, v14

    invoke-direct/range {v4 .. v11}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static {v14}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    new-instance v5, Lcom/honeyspace/ui/common/drag/DragType;

    const/16 v16, 0x0

    const/16 v17, 0x0

    sget-object v18, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1b

    move-object v15, v5

    invoke-direct/range {v15 .. v22}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v6, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;

    invoke-direct {v6, v0, v2}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl$startDrag$dragInfo$1;-><init>(Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;Landroid/content/pm/ShortcutInfo;)V

    const/16 v19, 0x4

    move-object v14, v3

    move-object v15, v4

    move-object/from16 v16, v5

    move-object/from16 v18, v6

    invoke-direct/range {v14 .. v20}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->getClipDataHelper()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setDragInfo(Lcom/honeyspace/ui/common/drag/DragInfo;)V

    const/16 v2, 0x300

    invoke-virtual {v1, v12, v13, v3, v2}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    iget-object v0, v0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;->callOnStartDrag:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method
