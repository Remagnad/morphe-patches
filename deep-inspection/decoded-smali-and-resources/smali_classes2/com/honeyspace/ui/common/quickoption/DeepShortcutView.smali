.class public final Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public commonDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public deepShortcut:Lcom/honeyspace/sdk/quickoption/DeepShortcut;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final launcherApps$delegate:Lmm/d;

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "DeepShortcutView"

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->tag:Ljava/lang/String;

    .line 4
    new-instance p2, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView$launcherApps$2;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView$launcherApps$2;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->launcherApps$delegate:Lmm/d;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 1
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroid/content/pm/ShortcutInfo;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->applyShortcutInfo$lambda$1(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroid/content/pm/ShortcutInfo;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method private static final applyShortcutInfo$lambda$0(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;ZLandroid/content/pm/ShortcutInfo;Landroid/view/View;)V
    .locals 10

    const-string p5, "this$0"

    invoke-static {p0, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "$honeySharedData"

    invoke-static {p1, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "$honeyPot"

    invoke-static {p2, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p5, "$shortcutInfo"

    invoke-static {p4, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->needToGoToHomeScreen(Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    sget-object p3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {p1, p3}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getDeepShortcut()Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/DeepShortcut;->startClick()V

    invoke-direct {p0, p4}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->startShortcut(Landroid/content/pm/ShortcutInfo;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string p0, "context"

    invoke-static {v1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->getScreenIdForQuickOptions(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1020"

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method private static final applyShortcutInfo$lambda$1(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroid/content/pm/ShortcutInfo;Landroid/view/View;)Z
    .locals 10

    const-string p3, "this$0"

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$honeyPot"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$shortcutInfo"

    invoke-static {p2, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p3

    const-string v0, "pref_lock_screen_layout"

    invoke-interface {p3, v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result p3

    const-string v0, "context"

    if-eqz p3, :cond_0

    sget-object v1, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    const-string p1, "honeyPot.getView().rootView"

    invoke-static {v3, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getDeepShortcut()Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/quickoption/DeepShortcut;->startClick()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "101"

    const-string v3, "1040"

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getDeepShortcut()Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    move-result-object p1

    invoke-interface {p1, p0, p2}, Lcom/honeyspace/sdk/quickoption/DeepShortcut;->startDrag(Landroid/view/View;Landroid/content/pm/ShortcutInfo;)V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic b(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;ZLandroid/content/pm/ShortcutInfo;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->applyShortcutInfo$lambda$0(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;ZLandroid/content/pm/ShortcutInfo;Landroid/view/View;)V

    return-void
.end method

.method private final getLauncherApps()Landroid/content/pm/LauncherApps;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->launcherApps$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/LauncherApps;

    return-object p0
.end method

.method private final getShortcutIntent(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;
    .locals 0

    sget-object p0, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getIntent(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private final needToGoToHomeScreen(Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;Z)Z
    .locals 1

    const-string p0, "IsNewDex"

    invoke-static {p1, p0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 p1, 0x1

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-ne p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    sget-object p2, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq p0, p2, :cond_2

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    move p1, v0

    :cond_2
    :goto_1
    return p1
.end method

.method private final startShortcut(Landroid/content/pm/ShortcutInfo;)V
    .locals 6

    :try_start_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getLauncherApps()Landroid/content/pm/LauncherApps;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getShortcutIntent(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Landroid/content/pm/LauncherApps;->startShortcut(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;Landroid/os/UserHandle;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to query for shortcuts - ActivityNotFoundException : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to query for shortcuts - SecurityException : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public final applyShortcutInfo(Landroid/content/pm/ShortcutInfo;ZLcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 11

    const-string v0, "shortcutInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Lcom/honeyspace/ui/common/R$id;->label:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget v0, Lcom/honeyspace/ui/common/R$id;->icon:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->getShortcutDataSource()Lcom/honeyspace/sdk/source/ShortcutDataSource;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/a;

    const/4 v10, 0x0

    move-object v4, v0

    move-object v5, p0

    move-object v6, p4

    move-object v7, p3

    move v8, p2

    move-object v9, p1

    invoke-direct/range {v4 .. v10}, Lcom/honeyspace/ui/common/quickoption/a;-><init>(Landroid/widget/FrameLayout;Ljava/lang/Object;Lcom/honeyspace/common/log/LogTag;ZLjava/lang/Object;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-nez p2, :cond_0

    new-instance p2, Lcom/honeyspace/ui/common/quickoption/b;

    const/4 p4, 0x0

    invoke-direct {p2, p0, p3, p1, p4}, Lcom/honeyspace/ui/common/quickoption/b;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_0
    return-void
.end method

.method public final getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->commonDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "commonDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDeepShortcut()Lcom/honeyspace/sdk/quickoption/DeepShortcut;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->deepShortcut:Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "deepShortcut"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getShortcutDataSource()Lcom/honeyspace/sdk/source/ShortcutDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "shortcutDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setCommonDataSource(Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->commonDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-void
.end method

.method public final setDeepShortcut(Lcom/honeyspace/sdk/quickoption/DeepShortcut;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->deepShortcut:Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    return-void
.end method

.method public final setSaLogging(Lcom/honeyspace/common/log/SALogging;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->saLogging:Lcom/honeyspace/common/log/SALogging;

    return-void
.end method

.method public final setShortcutDataSource(Lcom/honeyspace/sdk/source/ShortcutDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    return-void
.end method

.method public final updateView(IF)V
    .locals 2

    sget v0, Lcom/honeyspace/ui/common/R$id;->icon:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    sget p1, Lcom/honeyspace/ui/common/R$id;->label:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method
