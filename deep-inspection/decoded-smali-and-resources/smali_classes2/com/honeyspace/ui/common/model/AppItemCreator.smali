.class public final Lcom/honeyspace/ui/common/model/AppItemCreator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private allowPackagesToNonMainActivity:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public containerDataRetriever:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public context:Landroid/content/Context;
    .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public denyIconDataSource:Lcom/honeyspace/sdk/database/DenyIconDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public iconItemDataCreator:Lcom/honeyspace/ui/common/model/IconItemDataCreator;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private installSessionMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/honeyspace/sdk/source/entity/PackageKey;",
            "Landroid/content/pm/PackageInstaller$SessionInfo;",
            ">;"
        }
    .end annotation
.end field

.field public omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public scope:Lkotlinx/coroutines/CoroutineScope;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "AppItemCreator"

    iput-object v0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->tag:Ljava/lang/String;

    return-void
.end method

.method public static synthetic create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 9

    and-int/lit8 v0, p7, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move v6, v1

    goto :goto_0

    :cond_0
    move v6, p4

    :goto_0
    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_1

    move v7, v1

    goto :goto_1

    :cond_1
    move v7, p5

    :goto_1
    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v8, p6

    invoke-virtual/range {v2 .. v8}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create(ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private final getReplacedComponent(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;)",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/model/AppItemCreator;->isSingleComponent(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v1, p3

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v1, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v0, p3

    :cond_1
    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    :cond_2
    return-object v0
.end method

.method private final getSessionInfo(Ljava/lang/String;)Landroid/content/pm/PackageInstaller$SessionInfo;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-static {p1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fail to get sessionInfo with "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->installSessionMap:Ljava/util/HashMap;

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getInstallSessionHelper()Lcom/honeyspace/ui/common/InstallSessionHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/InstallSessionHelper;->getActiveSessions()Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->installSessionMap:Ljava/util/HashMap;

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->installSessionMap:Ljava/util/HashMap;

    if-eqz p0, :cond_3

    new-instance p1, Lcom/honeyspace/sdk/source/entity/PackageKey;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    const-string v2, "myUserHandle()"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v1, v0}, Lcom/honeyspace/sdk/source/entity/PackageKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/PackageInstaller$SessionInfo;

    return-object p0

    :cond_3
    return-object v0
.end method

.method public static synthetic getValidComponentKey$default(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 7

    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_0

    const/4 p5, 0x0

    :cond_0
    move v5, p5

    and-int/lit8 p5, p7, 0x20

    if-eqz p5, :cond_1

    const/4 p6, 0x1

    :cond_1
    move v6, p6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getValidComponentKey(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZZ)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    return-object p0
.end method

.method private final isSingleComponent(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;)Z"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v2, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContainerDataRetriever()Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;->getAllComponentsInDB()Ljava/util/List;

    move-result-object p0

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v3, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p3, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p0

    if-ne p0, v1, :cond_4

    move v0, v1

    :cond_4
    return v0
.end method

.method private final setDenyListIconInfo(Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[setDenyListIconInfo] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    sget-object v1, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->stateOf(I)Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->setLabel(Landroidx/lifecycle/MutableLiveData;)V

    new-instance v0, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-direct {v2, p0, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/16 p0, 0x10

    invoke-virtual {v1, v2, p0}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-direct {v0, p0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIcon(Landroidx/lifecycle/MutableLiveData;)V

    return-void
.end method

.method private final setSmartSwitchRestoredInfo(Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 5

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getSessionInfo(Ljava/lang/String;)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[setSmartSwitchRestoredInfo] "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    iget-object v2, v0, Landroid/content/pm/PackageInstaller$SessionInfo;->appLabel:Ljava/lang/CharSequence;

    if-nez v2, :cond_0

    const-string v2, ""

    :cond_0
    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setLabel(Landroidx/lifecycle/MutableLiveData;)V

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_1
    invoke-direct {v3, v4, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/16 v0, 0x10

    invoke-virtual {v2, v3, v0}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {v1, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIcon(Landroidx/lifecycle/MutableLiveData;)V

    :cond_2
    sget-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/common/utils/BnrUtils;->needKeepDummyItem(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[setSmartSwitchRestoredInfo] keep dummy "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Landroidx/lifecycle/MutableLiveData;

    sget-object p2, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-direct {p0, p2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    :cond_3
    return-void
.end method


# virtual methods
.method public final create(ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "ZZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object v0, p0

    move-object/from16 v1, p6

    instance-of v2, v1, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;

    iget v3, v2, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->label:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;

    invoke-direct {v2, p0, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;-><init>(Lcom/honeyspace/ui/common/model/AppItemCreator;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v8, v2

    iget-object v1, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v3, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->label:I

    const/4 v11, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v11, :cond_1

    iget-boolean v0, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->Z$0:Z

    iget-object v2, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->L$2:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v3, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v4, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v13, v0

    move-object v12, v2

    move-object v0, v4

    move-object v14, v3

    move-object v3, v1

    move-object v1, v14

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getIconItemDataCreator()Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x0

    iput-object v0, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p2

    iput-object v1, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->L$1:Ljava/lang/Object;

    move-object/from16 v12, p3

    iput-object v12, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->L$2:Ljava/lang/Object;

    move/from16 v13, p4

    iput-boolean v13, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->Z$0:Z

    iput v11, v8, Lcom/honeyspace/ui/common/model/AppItemCreator$create$1;->label:I

    move/from16 v4, p1

    move-object/from16 v5, p3

    move/from16 v7, p5

    invoke-static/range {v3 .. v10}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_3

    return-object v2

    :cond_3
    :goto_1
    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v8, v5

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {v12, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->isSuspended()Z

    move-result v8

    if-eqz v8, :cond_5

    move v8, v11

    goto :goto_2

    :cond_5
    move v8, v7

    :goto_2
    if-eqz v8, :cond_4

    goto :goto_3

    :cond_6
    move-object v5, v6

    :goto_3
    check-cast v5, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    if-eqz v5, :cond_7

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-direct {v4, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    :cond_7
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/PackageSource;->isSafeMode()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v2, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    sget-object v5, Lcom/honeyspace/sdk/source/entity/IconState;->APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-direct {v4, v5}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    :cond_8
    if-eqz v1, :cond_1c

    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(I)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v2, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    invoke-interface {v2, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->replaceComponent(Lcom/honeyspace/sdk/HoneySystemSource;)Z

    move-result v2

    if-eqz v2, :cond_a

    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "create, promisedState but already installed - "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    new-instance v4, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v4, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_a
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v2

    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->OMC_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    if-ne v2, v4, :cond_e

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_d

    :cond_b
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getOmcOperator()Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    move-result-object v2

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->getIconInfo(Ljava/lang/String;)Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;

    move-result-object v2

    if-nez v2, :cond_c

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setIcon(Landroid/graphics/Bitmap;)V

    goto :goto_4

    :cond_c
    invoke-virtual {v2}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setIcon(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator$IconTitleValue;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setTitle(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_d
    :goto_4
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getOmcOperator()Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    move-result-object v2

    invoke-virtual {v2, v3, v1}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;->setOMCIconInfo(Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto/16 :goto_a

    :cond_e
    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->AUTOINSTALL:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    if-ne v2, v4, :cond_12

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_f

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_11

    :cond_f
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getSessionInfo(Ljava/lang/String;)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object v2

    if-nez v2, :cond_10

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setIcon(Landroid/graphics/Bitmap;)V

    goto :goto_5

    :cond_10
    invoke-virtual {v2}, Landroid/content/pm/PackageInstaller$SessionInfo;->getAppIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setIcon(Landroid/graphics/Bitmap;)V

    iget-object v2, v2, Landroid/content/pm/PackageInstaller$SessionInfo;->appLabel:Ljava/lang/CharSequence;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setTitle(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_11
    :goto_5
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getAutoInstallsLayout()Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    move-result-object v2

    invoke-virtual {v2, v3, v1}, Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;->setPAIIconInfo(Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto/16 :goto_a

    :cond_12
    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    if-ne v2, v4, :cond_13

    invoke-direct {v0, v3, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator;->setSmartSwitchRestoredInfo(Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto/16 :goto_a

    :cond_13
    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_NONE_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    if-ne v2, v4, :cond_14

    :goto_6
    move v4, v11

    goto :goto_7

    :cond_14
    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_PLAY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    if-ne v2, v4, :cond_15

    goto :goto_6

    :cond_15
    move v4, v7

    :goto_7
    if-eqz v4, :cond_16

    goto :goto_8

    :cond_16
    sget-object v4, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    if-ne v2, v4, :cond_17

    goto :goto_8

    :cond_17
    move v11, v7

    :goto_8
    if-eqz v11, :cond_1b

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_18

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1a

    :cond_18
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getDenyIconDataSource()Lcom/honeyspace/sdk/database/DenyIconDataSource;

    move-result-object v2

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "componentKey.componentName.flattenToShortString()"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Lcom/honeyspace/sdk/database/DenyIconDataSource;->getDenyIconData(Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/DenyIconData;

    move-result-object v2

    if-nez v2, :cond_19

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setIcon(Landroid/graphics/Bitmap;)V

    goto :goto_9

    :cond_19
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setIcon(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getLabel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setTitle(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_1a
    :goto_9
    invoke-direct {v0, v3, v1}, Lcom/honeyspace/ui/common/model/AppItemCreator;->setDenyListIconInfo(Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto :goto_a

    :cond_1b
    sget-object v1, Lcom/honeyspace/sdk/source/entity/IconState;->SD_CARD_UNMOUNTED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v4

    if-ne v2, v4, :cond_1c

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {v2, v1}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    :cond_1c
    :goto_a
    if-eqz v13, :cond_1d

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getDefaultDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    const/4 v2, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/model/AppItemCreator$create$5;

    invoke-direct {v4, v3, v6}, Lcom/honeyspace/ui/common/model/AppItemCreator$create$5;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object p0, v1

    move-object/from16 p1, v0

    move-object/from16 p2, v2

    move-object/from16 p3, v4

    move/from16 p4, v5

    move-object/from16 p5, v6

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1d
    return-object v3
.end method

.method public final getAutoInstallsLayout()Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "autoInstallsLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getContainerDataRetriever()Lcom/honeyspace/ui/common/model/ContainerDataRetriever;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->containerDataRetriever:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "containerDataRetriever"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->context:Landroid/content/Context;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "context"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDefaultDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "defaultDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDenyIconDataSource()Lcom/honeyspace/sdk/database/DenyIconDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->denyIconDataSource:Lcom/honeyspace/sdk/database/DenyIconDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "denyIconDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySystemSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getIconItemDataCreator()Lcom/honeyspace/ui/common/model/IconItemDataCreator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->iconItemDataCreator:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "iconItemDataCreator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getInstallSessionHelper()Lcom/honeyspace/ui/common/InstallSessionHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "installSessionHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getOmcOperator()Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "omcOperator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->scope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "scope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getValidComponentKey(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZZ)Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;ZZ)",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;"
        }
    .end annotation

    const-string v0, "itemData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "logTag"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "activeItems"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hiddenItems"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p0

    const-string p3, " app has no component"

    invoke-virtual {p2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-object v1

    :cond_0
    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v3

    invoke-direct {v2, v0, v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    invoke-interface {p3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result p2

    sget-object p3, Lcom/honeyspace/sdk/source/entity/IconState;->SD_CARD_UNMOUNTED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p3

    if-eq p2, p3, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result p2

    sget-object p3, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p3

    if-ne p2, p3, :cond_2

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[getValidComponentKey] item is activated : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    :cond_2
    return-object v2

    :cond_3
    sget-object v3, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(I)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result p3

    sget-object p4, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p4

    if-ne p3, p4, :cond_5

    sget-object p3, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p4, p5}, Lcom/honeyspace/common/utils/BnrUtils;->needKeepDummyItem(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[getValidComponentKey] keep dummy item : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v2

    :cond_4
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getSessionInfo(Ljava/lang/String;)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object p3

    if-nez p3, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p0

    const-string p3, " session info is null"

    invoke-virtual {p2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-object v1

    :cond_5
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[getValidComponentKey] with "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v2

    :cond_6
    if-nez p5, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p5

    invoke-interface {p5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p5

    invoke-interface {p5}, Lcom/honeyspace/sdk/source/PackageSource;->isSafeMode()Z

    move-result p5

    if-nez p5, :cond_8

    iget-object p5, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->allowPackagesToNonMainActivity:Ljava/util/List;

    if-nez p5, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContext()Landroid/content/Context;

    move-result-object p5

    invoke-virtual {p5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    sget v3, Lcom/honeyspace/ui/common/R$array;->allow_pkg_to_non_main_activity:I

    invoke-virtual {p5, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p5

    const-string v3, "context.resources.getStr\u2026ctivity\n                )"

    invoke-static {p5, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p5}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    iput-object p5, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->allowPackagesToNonMainActivity:Ljava/util/List;

    :cond_7
    iget-object p5, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->allowPackagesToNonMainActivity:Ljava/util/List;

    if-eqz p5, :cond_8

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/utils/EncryptionUtils;->stringToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p5, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p5

    invoke-interface {p5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p5

    invoke-interface {p5, v2}, Lcom/honeyspace/sdk/source/PackageSource;->isComponentExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result p5

    if-eqz p5, :cond_8

    return-object v2

    :cond_8
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p5

    invoke-interface {p5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p5

    invoke-interface {p5, v2}, Lcom/honeyspace/sdk/source/PackageSource;->isAppOnSdcard(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result p5

    if-eqz p5, :cond_9

    sget-object p0, Lcom/honeyspace/sdk/source/entity/IconState;->SD_CARD_UNMOUNTED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    return-object v2

    :cond_9
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p5

    invoke-interface {p5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p5

    invoke-interface {p5}, Lcom/honeyspace/sdk/source/PackageSource;->isSafeMode()Z

    move-result p5

    if-eqz p5, :cond_a

    const/4 p0, 0x1

    invoke-virtual {v2, p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->setSuspended(Z)V

    return-object v2

    :cond_a
    invoke-interface {p4, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_c

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p5

    invoke-direct {p0, p4, p5, p3}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getReplacedComponent(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setComponent(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p3

    invoke-interface {p3, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object p1

    const-string p3, "replace component in "

    const-string p4, " : "

    const-string p5, " -> "

    invoke-static {p3, p2, p4, v0, p5}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    goto :goto_0

    :cond_b
    if-eqz p6, :cond_c

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p0

    const-string p3, " item is not active"

    invoke-virtual {p2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    :cond_c
    :goto_0
    return-object v1
.end method

.method public final setAutoInstallsLayout(Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->autoInstallsLayout:Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    return-void
.end method

.method public final setContainerDataRetriever(Lcom/honeyspace/ui/common/model/ContainerDataRetriever;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->containerDataRetriever:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    return-void
.end method

.method public final setContext(Landroid/content/Context;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->context:Landroid/content/Context;

    return-void
.end method

.method public final setDefaultDispatcher(Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-void
.end method

.method public final setDenyIconDataSource(Lcom/honeyspace/sdk/database/DenyIconDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->denyIconDataSource:Lcom/honeyspace/sdk/database/DenyIconDataSource;

    return-void
.end method

.method public final setHoneyDataSource(Lcom/honeyspace/sdk/database/HoneyDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-void
.end method

.method public final setHoneySystemSource(Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-void
.end method

.method public final setIconItemDataCreator(Lcom/honeyspace/ui/common/model/IconItemDataCreator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->iconItemDataCreator:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    return-void
.end method

.method public final setInstallSessionHelper(Lcom/honeyspace/ui/common/InstallSessionHelper;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

    return-void
.end method

.method public final setOmcOperator(Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->omcOperator:Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    return-void
.end method

.method public final setScope(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public final updateSessionInfo()V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getInstallSessionHelper()Lcom/honeyspace/ui/common/InstallSessionHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/InstallSessionHelper;->getActiveSessions()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/model/AppItemCreator;->installSessionMap:Ljava/util/HashMap;

    return-void
.end method
