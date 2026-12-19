.class public abstract Leb/o0;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Lhb/a;
.implements Lcom/honeyspace/sdk/ItemSearchable;
.implements Lcom/honeyspace/sdk/KeyEventActionReceiver;


# instance fields
.field public appTimerDataSource:Lcom/honeyspace/sdk/source/AppTimerDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public globalSettingsDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Lcom/honeyspace/sdk/HoneySharedData;

.field public honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final j:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final k:Ljava/lang/String;

.field public final l:Landroidx/lifecycle/ViewModelLazy;

.field public lockOperator:Lcom/honeyspace/ui/common/folderlock/LockOperator;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final m:Landroidx/lifecycle/ViewModelLazy;

.field public n:Lbb/g;

.field public o:Leb/d4;

.field public openFolderFactory:Leb/o2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public openFolderStore:Leb/w2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public p:Landroid/view/ContextThemeWrapper;

.field public preferenceSettings:Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public q:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

.field public quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public r:Lj8/m0;

.field public s:Ljava/lang/String;

.field public shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final t:Leb/j;

.field public vibratorUtil:Lcom/honeyspace/ui/common/util/VibratorUtil;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public whiteBgColorUpdater:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public workProfileStringCache:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    const-string v6, "context"

    invoke-static {v1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "spaceInfo"

    invoke-static {v2, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "honeySharedData"

    invoke-static {v3, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "defaultDispatcher"

    invoke-static {v4, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "transitionDispatcher"

    invoke-static {v5, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-direct {v0, v1, v6, v7, v6}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object v2, v0, Leb/o0;->e:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v3, v0, Leb/o0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v4, v0, Leb/o0;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v5, v0, Leb/o0;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string v1, "AbsFolderPot"

    iput-object v1, v0, Leb/o0;->k:Ljava/lang/String;

    new-instance v11, Leb/j0;

    invoke-direct {v11, v0}, Leb/j0;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    new-instance v10, Lka/r1;

    const/4 v1, 0x1

    invoke-direct {v10, v0, v1}, Lka/r1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;I)V

    new-instance v1, Landroidx/lifecycle/ViewModelLazy;

    const-class v2, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v9

    const/4 v12, 0x0

    const/16 v13, 0x8

    const/4 v14, 0x0

    move-object v8, v1

    invoke-direct/range {v8 .. v14}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Leb/o0;->l:Landroidx/lifecycle/ViewModelLazy;

    new-instance v1, Leb/k0;

    invoke-direct {v1, v0}, Leb/k0;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    new-instance v2, Lka/r1;

    invoke-direct {v2, v0, v7}, Lka/r1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;I)V

    new-instance v3, Landroidx/lifecycle/ViewModelLazy;

    const-class v4, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    invoke-static {v4}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v16

    const/16 v19, 0x0

    const/16 v20, 0x8

    const/16 v21, 0x0

    move-object v15, v3

    move-object/from16 v17, v2

    move-object/from16 v18, v1

    invoke-direct/range {v15 .. v21}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v3, v0, Leb/o0;->m:Landroidx/lifecycle/ViewModelLazy;

    new-instance v1, Leb/t;

    invoke-direct {v1}, Leb/t;-><init>()V

    iput-object v1, v0, Leb/o0;->q:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    const-string v1, "4"

    iput-object v1, v0, Leb/o0;->s:Ljava/lang/String;

    new-instance v1, Leb/j;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Leb/j;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    iput-object v1, v0, Leb/o0;->t:Leb/j;

    return-void
.end method

.method public static synthetic D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V
    .locals 1

    and-int/lit8 p3, p3, 0x4

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    move p2, v0

    :cond_0
    invoke-virtual {p0, p1, v0, p2}, Leb/o0;->C(Lcom/honeyspace/sdk/source/entity/FolderItem;ZZ)V

    return-void
.end method

.method public static final a(Leb/o0;)V
    .locals 2

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "com.honeyspace.data.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "work_folder_edu_work"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static final synthetic b(Leb/o0;)V
    .locals 0

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    return-void
.end method

.method public static final c(Leb/o0;Landroid/graphics/drawable/Drawable;)V
    .locals 8

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->u0()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->a0()Landroidx/databinding/ObservableArrayList;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getMaxCountInPreview()I

    move-result v1

    invoke-static {v0, v1}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcb/n;

    invoke-virtual {v2}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    sget-object v1, Lnm/o;->e:Lnm/o;

    :cond_2
    move-object v5, v1

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v3

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v4, v0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Leb/o0;->t(Landroid/content/Context;)Z

    move-result v7

    move-object v6, p1

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->h(IILjava/util/List;Landroid/graphics/drawable/Drawable;Z)V

    :goto_1
    return-void
.end method

.method public static final d(Leb/o0;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 2

    iget-object v0, p0, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getBadgeType()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_1

    sget-object p1, Lcom/honeyspace/sdk/source/BadgeType;->NONE:Lcom/honeyspace/sdk/source/BadgeType;

    goto :goto_2

    :cond_1
    :goto_0
    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, Lcom/honeyspace/sdk/source/BadgeType;->NUMBER:Lcom/honeyspace/sdk/source/BadgeType;

    goto :goto_2

    :cond_3
    :goto_1
    sget-object p1, Lcom/honeyspace/sdk/source/BadgeType;->DOT:Lcom/honeyspace/sdk/source/BadgeType;

    :goto_2
    invoke-virtual {v1, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getBadgeType()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p2

    invoke-virtual {p2}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateBadgeType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public static t(Landroid/content/Context;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static synthetic x(Leb/o0;ILcom/honeyspace/sdk/HoneyState;ZI)V
    .locals 2

    and-int/lit8 v0, p4, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p1, v1

    :cond_0
    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_1

    const/4 p2, 0x0

    :cond_1
    and-int/lit8 v0, p4, 0x4

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_3

    move p3, v1

    :cond_3
    invoke-virtual {p0, p1, p2, v0, p3}, Leb/o0;->w(ILcom/honeyspace/sdk/HoneyState;ZZ)V

    return-void
.end method


# virtual methods
.method public final A(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/ui/common/iconview/FolderIconView;ZZ)V
    .locals 9

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Leb/o0;->s()V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->isLocked()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    iget-boolean v2, v2, Lhb/i0;->j0:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getOptions()I

    move-result v2

    iput v2, v1, Lhb/i0;->r:I

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lhb/i0;->w1(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getUseCustomColor()Z

    move-result v3

    const/16 v4, 0xc

    invoke-static {v2, v1, v3, v4}, Lhb/i0;->t1(Lhb/i0;IZI)Z

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_6

    invoke-virtual {p2, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "setFolderItemData iconSize: "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p2

    new-instance v1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v6

    invoke-virtual {v6}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v6

    invoke-direct {v1, v5, v6}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v5

    iget-boolean v5, v5, Lhb/i0;->j0:Z

    if-eqz v5, :cond_3

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v5

    iget-boolean v5, v5, Lhb/i0;->k0:Z

    if-nez v5, :cond_3

    move v5, v3

    goto :goto_0

    :cond_3
    move v5, v4

    :goto_0
    invoke-virtual {v1, v5}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->setLocked(Z)V

    :cond_4
    invoke-virtual {p2, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    sget-object p2, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    iget-object v1, p0, Leb/o0;->preferenceSettings:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v1, :cond_5

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getFolderIconGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;->getGridX()I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->setIconGrid(I)V

    goto :goto_1

    :cond_5
    const-string p0, "preferenceSettings"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    :goto_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p2

    new-instance p3, Leb/g;

    const/4 p4, 0x5

    invoke-direct {p3, p0, p4}, Leb/g;-><init>(Leb/o0;I)V

    iput-object p3, p2, Lhb/i0;->n:Lum/c;

    goto :goto_3

    :cond_7
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p2

    iget-object p2, p2, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p2

    new-instance v1, Leb/a0;

    invoke-direct {v1, p0, p4}, Leb/a0;-><init>(Leb/o0;Z)V

    iput-object v1, p2, Lhb/i0;->n:Lum/c;

    goto :goto_2

    :cond_8
    invoke-virtual {p0, v4}, Leb/o0;->E(Z)V

    if-eqz p4, :cond_9

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p2

    invoke-virtual {p2, v3}, Lhb/i0;->h1(I)V

    :cond_9
    :goto_2
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p2

    invoke-virtual {p2}, Lhb/i0;->u0()Z

    move-result p2

    invoke-virtual {p0, p1, p2, p3}, Leb/o0;->C(Lcom/honeyspace/sdk/source/entity/FolderItem;ZZ)V

    :goto_3
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object p2

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p3

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getRemoveFolder()Lum/e;

    move-result-object p4

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "callback"

    invoke-static {p4, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p4, p3, Lhb/i0;->a0:Lum/e;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p4

    const-string v1, "flow"

    invoke-static {p4, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lhb/c0;

    invoke-direct {v3, p3, v2}, Lhb/c0;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p4, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p4

    invoke-static {p3}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {p4, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getUpdateLabel()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p4

    invoke-static {p4, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lhb/f0;

    invoke-direct {v3, p3, v2}, Lhb/f0;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p4, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p4

    invoke-static {p3}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {p4, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getRemoveItem()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p4

    invoke-static {p4, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lhb/e0;

    invoke-direct {v3, p3, v2}, Lhb/e0;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p4, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p4

    invoke-static {p3}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {p4, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getNotifyItemChanged()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p4

    invoke-static {p4, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lhb/d0;

    invoke-direct {v1, p3, v2}, Lhb/d0;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p4, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p4

    invoke-static {p3}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {p4, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getLabelChanged()Lum/c;

    move-result-object p4

    const-string v1, "<set-?>"

    invoke-static {p4, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p4, p3, Lhb/i0;->b0:Lum/c;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result p4

    if-eqz p4, :cond_a

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getLockOrUnLock()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Leb/c0;

    invoke-direct {v6, p4, p0, v2}, Leb/c0;-><init>(Lkotlinx/coroutines/flow/MutableSharedFlow;Leb/o0;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance p4, Leb/z;

    invoke-direct {p4, p3, p0, p1}, Leb/z;-><init>(Lhb/i0;Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    invoke-virtual {p2, p4}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->setRemoveLockedFolder(Lum/a;)V

    :cond_a
    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getUpdateColor()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p2

    new-instance p3, Leb/i0;

    invoke-direct {p3, p1, p0, v2}, Leb/i0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final B(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Leb/n0;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Leb/n0;

    iget v4, v3, Leb/n0;->l:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Leb/n0;->l:I

    goto :goto_0

    :cond_0
    new-instance v3, Leb/n0;

    invoke-direct {v3, v0, v2}, Leb/n0;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Leb/n0;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Leb/n0;->l:I

    sget-object v6, Lmm/n;->a:Lmm/n;

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v5, :cond_4

    if-eq v5, v9, :cond_3

    if-eq v5, v8, :cond_2

    if-ne v5, v7, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_1
    iget-object v0, v3, Leb/n0;->e:Leb/o0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_3
    iget-boolean v0, v3, Leb/n0;->i:Z

    iget-object v1, v3, Leb/n0;->h:Lbb/g;

    iget-object v5, v3, Leb/n0;->e:Leb/o0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v16, v1

    move v1, v0

    move-object v0, v5

    move-object v5, v2

    move-object/from16 v2, v16

    goto :goto_2

    :cond_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Leb/o0;->n:Lbb/g;

    if-eqz v2, :cond_a

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v5

    invoke-virtual {v5}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "updateIcon: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v5, v2, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v5, :cond_a

    iget-object v10, v2, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const-string v11, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v10, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/iconview/IconView;->getRtlMode()Z

    move-result v10

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v5

    iput-object v0, v3, Leb/n0;->e:Leb/o0;

    iput-object v2, v3, Leb/n0;->h:Lbb/g;

    iput-boolean v1, v3, Leb/n0;->i:Z

    iput v9, v3, Leb/n0;->l:I

    invoke-virtual {v0, v5, v10, v3}, Leb/o0;->l(Ljava/util/Map;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_5

    return-object v4

    :cond_5
    :goto_2
    check-cast v5, Ljava/util/List;

    const/4 v9, 0x0

    if-eqz v1, :cond_9

    iput-object v0, v3, Leb/n0;->e:Leb/o0;

    iput-object v9, v3, Leb/n0;->h:Lbb/g;

    iput v8, v3, Leb/n0;->l:I

    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->u0()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, v2, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {v0}, Leb/o0;->r()Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v7

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v2, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    goto :goto_3

    :cond_6
    move-object v1, v9

    :goto_3
    if-nez v1, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {v0}, Leb/o0;->r()Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v7

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_8
    :goto_4
    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    iget-object v11, v0, Leb/o0;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v12, 0x0

    new-instance v13, Leb/b;

    invoke-direct {v13, v0, v2, v5, v9}, Leb/b;-><init>(Leb/o0;Lbb/g;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x2

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v2

    iput-object v2, v1, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    if-ne v6, v4, :cond_a

    return-object v4

    :cond_9
    iput-object v0, v3, Leb/n0;->e:Leb/o0;

    iput-object v9, v3, Leb/n0;->h:Lbb/g;

    iput v7, v3, Leb/n0;->l:I

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v5, v1, v3}, Leb/o0;->h(Lbb/g;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_a

    return-object v4

    :cond_a
    :goto_5
    invoke-virtual {v0}, Leb/o0;->r()Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v6
.end method

.method public final C(Lcom/honeyspace/sdk/source/entity/FolderItem;ZZ)V
    .locals 6

    if-eqz p1, :cond_0

    :try_start_0
    const-string p1, "updateIcon"

    invoke-static {p1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    invoke-virtual {p1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Leb/m0;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p2, p3, p1}, Leb/m0;-><init>(Leb/o0;ZZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0

    :cond_0
    :goto_0
    return-void
.end method

.method public final E(Z)V
    .locals 8

    iget-object v0, p0, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_c

    iget-object v0, v0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-object v1, v1, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "verifyData remove folder "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0, v3}, Lhb/i0;->I0(Z)V

    return-void

    :cond_0
    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v1

    const/4 v2, 0x6

    const/4 v4, 0x1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget v1, v1, Lhb/i0;->P:I

    const/4 v5, 0x4

    if-eq v1, v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-object v5, p0, Leb/o0;->lockOperator:Lcom/honeyspace/ui/common/folderlock/LockOperator;

    const/4 v6, 0x0

    if-eqz v5, :cond_5

    iget v7, v1, Lhb/i0;->i:I

    invoke-virtual {v5, v7}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->isTemporaryUnlocked(I)Z

    move-result v5

    iput-boolean v5, v1, Lhb/i0;->k0:Z

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    instance-of v7, v5, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    if-eqz v7, :cond_2

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    :cond_2
    if-eqz v6, :cond_4

    iget-boolean v5, v1, Lhb/i0;->j0:Z

    if-eqz v5, :cond_3

    iget-boolean v1, v1, Lhb/i0;->k0:Z

    if-nez v1, :cond_3

    move v1, v4

    goto :goto_0

    :cond_3
    move v1, v3

    :goto_0
    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getLocked()Z

    move-result v5

    if-eq v5, v1, :cond_4

    invoke-virtual {v6, v1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->setLocked(Z)V

    invoke-static {p0, v0, v3, v2}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    :cond_4
    :goto_1
    if-eqz p1, :cond_6

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-boolean v1, v1, Lhb/i0;->j0:Z

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-boolean v1, v1, Lhb/i0;->n0:Z

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    move-result-object v1

    invoke-virtual {v1}, Lj8/m0;->a()V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iput-boolean v3, v1, Lhb/i0;->n0:Z

    goto :goto_2

    :cond_5
    const-string p0, "lockOperator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_6
    :goto_2
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v1

    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-object v1, v1, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v1, v7}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcb/n;

    invoke-virtual {v7}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ne v1, v7, :cond_a

    invoke-interface {v5, v6}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_5

    :cond_9
    move v4, v3

    :cond_a
    :goto_5
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "verifyData refresh: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v4, :cond_b

    invoke-virtual {p0}, Leb/o0;->y()V

    if-eqz p1, :cond_c

    invoke-static {p0, v0, v3, v2}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    goto :goto_6

    :cond_b
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->F()Z

    move-result p1

    if-nez p1, :cond_c

    invoke-virtual {p0}, Leb/o0;->y()V

    :cond_c
    :goto_6
    return-void
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 1

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->i()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/sdk/AddWidgetMode;

    if-eqz v0, :cond_1

    return-void

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/sdk/SelectMode;

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    instance-of v0, p1, Lcom/honeyspace/sdk/OpenFolderMode;

    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-boolean v0, v0, Lhb/i0;->d0:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lhb/i0;->n(Lcom/honeyspace/sdk/HoneyState;F)V

    return-void

    :cond_3
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p0

    iget-object p0, p0, Leb/w2;->i:Leb/i1;

    if-eqz p0, :cond_4

    invoke-interface {p0, p2}, Leb/i1;->e(F)V

    :cond_4
    return-void
.end method

.method public createView()Landroid/view/View;
    .locals 19

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createView itemId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0068

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lbb/g;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Configuration;->hashCode()I

    move-result v5

    iput v5, v2, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->z:I

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->v:Ljava/util/LinkedHashMap;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lhb/j0;

    const/4 v5, 0x1

    if-eqz v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Leb/o0;->t(Landroid/content/Context;)Z

    move-result v6

    iget-boolean v2, v2, Lhb/j0;->d:Z

    if-eq v2, v6, :cond_0

    move v2, v5

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->g(I)V

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_d

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Lcom/honeyspace/sdk/source/entity/FolderOption;

    if-eqz v8, :cond_2

    goto :goto_1

    :cond_3
    move-object v7, v3

    :goto_1
    if-eqz v7, :cond_d

    check-cast v7, Lcom/honeyspace/sdk/source/entity/FolderOption;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v6

    invoke-virtual {v1, v6}, Lbb/g;->c(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v6

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getAttachedContainer()I

    move-result v8

    iput v8, v6, Lhb/i0;->P:I

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v8

    const-string v9, "value"

    invoke-static {v8, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v8, v6, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {v6}, Lhb/i0;->h0()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistSortType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    new-instance v9, Lhb/s;

    invoke-direct {v9, v6, v3}, Lhb/s;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    invoke-static {v6}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getCreateForWallpaperPreview()Z

    move-result v8

    iput-boolean v8, v6, Lhb/i0;->u0:Z

    sget-object v8, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v8

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v9

    iget v8, v8, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    if-ne v8, v9, :cond_4

    move v8, v5

    goto :goto_2

    :cond_4
    move v8, v4

    :goto_2
    iput-boolean v8, v6, Lhb/i0;->i0:Z

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v8

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v9

    iget-object v8, v8, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->x:Ljava/util/LinkedHashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    goto :goto_3

    :cond_5
    move v8, v4

    :goto_3
    iput-boolean v8, v6, Lhb/i0;->k0:Z

    :cond_6
    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getPreClickListener()Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    move-result-object v6

    iput-object v6, v0, Leb/o0;->q:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    sget-object v6, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getDirtyPackage()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    xor-int/2addr v6, v5

    if-eqz v6, :cond_b

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v8

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-static {v9}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v9

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getDirtyPackage()Ljava/util/Set;

    move-result-object v10

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v11, "dirtyPackageList"

    invoke-static {v10, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const-string v11, ""

    move-object v12, v11

    :cond_7
    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/entity/IconItem;

    instance-of v14, v13, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v14, :cond_8

    check-cast v13, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v12

    goto :goto_6

    :cond_8
    instance-of v14, v13, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v14, :cond_a

    check-cast v13, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v12

    if-eqz v12, :cond_9

    invoke-virtual {v12}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v12

    goto :goto_5

    :cond_9
    move-object v12, v3

    :goto_5
    if-nez v12, :cond_a

    move-object v12, v11

    :cond_a
    :goto_6
    invoke-interface {v10, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    invoke-virtual {v6, v8}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->g(I)V

    goto :goto_4

    :cond_b
    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getCreateInBackgroundThread()Z

    move-result v6

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/FolderOption;->getCreateInBackgroundThread()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-virtual/range {p0 .. p0}, Leb/o0;->r()Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    move-result-object v7

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;->e:Ljava/util/LinkedHashMap;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_c

    move v7, v5

    goto :goto_7

    :cond_c
    move v7, v4

    :goto_7
    sget-object v8, Lmm/n;->a:Lmm/n;

    goto :goto_8

    :cond_d
    move-object v8, v3

    move v6, v4

    move v7, v6

    :goto_8
    if-nez v8, :cond_e

    const-string v8, "createView without folder option"

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_e
    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v9

    iput v9, v8, Lhb/i0;->i:I

    sget-object v9, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v10, Leb/g0;

    invoke-direct {v10, v8, v6, v4}, Leb/g0;-><init>(Lhb/i0;ZI)V

    const-string v6, "Folder> loadItems"

    invoke-virtual {v9, v6, v10}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    new-instance v6, Leb/g;

    const/4 v9, 0x6

    invoke-direct {v6, v0, v9}, Leb/g;-><init>(Leb/o0;I)V

    iput-object v6, v8, Lhb/i0;->h0:Lum/c;

    new-instance v6, Leb/h;

    const/4 v10, 0x3

    invoke-direct {v6, v0, v10}, Leb/h;-><init>(Leb/o0;I)V

    iput-object v6, v8, Lhb/i0;->t:Lum/a;

    new-instance v6, Leb/h;

    const/4 v11, 0x4

    invoke-direct {v6, v0, v11}, Leb/h;-><init>(Leb/o0;I)V

    iput-object v6, v8, Lhb/i0;->q0:Lum/a;

    new-instance v6, Leb/h;

    const/4 v12, 0x5

    invoke-direct {v6, v0, v12}, Leb/h;-><init>(Leb/o0;I)V

    iput-object v6, v8, Lhb/i0;->r0:Lum/a;

    new-instance v6, Leb/h;

    invoke-direct {v6, v0, v9}, Leb/h;-><init>(Leb/o0;I)V

    iput-object v6, v8, Lhb/i0;->s0:Lum/a;

    sget-object v6, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v6

    const/4 v12, 0x7

    if-eqz v6, :cond_f

    new-instance v6, Leb/g;

    invoke-direct {v6, v0, v12}, Leb/g;-><init>(Leb/o0;I)V

    iput-object v6, v8, Lhb/i0;->p0:Lum/c;

    :cond_f
    sget-object v6, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v13

    if-eqz v13, :cond_10

    new-instance v13, Leb/g;

    const/16 v14, 0x8

    invoke-direct {v13, v0, v14}, Leb/g;-><init>(Leb/o0;I)V

    iput-object v13, v8, Lhb/i0;->l0:Lum/c;

    new-instance v13, Leb/g;

    const/16 v14, 0x9

    invoke-direct {v13, v0, v14}, Leb/g;-><init>(Leb/o0;I)V

    iput-object v13, v8, Lhb/i0;->m0:Lum/c;

    :cond_10
    invoke-virtual {v1, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object v1, v0, Leb/o0;->n:Lbb/g;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v8

    iget v8, v8, Lhb/i0;->P:I

    if-ne v8, v12, :cond_11

    goto :goto_9

    :cond_11
    move v5, v4

    :goto_9
    iget-object v8, v1, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {v8, v5}, Lcom/honeyspace/ui/common/iconview/IconView;->setDockedTaskbarChild(Z)V

    invoke-virtual {v8, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconSupplier(Lx0/h;)V

    new-instance v5, Leb/d4;

    iget-object v12, v0, Leb/o0;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz v12, :cond_23

    iget-object v13, v0, Leb/o0;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    if-eqz v13, :cond_22

    iget-object v14, v0, Leb/o0;->appTimerDataSource:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    if-eqz v14, :cond_21

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v15

    invoke-direct {v5, v12, v13, v14, v15}, Leb/d4;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lkotlinx/coroutines/CoroutineScope;)V

    iput-object v5, v0, Leb/o0;->o:Leb/d4;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v5

    new-instance v12, Leb/x;

    invoke-direct {v12, v0, v5, v4}, Leb/x;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/Object;I)V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v12, v5, Lhb/i0;->s:Lum/f;

    invoke-virtual {v6}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v4

    if-eqz v4, :cond_13

    new-instance v4, Lj8/m0;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v13

    iget-object v14, v0, Leb/o0;->lockOperator:Lcom/honeyspace/ui/common/folderlock/LockOperator;

    if-eqz v14, :cond_12

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v15

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v16

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    iget-object v5, v0, Leb/o0;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    move-object v12, v4

    move-object/from16 v18, v5

    invoke-direct/range {v12 .. v18}, Lj8/m0;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/folderlock/LockOperator;Lhb/i0;Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iput-object v4, v0, Leb/o0;->r:Lj8/m0;

    goto :goto_a

    :cond_12
    const-string v0, "lockOperator"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_13
    :goto_a
    iget-object v4, v1, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v4, :cond_14

    :try_start_0
    const-string v5, "setFolderItemData"

    invoke-static {v5}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-virtual {v0, v4, v8, v7, v2}, Leb/o0;->A(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/ui/common/iconview/FolderIconView;ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_b

    :catchall_0
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_14
    :goto_b
    :try_start_1
    const-string v2, "observeTitle"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    iget-object v2, v2, Lhb/i0;->v:Landroidx/lifecycle/MutableLiveData;

    new-instance v4, Leb/g;

    invoke-direct {v4, v0, v11}, Leb/g;-><init>(Leb/o0;I)V

    new-instance v5, Lcom/honeyspace/ui/common/d;

    invoke-direct {v5, v10, v4}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, v0, v5}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    new-instance v2, Lv1/d;

    const/16 v4, 0xe

    invoke-direct {v2, v4, v0, v8}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lp8/t;

    invoke-direct {v2, v8, v0, v9, v1}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v8, v2}, Lcom/honeyspace/ui/common/iconview/FolderIconView;->setCreateIconBitmap(Lum/a;)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "observer"

    iget-object v5, v0, Leb/o0;->t:Leb/j;

    invoke-static {v5, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v2, Lhb/i0;->Y:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v0, v2, Lhb/i0;->T:Lhb/a;

    iget-object v2, v0, Leb/o0;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    const-string v4, "globalSettingsDataSourceProvider"

    if-eqz v2, :cond_20

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v5, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_ENABLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v7

    invoke-interface {v2, v7}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    new-instance v8, Leb/l;

    invoke-direct {v8, v0, v2, v3}, Leb/l;-><init>(Leb/o0;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_TYPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v7

    invoke-interface {v2, v7}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    new-instance v8, Leb/m;

    invoke-direct {v8, v0, v2, v3}, Leb/m;-><init>(Leb/o0;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    invoke-static {v2, v7}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v6}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v2

    if-eqz v2, :cond_1b

    iget-object v2, v0, Leb/o0;->e:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v6

    const-string v7, "broadcastDispatcher"

    if-nez v6, :cond_15

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v6

    invoke-virtual {v6}, Lhb/i0;->P0()Z

    move-result v6

    if-eqz v6, :cond_15

    goto :goto_c

    :cond_15
    iget-object v6, v0, Leb/o0;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    if-eqz v6, :cond_1a

    const-string v8, "android.intent.action.SCREEN_OFF"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    new-instance v8, Leb/o;

    invoke-direct {v8, v0, v3}, Leb/o;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :goto_c
    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v6

    if-nez v6, :cond_16

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v6

    invoke-virtual {v6}, Lhb/i0;->P0()Z

    move-result v6

    if-eqz v6, :cond_16

    goto :goto_d

    :cond_16
    iget-object v6, v0, Leb/o0;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    if-eqz v6, :cond_19

    const-string v7, "com.sec.android.launcher.intent.action.FOLDERLOCK_CHANGED"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    new-instance v7, Leb/n;

    invoke-direct {v7, v0, v3}, Leb/n;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    iget-object v7, v0, Leb/o0;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :goto_d
    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v2

    if-nez v2, :cond_17

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Lhb/i0;->P0()Z

    move-result v2

    if-eqz v2, :cond_17

    goto :goto_e

    :cond_17
    iget-object v2, v0, Leb/o0;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    if-eqz v2, :cond_18

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getAPP_LOCK_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    new-instance v4, Leb/p;

    invoke-direct {v4, v0, v3}, Leb/p;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_e

    :cond_18
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_19
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1a
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1b
    :goto_e
    iget-object v2, v0, Leb/o0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v4, "CloseFolderBy"

    invoke-static {v2, v4}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    if-eqz v4, :cond_1c

    new-instance v5, Leb/v;

    invoke-direct {v5, v0, v3}, Leb/v;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    if-eqz v4, :cond_1c

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1c
    const-string v4, "ResetEducationWorkPref"

    invoke-static {v2, v4}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    if-eqz v4, :cond_1d

    new-instance v5, Leb/f0;

    invoke-direct {v5, v0, v3}, Leb/f0;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    if-eqz v4, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1d
    const-string v4, "AccessibilityMoveItem"

    invoke-static {v2, v4}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    if-eqz v4, :cond_1e

    new-instance v5, Leb/u;

    invoke-direct {v5, v0, v3}, Leb/u;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    if-eqz v4, :cond_1e

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1e
    const-string v4, "RemoveFromApp"

    invoke-static {v2, v4}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_1f

    new-instance v4, Leb/e0;

    invoke-direct {v4, v0, v3}, Leb/e0;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    if-eqz v2, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {v2, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1f
    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_20
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :catchall_1
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_21
    const-string v0, "appTimerDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_22
    const-string v0, "shortcutDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_23
    const-string v0, "honeySystemSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 5

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->i()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "doOnStateChangeEnd: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lhb/i0;->N:Z

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    iget-object v0, v0, Leb/w2;->i:Leb/i1;

    if-eqz v0, :cond_6

    instance-of v2, p1, Lcom/honeyspace/sdk/OpenFolderMode;

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-boolean v1, v1, Lhb/i0;->d0:Z

    if-nez v1, :cond_6

    invoke-virtual {p0, p1}, Leb/o0;->k(Lcom/honeyspace/sdk/HoneyState;)V

    sget-object v1, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const-string v2, "[HS] Folder::OPEN"

    invoke-static {v2, v1}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    goto :goto_0

    :cond_1
    instance-of v2, p1, Lcom/honeyspace/sdk/AddWidgetMode;

    if-eqz v2, :cond_2

    return-void

    :cond_2
    instance-of v2, p1, Lcom/honeyspace/sdk/SelectMode;

    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0a035b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    if-eqz p1, :cond_3

    invoke-static {p1}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->getVm()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->i:I

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->setOpenFolderId(I)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->R0()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->setDexDockedFolder(Z)V

    :cond_3
    return-void

    :cond_4
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v3

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v4, v3, v1}, Leb/w2;->b(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Lhb/i0;->z()V

    invoke-virtual {p0}, Leb/o0;->g()V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2, v1}, Lhb/i0;->o(Z)V

    sget-object v1, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const-string v2, "[HS] Folder::CLOSE"

    invoke-static {v2, v1}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    :cond_5
    :goto_0
    invoke-interface {v0, p1}, Leb/i1;->f(Lcom/honeyspace/sdk/HoneyState;)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p0

    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_6

    invoke-virtual {p0, p1}, Leb/u1;->l(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_6
    return-void
.end method

.method public doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 6

    const-string p4, "honeyState"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p4

    invoke-virtual {p4}, Leb/w2;->i()Z

    move-result p4

    if-nez p4, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p4

    invoke-virtual {p4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "doOnStateChangeStart: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p4

    const/4 v0, 0x1

    iput-boolean v0, p4, Lhb/i0;->N:Z

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p4

    invoke-virtual {p4, p1}, Lhb/i0;->p(Lcom/honeyspace/sdk/HoneyState;)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p4

    iget-object p4, p4, Leb/w2;->h:Leb/u1;

    const/4 v2, 0x0

    if-eqz p4, :cond_9

    invoke-virtual {p4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v3

    invoke-virtual {v3}, Lhb/i0;->N0()Z

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "doOnStateChange "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p4, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v1, p1, Lcom/honeyspace/sdk/SelectMode;

    if-nez v1, :cond_1

    invoke-virtual {p4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v3

    invoke-virtual {v3}, Lhb/i0;->N0()Z

    move-result v3

    if-nez v3, :cond_1

    move v3, v0

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    if-eqz v3, :cond_2

    move v3, v2

    goto :goto_1

    :cond_2
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {p4, v3}, Leb/u1;->v(I)V

    invoke-virtual {p4}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object v3

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    xor-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v4}, Landroid/view/View;->setEnabled(Z)V

    :goto_2
    invoke-virtual {p4}, Leb/u1;->getHoneyWindowController()Lcom/honeyspace/sdk/HoneyWindowController;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-virtual {p4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "context"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Lcom/honeyspace/sdk/HoneyWindowController;->getWindowInfo(Landroid/content/Context;)Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_7

    instance-of v4, p1, Lcom/honeyspace/sdk/OpenFolderMode;

    if-eqz v4, :cond_6

    invoke-virtual {p4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->N0()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    iget-object v1, v1, Lhb/i0;->H:Lcb/h;

    if-eqz v1, :cond_4

    iget-boolean v1, v1, Lcb/h;->r:Z

    if-ne v1, v0, :cond_4

    move v1, v0

    goto :goto_3

    :cond_4
    move v1, v2

    :goto_3
    if-eqz v1, :cond_7

    :cond_5
    sget-object v1, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/SystemUIControlUtils;

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->showStatusBar(Landroid/view/Window;)V

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->showNavigationBar(Landroid/view/Window;)V

    goto :goto_4

    :cond_6
    if-eqz v1, :cond_7

    sget-object v1, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/SystemUIControlUtils;

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->hideStatusBar(Landroid/view/Window;)V

    :cond_7
    :goto_4
    invoke-virtual {p4}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    iget-object v3, v1, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->size()I

    move-result v3

    iget v4, v1, Lhb/i0;->E:I

    iget v1, v1, Lhb/i0;->F:I

    mul-int/2addr v4, v1

    if-le v3, v4, :cond_8

    move v1, v0

    goto :goto_5

    :cond_8
    move v1, v2

    :goto_5
    if-eqz v1, :cond_9

    invoke-interface {p4}, Leb/s1;->c()V

    :cond_9
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p4

    iget-object p4, p4, Leb/w2;->i:Leb/i1;

    if-eqz p4, :cond_10

    instance-of v1, p1, Lcom/honeyspace/sdk/SelectMode;

    if-eqz v1, :cond_a

    move v1, v0

    goto :goto_6

    :cond_a
    instance-of v1, p1, Lcom/honeyspace/sdk/AddWidgetMode;

    :goto_6
    if-eqz v1, :cond_b

    return-void

    :cond_b
    instance-of v1, p1, Lcom/honeyspace/sdk/OpenFolderMode;

    if-eqz v1, :cond_d

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-boolean v1, v1, Lhb/i0;->d0:Z

    if-eqz v1, :cond_c

    return-void

    :cond_c
    invoke-interface {p4, p1, p2, p3, v0}, Leb/i1;->c(Lcom/honeyspace/sdk/HoneyState;JZ)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p0

    invoke-virtual {p0}, Leb/w2;->c()V

    sget-object p0, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result p0

    if-eqz p0, :cond_f

    const-string p0, "[HS] Folder::OPEN"

    invoke-virtual {p4}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-static {p0, p2}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    goto :goto_7

    :cond_d
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->g()V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p0

    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_e

    invoke-interface {p0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object p0

    if-eqz p0, :cond_e

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->forceFinishScroller()V

    :cond_e
    invoke-interface {p4, p1, p2, p3, v2}, Leb/i1;->c(Lcom/honeyspace/sdk/HoneyState;JZ)V

    sget-object p0, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result p0

    if-eqz p0, :cond_f

    const-string p0, "[HS] Folder::CLOSE"

    invoke-virtual {p4}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-static {p0, p2}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    :cond_f
    :goto_7
    invoke-interface {p4, p1}, Leb/i1;->a(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_10
    return-void
.end method

.method public final e(Landroid/view/View;)Z
    .locals 6

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {p0}, Leb/o0;->u()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p1

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "can not open folder, screen is changed "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can not open folder, state is in transition "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isAppTransitioning()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can not open folder, app transition is running "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_2
    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can not open folder, quick option is showing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_3
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v1

    iget v1, v1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->n:I

    iget-object v3, p0, Leb/o0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-eq v1, v4, :cond_6

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->e0()Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-virtual {p1, p0, v3}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyCloseOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    return v2

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clear invalid open folder info "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->c()V

    return v5

    :cond_5
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object p1

    iget p1, p1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->n:I

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "can not open folder, "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is opened "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->S0()Z

    move-result p1

    if-nez p1, :cond_c

    iget p1, v0, Lhb/i0;->P:I

    const/4 v1, 0x6

    if-ne p1, v1, :cond_7

    goto :goto_3

    :cond_7
    const/4 v1, 0x5

    if-ne p1, v1, :cond_b

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->Q0()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->T0()Ljava/lang/Boolean;

    move-result-object p1

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    goto :goto_1

    :cond_8
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p1

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne p1, v1, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    goto :goto_0

    :cond_9
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :goto_0
    move p1, v2

    goto :goto_2

    :cond_a
    :goto_1
    move p1, v5

    :goto_2
    if-eqz p1, :cond_b

    return v5

    :cond_b
    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can not open folder, isOpenFolderMode "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_c
    :goto_3
    return v5

    :cond_d
    iget-object v1, p0, Leb/o0;->q:Lcom/honeyspace/sdk/source/action/FolderPreClickListener;

    iget v4, v0, Lhb/i0;->P:I

    invoke-interface {v1, p1, v4}, Lcom/honeyspace/sdk/source/action/FolderPreClickListener;->onClick(Landroid/view/View;I)Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can not open folder, pre clicked "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_e
    iget-boolean p1, v0, Lhb/i0;->j0:Z

    if-eqz p1, :cond_11

    iget-boolean p1, v0, Lhb/i0;->k0:Z

    if-nez p1, :cond_11

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can not open folder, folder is locked "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    move-result-object p1

    iget-object v0, p0, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_f

    iget-object v0, v0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_f

    const/4 v1, 0x7

    invoke-static {v0, v2, v2, v1}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_4

    :cond_f
    const/4 v0, 0x0

    :goto_4
    const/16 v1, 0x7c

    const-string v4, "request_open"

    invoke-static {p1, v1, v4, v0}, Lj8/m0;->g(Lj8/m0;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    iget p1, p1, Lhb/i0;->P:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_10

    sget-object p1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-virtual {p1, p0, v3, v2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyVisibleOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;I)V

    :cond_10
    return v2

    :cond_11
    return v5
.end method

.method public final f()V
    .locals 5

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->c0:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    iget v2, v2, Lhb/i0;->c0:I

    iget-object v0, v0, Leb/w2;->h:Leb/u1;

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v0

    invoke-virtual {v4, v2, v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->findViewById(II)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    instance-of v2, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_1

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->stopBounceAnimation()V

    :cond_2
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    iput v1, p0, Lhb/i0;->c0:I

    :cond_3
    return-void
.end method

.method public final findCloseTarget(Lcom/honeyspace/sdk/transition/CloseTarget$Key;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 7

    const-string p2, "key"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p2

    invoke-virtual {p2}, Leb/w2;->i()Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p2

    iget-object v2, p2, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/sdk/transition/CloseTarget$DefaultImpls;->getTargetItemSupplier$default(Lcom/honeyspace/sdk/transition/CloseTarget;Ljava/util/List;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Ljava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p0

    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p2

    if-eqz p2, :cond_1

    new-instance v0, Lan/c;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result p0

    invoke-direct {v0, v1, p0}, Lan/c;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->findCloseTarget(Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;Lan/c;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public final g()V
    .locals 4

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clearOpenFolder: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->c0:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Leb/o0;->f()V

    :cond_0
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    iget-object v0, v0, Leb/w2;->h:Leb/u1;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->removeObservePageMoved(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    :cond_1
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->d()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    const/4 v0, 0x0

    iput-object v0, p0, Leb/o0;->p:Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iput-object v0, v1, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lhb/i0;->u1(FZ)V

    iget v1, v1, Lhb/i0;->P:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v2, 0x2

    invoke-static {v1, p0, v3, v2, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_2
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-object v1, p0, Leb/o0;->s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lhb/i0;->C0(Ljava/lang/String;)V

    const-string v0, "4"

    iput-object v0, p0, Leb/o0;->s:Ljava/lang/String;

    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->e0()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Leb/o0;->p:Landroid/view/ContextThemeWrapper;

    if-nez v0, :cond_1

    :cond_0
    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public final getData()Lcom/honeyspace/sdk/HoneyData;
    .locals 8

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->H:Lcb/h;

    if-eqz v0, :cond_0

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    const-string v1, "open_folder_type"

    iget-object v0, v0, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    invoke-virtual {v4, v1, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xb

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/sdk/HoneyData;->copy$default(Lcom/honeyspace/sdk/HoneyData;ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILjava/lang/Object;)Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Leb/o0;->k:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Lbb/g;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p4, Leb/a;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Leb/a;

    iget v1, v0, Leb/a;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Leb/a;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Leb/a;

    invoke-direct {v0, p0, p4}, Leb/a;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p4, v6, Leb/a;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v6, Leb/a;->n:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget p0, v6, Leb/a;->k:I

    iget p1, v6, Leb/a;->j:I

    iget-object p2, v6, Leb/a;->i:Landroid/graphics/Bitmap;

    iget-object p3, v6, Leb/a;->h:Lbb/g;

    iget-object v0, v6, Leb/a;->e:Leb/o0;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    move v8, p0

    move v7, p1

    move-object p1, p3

    move-object p0, v0

    goto/16 :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p4, p1, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p4, :cond_6

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/model/FolderStyle;->getIconSize()I

    move-result v7

    iget-object v1, p1, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v8

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p4

    invoke-virtual {p4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p4

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {p4, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p4, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget v1, v1, Lhb/i0;->q:I

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v3

    invoke-virtual {v3}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v3

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBg(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p4, v3, v4, v1, v7}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->createBg(Landroid/graphics/Bitmap;Landroid/content/Context;II)Landroid/graphics/Bitmap;

    move-result-object p4

    iput-object p0, v6, Leb/a;->e:Leb/o0;

    iput-object p1, v6, Leb/a;->h:Lbb/g;

    iput-object p4, v6, Leb/a;->i:Landroid/graphics/Bitmap;

    iput v7, v6, Leb/a;->j:I

    iput v8, v6, Leb/a;->k:I

    iput v2, v6, Leb/a;->n:I

    move-object v1, p0

    move-object v2, p1

    move-object v3, p4

    move-object v4, p2

    move v5, p3

    invoke-virtual/range {v1 .. v6}, Leb/o0;->j(Lbb/g;Landroid/graphics/Bitmap;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_3

    return-object v0

    :cond_3
    move-object v9, p4

    move-object p4, p2

    move-object p2, v9

    :goto_1
    check-cast p4, Ljava/lang/Boolean;

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const-string p4, "context.resources"

    invoke-static {p3, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p4, p3, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget-object p1, p1, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getFolderBackground()Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->u0()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->w:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    :goto_2
    const-string p1, "iconStyle: "

    const-string p3, " folderStyle: "

    invoke-static {p1, v8, p3, v7}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getDensity()I

    move-result p2

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p3

    invoke-virtual {p3}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p3

    const-string p4, "createBitmap density: "

    const-string v0, " "

    invoke-static {p4, p2, v0, p1, v0}, Li4/e;->l(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final handleActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "activityResultInfo"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getRequestCode()I

    move-result v2

    const-string v3, " "

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-eq v2, v4, :cond_13

    const/16 v4, 0xa

    const-string v9, "it.getComponentName().packageName"

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_b

    :pswitch_0
    invoke-virtual/range {p0 .. p0}, Leb/o0;->m()Lj8/m0;

    move-result-object v2

    iget-object v6, v0, Leb/o0;->n:Lbb/g;

    iget-object v10, v2, Lj8/m0;->k:Ljava/lang/Object;

    check-cast v10, Lhb/i0;

    iget-boolean v11, v10, Lhb/i0;->i0:Z

    if-eqz v11, :cond_17

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v11

    iget-object v12, v2, Lj8/m0;->l:Ljava/lang/Object;

    if-ne v11, v7, :cond_1

    if-eqz v6, :cond_1

    iget-object v6, v6, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v6, :cond_1

    iget-object v11, v2, Lj8/m0;->h:Ljava/lang/Object;

    move-object v13, v11

    check-cast v13, Lkotlinx/coroutines/CoroutineScope;

    const/4 v14, 0x0

    const/4 v15, 0x0

    new-instance v11, Leb/a1;

    invoke-direct {v11, v10, v6, v5}, Leb/a1;-><init>(Lhb/i0;Lcom/honeyspace/sdk/source/entity/FolderItem;Lkotlin/coroutines/Continuation;)V

    const/16 v17, 0x3

    const/16 v18, 0x0

    move-object/from16 v16, v11

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v5, v2, Lj8/m0;->j:Ljava/lang/Object;

    check-cast v5, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget-object v6, v10, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    new-instance v11, Ljava/util/ArrayList;

    invoke-static {v6, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v11, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v5, v11}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->unLockFolderChildren(Ljava/util/List;)V

    move-object v4, v12

    check-cast v4, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iget v6, v10, Lhb/i0;->i:I

    invoke-virtual {v10}, Lhb/i0;->P0()Z

    move-result v9

    iget-object v2, v2, Lj8/m0;->e:Landroid/content/Context;

    invoke-virtual {v4, v2, v6, v9}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->d(Landroid/content/Context;IZ)V

    iget v2, v10, Lhb/i0;->i:I

    invoke-virtual {v5, v2}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->removeTemporaryUnlocked(I)Z

    :cond_1
    iput-boolean v8, v10, Lhb/i0;->i0:Z

    check-cast v12, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iput v7, v12, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    goto/16 :goto_b

    :pswitch_1
    invoke-virtual/range {p0 .. p0}, Leb/o0;->m()Lj8/m0;

    move-result-object v2

    iget-object v5, v2, Lj8/m0;->k:Ljava/lang/Object;

    check-cast v5, Lhb/i0;

    iget-boolean v6, v5, Lhb/i0;->i0:Z

    if-eqz v6, :cond_17

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v6

    if-ne v6, v7, :cond_3

    iget-object v6, v2, Lj8/m0;->j:Ljava/lang/Object;

    check-cast v6, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget-object v10, v5, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    new-instance v11, Ljava/util/ArrayList;

    invoke-static {v10, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v11, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcb/n;

    invoke-virtual {v10}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v6, v11}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->lockFolderChildren(Ljava/util/List;)V

    :cond_3
    invoke-virtual {v2}, Lj8/m0;->a()V

    iput-boolean v8, v5, Lhb/i0;->i0:Z

    iget-object v2, v2, Lj8/m0;->l:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iput v7, v2, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    goto/16 :goto_b

    :pswitch_2
    invoke-virtual/range {p0 .. p0}, Leb/o0;->m()Lj8/m0;

    move-result-object v2

    iget-object v4, v0, Leb/o0;->n:Lbb/g;

    new-instance v5, Leb/g;

    invoke-direct {v5, v0, v6}, Leb/g;-><init>(Leb/o0;I)V

    new-instance v9, Leb/h;

    invoke-direct {v9, v0, v8}, Leb/h;-><init>(Leb/o0;I)V

    iget-object v10, v2, Lj8/m0;->k:Ljava/lang/Object;

    check-cast v10, Lhb/i0;

    iget-boolean v11, v10, Lhb/i0;->i0:Z

    if-eqz v11, :cond_17

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v11

    if-ne v11, v7, :cond_4

    invoke-virtual {v9}, Leb/h;->invoke()Ljava/lang/Object;

    iput-boolean v6, v10, Lhb/i0;->k0:Z

    iget-object v6, v2, Lj8/m0;->j:Ljava/lang/Object;

    check-cast v6, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget v9, v10, Lhb/i0;->i:I

    invoke-virtual {v6, v9}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->addTemporaryUnlocked(I)V

    invoke-static {v4, v8, v5}, Lj8/m0;->h(Lbb/g;ZLum/c;)V

    :cond_4
    iput-boolean v8, v10, Lhb/i0;->i0:Z

    iget-object v2, v2, Lj8/m0;->l:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iput v7, v2, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    goto/16 :goto_b

    :pswitch_3
    invoke-virtual/range {p0 .. p0}, Leb/o0;->m()Lj8/m0;

    move-result-object v2

    iget-object v10, v0, Leb/o0;->n:Lbb/g;

    new-instance v11, Leb/g;

    invoke-direct {v11, v0, v8}, Leb/g;-><init>(Leb/o0;I)V

    iget-object v12, v2, Lj8/m0;->k:Ljava/lang/Object;

    check-cast v12, Lhb/i0;

    iget-boolean v13, v12, Lhb/i0;->i0:Z

    if-eqz v13, :cond_17

    iget-boolean v13, v12, Lhb/i0;->j0:Z

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v14

    if-ne v14, v7, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getRequestCode()I

    move-result v14

    const/16 v15, 0x7a

    if-ne v14, v15, :cond_5

    move v14, v6

    goto :goto_2

    :cond_5
    move v14, v8

    :goto_2
    iput-boolean v14, v12, Lhb/i0;->j0:Z

    :cond_6
    iget-boolean v14, v12, Lhb/i0;->j0:Z

    iget-object v15, v2, Lj8/m0;->l:Ljava/lang/Object;

    if-eq v13, v14, :cond_12

    if-eqz v10, :cond_9

    iget-object v13, v10, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v13, :cond_7

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/FolderItem;->isLocked()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    :cond_7
    if-nez v5, :cond_8

    goto :goto_3

    :cond_8
    iget-boolean v13, v12, Lhb/i0;->j0:Z

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_3
    iget-boolean v5, v12, Lhb/i0;->j0:Z

    invoke-static {v10, v5, v11}, Lj8/m0;->h(Lbb/g;ZLum/c;)V

    :cond_9
    iput-boolean v8, v12, Lhb/i0;->k0:Z

    iget-boolean v5, v12, Lhb/i0;->j0:Z

    iget-object v10, v12, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    iget-object v11, v2, Lj8/m0;->e:Landroid/content/Context;

    iget-object v2, v2, Lj8/m0;->j:Ljava/lang/Object;

    if-eqz v5, :cond_f

    check-cast v2, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v10, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v5, v13}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcb/n;

    invoke-virtual {v14}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_a
    invoke-virtual {v2, v5}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->lockFolderChildren(Ljava/util/List;)V

    move-object v2, v15

    check-cast v2, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iget v5, v12, Lhb/i0;->i:I

    invoke-virtual {v12}, Lhb/i0;->P0()Z

    move-result v9

    iget-object v13, v12, Lhb/i0;->v:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    new-instance v14, Ljava/util/ArrayList;

    invoke-static {v10, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v14, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcb/n;

    invoke-virtual {v10}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_b
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "context"

    invoke-static {v11, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v5, v13, v14}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->a(ILjava/lang/String;Ljava/util/ArrayList;)V

    const-string v4, "locked_folder_records"

    invoke-virtual {v11, v4, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-virtual {v2, v9}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->f(Z)Ljava/lang/String;

    move-result-object v9

    const-string v10, ""

    invoke-interface {v4, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_11

    const-string v11, ","

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c

    goto/16 :goto_9

    :cond_c
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_d

    goto :goto_6

    :cond_d
    move v6, v8

    :goto_6
    if-eqz v6, :cond_e

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_7

    :cond_e
    invoke-static {v11, v5}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    :goto_7
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "addFolderLockPref update: "

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, " added: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v9, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_9

    :cond_f
    check-cast v2, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v10, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->c()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_10
    invoke-virtual {v2, v5}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->unLockFolderChildren(Ljava/util/List;)V

    move-object v4, v15

    check-cast v4, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iget v5, v12, Lhb/i0;->i:I

    invoke-virtual {v12}, Lhb/i0;->P0()Z

    move-result v6

    invoke-virtual {v4, v11, v5, v6}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->d(Landroid/content/Context;IZ)V

    iget v4, v12, Lhb/i0;->i:I

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->removeTemporaryUnlocked(I)Z

    :cond_11
    :goto_9
    iget-boolean v2, v12, Lhb/i0;->j0:Z

    invoke-virtual {v12}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "locked: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_12
    iput-boolean v8, v12, Lhb/i0;->i0:Z

    check-cast v15, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iput v7, v15, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    goto :goto_b

    :cond_13
    invoke-virtual/range {p0 .. p0}, Leb/o0;->p()Leb/w2;

    move-result-object v2

    invoke-virtual {v2}, Leb/w2;->i()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    iget-object v2, v2, Lhb/i0;->g0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v2, :cond_17

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getResultCode()I

    move-result v4

    if-ne v4, v7, :cond_16

    invoke-virtual {v2}, Lhb/i0;->Z()Lhb/x0;

    move-result-object v4

    iget-object v7, v2, Lhb/i0;->g0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getData()Landroid/content/Intent;

    move-result-object v9

    invoke-virtual {v4, v9, v7}, Lhb/x0;->c(Landroid/content/Intent;Lcom/honeyspace/sdk/source/entity/PendingItem;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v4

    if-eqz v4, :cond_17

    iget-object v7, v2, Lhb/i0;->g0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v7, :cond_14

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getRank()I

    move-result v7

    goto :goto_a

    :cond_14
    iget-object v7, v2, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    :goto_a
    invoke-virtual {v2}, Lhb/i0;->P0()Z

    move-result v9

    invoke-virtual {v2, v7, v4, v9, v6}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v4

    if-nez v4, :cond_15

    goto :goto_b

    :cond_15
    invoke-virtual {v2, v4, v6}, Lhb/i0;->e(Lcb/n;Z)V

    invoke-virtual {v4}, Lcb/n;->e()I

    move-result v7

    invoke-virtual {v2, v7, v6}, Lhb/i0;->m1(IZ)V

    invoke-virtual {v2, v4}, Lhb/i0;->X0(Lcb/n;)V

    invoke-virtual {v2, v8}, Lhb/i0;->Y0(Z)V

    iput-object v5, v2, Lhb/i0;->g0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    goto :goto_b

    :cond_16
    iput-object v5, v2, Lhb/i0;->g0:Lcom/honeyspace/sdk/source/entity/PendingItem;

    :cond_17
    :goto_b
    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "handleActivityResult: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7a
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Lcb/n;Z)Lcom/honeyspace/ui/common/iconview/FolderIconInfo;
    .locals 7

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconBySoftwareConfig()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " bitmap null: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconState;->needToShowGrayIcon()Z

    move-result v1

    if-ne v1, v3, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v4

    invoke-virtual {v4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " gray icon: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/IconState;->needToShowRestoredIcon()Z

    move-result v4

    if-ne v4, v3, :cond_3

    move v2, v3

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v4

    invoke-virtual {v4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " restored icon: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    new-instance v4, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconBySoftwareConfig()Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v5, :cond_5

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    :cond_5
    sget-object v0, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/FolderStyle;->getIconSize()I

    move-result p0

    invoke-virtual {p1}, Lcb/n;->e()I

    move-result p1

    invoke-virtual {v0, p0, p1, p2, v3}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getChildPosition(IIZZ)Landroid/graphics/Point;

    move-result-object p0

    invoke-direct {v4, v5, p0, v1, v2}, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;-><init>(Ljava/lang/Object;Landroid/graphics/Point;ZZ)V

    return-object v4
.end method

.method public final j(Lbb/g;Landroid/graphics/Bitmap;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v7, p0

    move-object/from16 v0, p5

    instance-of v1, v0, Leb/c;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Leb/c;

    iget v2, v1, Leb/c;->j:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Leb/c;->j:I

    goto :goto_0

    :cond_0
    new-instance v1, Leb/c;

    invoke-direct {v1, v7, v0}, Leb/c;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v8, v1

    iget-object v0, v8, Leb/c;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    iget v1, v8, Leb/c;->j:I

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v11, :cond_1

    iget-object v1, v8, Leb/c;->e:Leb/o0;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v6, p1

    iget-object v0, v6, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx0/h;

    goto :goto_1

    :cond_3
    move-object v0, v10

    :goto_1
    instance-of v1, v0, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    if-eqz v1, :cond_4

    check-cast v0, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    move-object v12, v0

    goto :goto_2

    :cond_4
    move-object v12, v10

    :goto_2
    const/4 v13, 0x0

    if-nez v12, :cond_5

    const-string v0, "skip createIconWithBg, supplier is null"

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_5
    if-eqz p4, :cond_7

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_6

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v0

    if-nez v0, :cond_6

    move v0, v11

    goto :goto_3

    :cond_6
    move v0, v13

    :goto_3
    if-eqz v0, :cond_7

    const-string v0, "skip createIconWithBg, updateIconJob is not active"

    invoke-static {v12, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_7
    sget-object v14, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v15, Lr9/p;

    const/4 v5, 0x6

    move-object v0, v15

    move-object v1, v12

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p0

    invoke-direct/range {v0 .. v5}, Lr9/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-string v0, "Folder> createIconWithBg"

    invoke-virtual {v14, v0, v15}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    invoke-virtual {v12, v13}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->setDrawOnlyIcon(Z)V

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_8

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v13

    new-instance v14, Leb/d;

    const/4 v15, 0x0

    move-object v0, v14

    move-object v1, v12

    move/from16 v2, p4

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object v6, v15

    invoke-direct/range {v0 .. v6}, Leb/d;-><init>(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;ZLeb/o0;Lbb/g;Landroid/graphics/drawable/Drawable;Lkotlin/coroutines/Continuation;)V

    iput-object v7, v8, Leb/c;->e:Leb/o0;

    iput v11, v8, Leb/c;->j:I

    invoke-static {v13, v14, v8}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_8

    return-object v9

    :cond_8
    move-object v1, v7

    :goto_4
    invoke-virtual {v1}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iput-object v10, v0, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public final k(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 11

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->b0()Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_1

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v1

    invoke-virtual {v1}, Leb/w2;->h()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->getItemCount()I

    move-result v4

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_1

    invoke-virtual {v1, v5}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->e(I)Leb/e2;

    move-result-object v6

    if-eqz v6, :cond_0

    iget-object v7, v6, Leb/e2;->e:Lbb/i;

    iget-object v8, v7, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "loadRemainHolderItems position: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " childCount: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v7, v7, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-nez v7, :cond_0

    invoke-virtual {v3, v6, v5}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->addRemainHolderItems(Landroidx/recyclerview/widget/t2;I)V

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lhb/i0;->B0()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lhb/i0;->o(Z)V

    iget-object v3, p0, Leb/o0;->n:Lbb/g;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    iget-object v3, v3, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->isInTouchMode()Z

    move-result v3

    if-nez v3, :cond_2

    move v3, v1

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v3

    invoke-virtual {v3}, Leb/w2;->h()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    :cond_3
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v5

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v3, v6, v5, v1}, Leb/w2;->b(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v3

    iget-object v3, v3, Leb/w2;->h:Leb/u1;

    const/4 v5, 0x0

    iget-object v6, p0, Leb/o0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    if-eqz v3, :cond_4

    invoke-interface {v3}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_4

    const-string v7, "OpenQuickOption"

    invoke-static {v6, v7}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v7

    if-eqz v7, :cond_4

    new-instance v8, Leb/d0;

    invoke-direct {v8, p0, v5}, Leb/d0;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v7, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_4
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v3

    iget-object v3, v3, Leb/w2;->h:Leb/u1;

    if-eqz v3, :cond_5

    invoke-interface {v3}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_5

    const-string v7, "CloseQuickOption"

    invoke-static {v6, v7}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    if-eqz v6, :cond_5

    new-instance v7, Leb/w;

    invoke-direct {v7, p0, v5}, Leb/w;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v6, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_5
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v6

    const-string v7, "accessibilityUtils"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_2

    :cond_6
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "updateFolderAccessibility, state="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of p1, p1, Lcom/honeyspace/sdk/OpenFolderMode;

    if-eqz p1, :cond_8

    invoke-virtual {v3}, Leb/w2;->h()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updatePageAccessibility(I)V

    :cond_7
    invoke-virtual {v3}, Leb/w2;->h()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    :cond_8
    :goto_2
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p1

    iget-object v2, p1, Leb/w2;->j:Lhb/i0;

    const-string v3, "folderViewModel"

    if-eqz v2, :cond_22

    iget-object v6, v2, Lhb/i0;->H:Lcb/h;

    if-nez v6, :cond_9

    goto/16 :goto_9

    :cond_9
    iget-object v2, v2, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-nez v2, :cond_a

    goto/16 :goto_9

    :cond_a
    new-instance v7, Landroid/graphics/Point;

    iget-object v8, p1, Leb/w2;->j:Lhb/i0;

    if-eqz v8, :cond_21

    iget v9, v8, Lhb/i0;->E:I

    iget v8, v8, Lhb/i0;->F:I

    invoke-direct {v7, v9, v8}, Landroid/graphics/Point;-><init>(II)V

    iget-object v6, v6, Lcb/h;->h:Lcb/g;

    iget-object v8, v6, Lcb/g;->i:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    goto/16 :goto_9

    :cond_b
    iget-object v6, v6, Lcb/g;->i:Ljava/util/List;

    instance-of v8, v6, Ljava/util/Collection;

    if-eqz v8, :cond_c

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_c

    goto :goto_5

    :cond_c
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Point;

    iget v9, v8, Landroid/graphics/Point;->x:I

    iget v10, v7, Landroid/graphics/Point;->x:I

    if-lt v9, v10, :cond_f

    iget v8, v8, Landroid/graphics/Point;->y:I

    iget v9, v7, Landroid/graphics/Point;->y:I

    if-ge v8, v9, :cond_e

    goto :goto_3

    :cond_e
    move v8, v4

    goto :goto_4

    :cond_f
    :goto_3
    move v8, v1

    :goto_4
    if-eqz v8, :cond_d

    move v6, v1

    goto :goto_6

    :cond_10
    :goto_5
    move v6, v4

    :goto_6
    if-eqz v6, :cond_16

    iget-object v6, p1, Leb/w2;->h:Leb/u1;

    if-eqz v6, :cond_16

    invoke-interface {v6}, Leb/s1;->getFirstIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v6

    if-eqz v6, :cond_16

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v7

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v2

    if-ne v7, v2, :cond_11

    goto :goto_9

    :cond_11
    iget-object v2, p1, Leb/w2;->j:Lhb/i0;

    if-eqz v2, :cond_15

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    iget-object v7, v2, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-nez v7, :cond_12

    goto :goto_7

    :cond_12
    invoke-virtual {v7, v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconSize(I)V

    :goto_7
    iget-object v2, v2, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcb/n;

    invoke-virtual {v7}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-nez v7, :cond_13

    goto :goto_8

    :cond_13
    invoke-virtual {v7, v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconSize(I)V

    goto :goto_8

    :cond_14
    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "setAdjustedIconStyle "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_9

    :cond_15
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_16
    :goto_9
    invoke-virtual {v0}, Lhb/i0;->N0()Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p1

    iget-object p1, p1, Leb/w2;->h:Leb/u1;

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Leb/u1;->getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p1

    if-eqz p1, :cond_17

    invoke-virtual {p1, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getViewHolder(I)Landroidx/recyclerview/widget/t2;

    move-result-object p1

    goto :goto_a

    :cond_17
    move-object p1, v5

    :goto_a
    instance-of v0, p1, Leb/e2;

    if-eqz v0, :cond_18

    check-cast p1, Leb/e2;

    goto :goto_b

    :cond_18
    move-object p1, v5

    :goto_b
    if-eqz p1, :cond_19

    iget-object p1, p1, Leb/e2;->e:Lbb/i;

    if-eqz p1, :cond_19

    iget-object p1, p1, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    if-eqz p1, :cond_19

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->d(Z)V

    :cond_19
    iget-object p1, p0, Leb/o0;->n:Lbb/g;

    if-eqz p1, :cond_1a

    iget-object p1, p1, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx0/h;

    goto :goto_c

    :cond_1a
    move-object p1, v5

    :goto_c
    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    if-eqz v0, :cond_1b

    check-cast p1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    goto :goto_d

    :cond_1b
    move-object p1, v5

    :goto_d
    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getDrawOnlyIcon()Z

    move-result p1

    if-ne p1, v1, :cond_1c

    goto :goto_e

    :cond_1c
    move v1, v4

    :goto_e
    if-eqz v1, :cond_20

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "doOnOpenFolderStateEnd drawOnlyIcon "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Leb/o0;->n:Lbb/g;

    if-eqz p1, :cond_1d

    iget-object p1, p1, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx0/h;

    goto :goto_f

    :cond_1d
    move-object p1, v5

    :goto_f
    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    if-eqz v0, :cond_1e

    move-object v5, p1

    check-cast v5, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    :cond_1e
    if-nez v5, :cond_1f

    goto :goto_10

    :cond_1f
    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->setDrawOnlyIcon(Z)V

    :cond_20
    :goto_10
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_21
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_22
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final l(Ljava/util/Map;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12

    instance-of v0, p3, Leb/e;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Leb/e;

    iget v1, v0, Leb/e;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Leb/e;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Leb/e;

    invoke-direct {v0, p0, p3}, Leb/e;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Leb/e;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Leb/e;->n:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-boolean p0, v0, Leb/e;->k:Z

    iget-object p1, v0, Leb/e;->j:Ljava/util/Collection;

    iget-object p2, v0, Leb/e;->i:Ljava/util/Iterator;

    iget-object v2, v0, Leb/e;->h:Ljava/util/Collection;

    iget-object v4, v0, Leb/e;->e:Leb/o0;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v11, v0

    move v0, p0

    move-object p0, v4

    move-object v4, v1

    move-object v1, v11

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p3

    invoke-virtual {p3, p1}, Lhb/i0;->G(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcb/n;

    invoke-virtual {v4}, Lcb/n;->e()I

    move-result v4

    sget-object v5, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getMaxCountInPreview()I

    move-result v5

    if-ge v4, v5, :cond_4

    move v4, v3

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_3

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    new-instance p1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p3, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move-object v11, p3

    move p3, p2

    move-object p2, v11

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcb/n;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    invoke-virtual {v4}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Leb/f;

    const/4 v4, 0x0

    invoke-direct {v8, p0, v2, p3, v4}, Leb/f;-><init>(Leb/o0;Lcb/n;ZLkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v2

    iput-object p0, v0, Leb/e;->e:Leb/o0;

    iput-object p1, v0, Leb/e;->h:Ljava/util/Collection;

    iput-object p2, v0, Leb/e;->i:Ljava/util/Iterator;

    iput-object p1, v0, Leb/e;->j:Ljava/util/Collection;

    iput-boolean p3, v0, Leb/e;->k:Z

    iput v3, v0, Leb/e;->n:I

    invoke-interface {v2, v0}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_6

    return-object v1

    :cond_6
    move-object v4, v1

    move-object v1, v0

    move v0, p3

    move-object p3, v2

    move-object v2, p1

    :goto_4
    check-cast p3, Lcom/honeyspace/ui/common/iconview/FolderIconInfo;

    invoke-interface {p1, p3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move p3, v0

    move-object v0, v1

    move-object p1, v2

    move-object v1, v4

    goto :goto_3

    :cond_7
    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public final locateApp(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 6

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "locateApp item: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0, p1}, Lhb/i0;->y(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcb/n;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Leb/k;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Leb/k;-><init>(Leb/o0;Lcb/n;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final m()Lj8/m0;
    .locals 0

    iget-object p0, p0, Leb/o0;->r:Lj8/m0;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "folderLockOperator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public abstract n()Lhb/i0;
.end method

.method public o(Lbb/g;)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v1, v1, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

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

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7fff

    const/16 v19, 0x0

    invoke-static/range {v2 .. v19}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setHideLabel(Z)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v3

    new-instance v4, Landroid/graphics/Point;

    iget-object v5, v3, Lhb/i0;->H:Lcb/h;

    if-eqz v5, :cond_0

    iget-object v5, v5, Lcb/h;->t:Lcb/i;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lcb/i;->e()I

    move-result v5

    goto :goto_0

    :cond_0
    move v5, v2

    :goto_0
    invoke-direct {v4, v5, v2}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconPadding(Landroid/graphics/Point;)V

    invoke-virtual {v3}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v4

    const/4 v5, 0x0

    const-string v6, "whiteBgColorUpdater"

    const/4 v7, 0x1

    if-nez v4, :cond_2

    invoke-virtual {v3}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/FolderStyle;->getHasIconTitleBg()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "set title bg Color "

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Leb/o0;->whiteBgColorUpdater:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1, v7}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->changeWhiteBgTextColor(Lcom/honeyspace/sdk/source/entity/IconStyle;I)V

    goto/16 :goto_4

    :cond_1
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_2
    invoke-virtual {v3}, Lhb/i0;->q0()Z

    move-result v4

    const/high16 v8, -0x1000000

    const/4 v9, -0x1

    if-eqz v4, :cond_4

    invoke-virtual {v3}, Lhb/i0;->D()Z

    move-result v0

    if-eqz v0, :cond_3

    move v8, v9

    :cond_3
    invoke-virtual {v1, v8}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    goto/16 :goto_4

    :cond_4
    invoke-virtual {v3}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/FolderStyle;->isNightModeTheme()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "set white Color "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    goto/16 :goto_4

    :cond_5
    invoke-virtual {v3}, Lhb/i0;->K0()Z

    move-result v4

    if-nez v4, :cond_b

    invoke-virtual {v3}, Lhb/i0;->r0()Z

    move-result v4

    if-nez v4, :cond_b

    iget-object v4, v3, Lhb/i0;->H:Lcb/h;

    if-eqz v4, :cond_6

    iget-boolean v4, v4, Lcb/h;->r:Z

    if-ne v4, v7, :cond_6

    goto :goto_1

    :cond_6
    move v7, v2

    :goto_1
    if-eqz v7, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v3}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/FolderStyle;->isDefaultTheme()Z

    move-result v4

    if-eqz v4, :cond_9

    iget-object v4, v0, Leb/o0;->whiteBgColorUpdater:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    if-eqz v4, :cond_8

    invoke-virtual {v4}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->getDarkFont()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_2

    :cond_8
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_9
    :goto_2
    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v4

    invoke-virtual {v4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "set dark font Color "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Leb/o0;->whiteBgColorUpdater:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    if-eqz v0, :cond_a

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->changeWhiteBgTextColor(Lcom/honeyspace/sdk/source/entity/IconStyle;I)V

    goto :goto_4

    :cond_a
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_b
    :goto_3
    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "set black Color "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    :cond_c
    :goto_4
    return-object v1
.end method

.method public final onDataChanged(Lum/a;)V
    .locals 3

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDataChanged: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDataChanged loading: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    new-instance v1, La2/c;

    const/16 v2, 0x13

    invoke-direct {v1, v2, p0, p1}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, v0, Lhb/i0;->n:Lum/c;

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    iget p0, p0, Lhb/i0;->i:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, p0, v1, v0}, Lhb/i0;->U0(IZZ)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Leb/q;

    invoke-direct {v1, p0}, Leb/q;-><init>(Leb/o0;)V

    const-string p0, "folderpot onDestroy"

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public final onHomeKeyClick()V
    .locals 4

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-boolean v1, v0, Lhb/i0;->j0:Z

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Lhb/i0;->i0:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lhb/i0;->i0:Z

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v1

    const/4 v2, -0x1

    iput v2, v1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    :cond_0
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v1

    invoke-virtual {v1}, Leb/w2;->i()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lhb/i0;->N0()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "home key clicked while open folder dragging "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v1}, Lhb/i0;->w(Ljava/util/ArrayList;)V

    :cond_2
    return-void
.end method

.method public final onSearchKeyClick()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/KeyEventActionReceiver$DefaultImpls;->onSearchKeyClick(Lcom/honeyspace/sdk/KeyEventActionReceiver;)V

    return-void
.end method

.method public final onUiModeUpdated()V
    .locals 3

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Leb/h;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Leb/h;-><init>(Leb/o0;I)V

    const-string p0, "Folder> onUiModeUpdated"

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public final onViewCreated()V
    .locals 3

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    new-instance v0, Lcom/honeyspace/ui/honeypots/folder/presentation/AbsFolderPot$onViewCreated$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/AbsFolderPot$onViewCreated$1;-><init>(Leb/o0;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->observeUiLifecycle(Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onViewCreated "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final p()Leb/w2;
    .locals 0

    iget-object p0, p0, Leb/o0;->openFolderStore:Leb/w2;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "openFolderStore"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;
    .locals 0

    iget-object p0, p0, Leb/o0;->l:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    return-object p0
.end method

.method public final r()Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;
    .locals 0

    iget-object p0, p0, Leb/o0;->m:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    return-object p0
.end method

.method public final refresh(I)V
    .locals 0

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0, p1}, Lhb/i0;->h1(I)V

    return-void
.end method

.method public final resetLocatedApp()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/ItemSearchable$DefaultImpls;->resetLocatedApp(Lcom/honeyspace/sdk/ItemSearchable;)V

    return-void
.end method

.method public final s()V
    .locals 6

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v1

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p0

    iget v2, v0, Lhb/i0;->i:I

    invoke-virtual {v0}, Lhb/i0;->P0()Z

    move-result v3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "context"

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "locked_folder_records"

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->f(Z)Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v1, ","

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v5

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {v0}, Lhb/i0;->c0()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v5, 0x1

    :cond_1
    iput-boolean v5, v0, Lhb/i0;->j0:Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p0

    const-string v0, "Folder "

    invoke-static {v0, p0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u()Z
    .locals 4

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->e0()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->P:I

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v2, :cond_1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq p0, v0, :cond_2

    move v1, v2

    :cond_2
    return v1

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq p0, v0, :cond_4

    move v1, v2

    :cond_4
    return v1
.end method

.method public v(Z)V
    .locals 8

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onItemRefreshed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iput-object v1, v0, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Leb/o0;->y()V

    iget-object v0, p0, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_1

    iget-object v2, v0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    const/4 v3, 0x2

    invoke-static {p0, v2, p1, v3}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    iget-object p1, v0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Leb/l0;

    invoke-direct {v5, p1, v1}, Leb/l0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method

.method public w(ILcom/honeyspace/sdk/HoneyState;ZZ)V
    .locals 16

    move-object/from16 v9, p0

    move/from16 v10, p1

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v11

    invoke-virtual/range {p0 .. p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->i()Z

    move-result v0

    const-string v1, " "

    if-nez v0, :cond_11

    iget-object v0, v11, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_11

    iget-boolean v0, v11, Lhb/i0;->N:Z

    if-eqz v0, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-virtual {v11}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "open folder pageRank: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v11}, Lhb/i0;->e0()Z

    move-result v0

    const/4 v12, 0x0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v2, Ln0/g;->a:Ljava/lang/Object;

    const-class v2, Landroid/hardware/display/DisplayManager;

    invoke-static {v0, v2}, Lo0/c;->b(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    check-cast v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v12}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    const-string v2, "displayManager.getDisplay(Display.DEFAULT_DISPLAY)"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/view/ContextThemeWrapper;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v4

    iget v4, v4, Lhb/i0;->P:I

    const/4 v5, 0x4

    if-eq v4, v5, :cond_2

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    const/16 v4, 0x7f6

    goto :goto_1

    :cond_2
    :goto_0
    const/16 v4, 0x8b2

    :goto_1
    invoke-virtual {v3, v0, v4, v1}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f140389

    invoke-direct {v2, v0, v3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object v2, v9, Leb/o0;->p:Landroid/view/ContextThemeWrapper;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    new-instance v2, Li1/a;

    const/16 v3, 0xa

    invoke-direct {v2, v3, v9, v11}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v2, v0, Leb/w2;->o:Lum/a;

    goto :goto_2

    :cond_3
    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/jvm/internal/e;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Cannot find system service "

    const-string v2, "."

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_2
    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->e(Landroid/content/Context;)Lcb/g;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "deviceType"

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lcb/g;->k:Lcb/g;

    if-eq v2, v4, :cond_6

    sget-object v4, Lcb/g;->n:Lcb/g;

    if-eq v2, v4, :cond_6

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->y:Z

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    sget-object v0, Lcom/honeyspace/ui/common/model/FolderType$FullType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$FullType;

    goto :goto_4

    :cond_6
    :goto_3
    sget-object v0, Lcom/honeyspace/ui/common/model/FolderType$PopupType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    :goto_4
    invoke-virtual {v11, v3, v2, v0}, Lhb/i0;->x1(Landroid/content/Context;Lcb/g;Lcom/honeyspace/ui/common/model/FolderType;)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->p()Leb/w2;

    move-result-object v13

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-object v2, v9, Leb/o0;->openFolderFactory:Leb/o2;

    if-eqz v2, :cond_10

    const-string v3, "folderViewModel"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "honeySharedData"

    iget-object v4, v9, Leb/o0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v13, Leb/w2;->j:Lhb/i0;

    iput-object v2, v13, Leb/w2;->k:Leb/o2;

    iput-object v4, v13, Leb/w2;->l:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v4

    iget-object v0, v9, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_7

    iget-object v5, v0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-object v6, v5

    goto :goto_5

    :cond_7
    move-object v6, v1

    :goto_5
    if-eqz v0, :cond_8

    iget-object v0, v0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-object v7, v0

    goto :goto_6

    :cond_8
    move-object v7, v1

    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    const-string v14, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot"

    invoke-static {v0, v14}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    const-string v15, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v0, v15}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v0

    check-cast v8, Landroid/view/ViewGroup;

    move-object v0, v13

    move-object v1, v2

    move-object v2, v3

    move-object/from16 v3, p0

    move/from16 v5, p1

    invoke-virtual/range {v0 .. v8}, Leb/w2;->j(Landroid/content/Context;Landroid/view/LayoutInflater;Leb/o0;Lcom/honeyspace/common/utils/AccessibilityUtils;ILcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/ui/common/iconview/FolderIconView;Landroid/view/ViewGroup;)V

    iget-object v0, v9, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_9

    invoke-virtual {v9, v0}, Leb/o0;->o(Lbb/g;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iput-object v0, v1, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v13}, Leb/w2;->h()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v0

    if-eqz v0, :cond_9

    move/from16 v1, p4

    invoke-virtual {v9, v0, v10, v1}, Leb/o0;->z(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;IZ)V

    :cond_9
    invoke-virtual {v11}, Lhb/i0;->e0()Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, v9, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_a

    invoke-virtual/range {p0 .. p0}, Leb/o0;->p()Leb/w2;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    invoke-static {v3, v14}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v3

    invoke-static {v3, v15}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/view/ViewGroup;

    const-string v4, "icon.folderIconView"

    iget-object v0, v0, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3, v0}, Leb/w2;->f(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/iconview/IconView;)V

    :cond_a
    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0, v12}, Lhb/i0;->p1(Z)V

    iget-object v0, v9, Leb/o0;->e:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->P0()Z

    move-result v0

    if-nez v0, :cond_b

    sget-object v7, Lcom/honeyspace/sdk/AppScreen$OpenPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenPopupFolder;

    const-wide/16 v2, 0x15e

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object v1, v7

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->doOnStateChangeStart$default(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;JZILjava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->p:Lcom/honeyspace/sdk/HoneyState;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v9, v7, v0}, Leb/o0;->changeState(Lcom/honeyspace/sdk/HoneyState;F)V

    invoke-virtual {v9, v7}, Leb/o0;->doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->c()V

    goto :goto_7

    :cond_b
    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    move-object/from16 v1, p2

    move/from16 v2, p3

    invoke-virtual {v0, v1, v2}, Lhb/i0;->v0(Lcom/honeyspace/sdk/HoneyState;Z)V

    :cond_c
    :goto_7
    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->k0()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_d

    invoke-virtual {v0}, Lhb/i0;->P0()Z

    move-result v1

    if-eqz v1, :cond_d

    iget v0, v0, Lhb/i0;->r:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_d

    move v0, v2

    goto :goto_8

    :cond_d
    move v0, v12

    :goto_8
    if-eqz v0, :cond_f

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.honeyspace.data.prefs"

    invoke-virtual {v0, v1, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "work_folder_edu_work"

    invoke-interface {v0, v3, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual/range {p0 .. p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    iget-object v0, v0, Leb/w2;->h:Leb/u1;

    if-eqz v0, :cond_f

    iget-object v4, v9, Leb/o0;->workProfileStringCache:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    if-eqz v4, :cond_e

    invoke-interface {v0, v4}, Leb/s1;->setEducationWork(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_9

    :cond_e
    const-string v0, "workProfileStringCache"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_f
    :goto_9
    return-void

    :cond_10
    const-string v0, "openFolderFactory"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_11
    :goto_a
    invoke-virtual/range {p0 .. p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->i()Z

    move-result v0

    iget-object v2, v11, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    iget-boolean v3, v11, Lhb/i0;->N:Z

    invoke-virtual {v11}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "skip open folder reason: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final y()V
    .locals 7

    iget-object v0, p0, Leb/o0;->n:Lbb/g;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "resetItemChildren: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget-object v1, v1, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    :cond_0
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-static {v2}, Lhb/i0;->j0(Lhb/i0;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcb/n;

    iget-object v4, v0, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-virtual {v3}, Lcb/n;->e()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    :cond_1
    invoke-virtual {v3}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "resetItemChildren put: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget-boolean v0, v0, Lhb/i0;->j0:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    move-result-object p0

    invoke-virtual {p0}, Lj8/m0;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_4
    :goto_1
    return-void
.end method

.method public final z(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;IZ)V
    .locals 16

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move/from16 v13, p2

    new-instance v14, Leb/m2;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v2

    iget-object v4, v11, Leb/o0;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    const/4 v15, 0x0

    if-eqz v4, :cond_b

    iget-object v5, v11, Leb/o0;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    if-eqz v5, :cond_a

    iget-object v6, v11, Leb/o0;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz v6, :cond_9

    iget-object v7, v11, Leb/o0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual/range {p0 .. p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    iget-object v0, v0, Leb/w2;->h:Leb/u1;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    goto :goto_0

    :cond_0
    move-object v9, v15

    :goto_0
    iget-object v10, v11, Leb/o0;->vibratorUtil:Lcom/honeyspace/ui/common/util/VibratorUtil;

    if-eqz v10, :cond_8

    move-object v0, v14

    move-object/from16 v3, p0

    invoke-direct/range {v0 .. v10}, Leb/m2;-><init>(Lhb/i0;Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/HoneySharedData;Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/ui/common/util/VibratorUtil;)V

    invoke-virtual {v12, v14}, Lcom/honeyspace/ui/common/FastRecyclerView;->setAdapter(Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;)V

    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->b0()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    if-nez v13, :cond_2

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    move v0, v2

    goto :goto_2

    :cond_2
    :goto_1
    move v0, v1

    :goto_2
    invoke-virtual/range {p0 .. p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v3

    const-string v4, "folderViewModel"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v4

    if-eqz v4, :cond_7

    iput-object v3, v12, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    iget-object v3, v3, Lhb/i0;->H:Lcb/h;

    if-eqz v3, :cond_3

    iget-boolean v3, v3, Lcb/h;->r:Z

    if-ne v3, v1, :cond_3

    move v3, v1

    goto :goto_3

    :cond_3
    move v3, v2

    :goto_3
    if-eqz v3, :cond_4

    const/16 v3, 0xa

    goto :goto_4

    :cond_4
    const/4 v3, 0x3

    :goto_4
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v5

    invoke-virtual {v5, v3}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->setState(I)V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->getItemCount()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "setup addItemsAtOnce: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " itemCount: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v5, v2

    :goto_5
    if-ge v5, v3, :cond_7

    const/4 v6, 0x2

    invoke-static {v12, v5, v2, v6, v15}, Lcom/honeyspace/ui/common/FastRecyclerView;->createViewHolder$default(Lcom/honeyspace/ui/common/FastRecyclerView;IZILjava/lang/Object;)Landroidx/recyclerview/widget/t2;

    move-result-object v7

    check-cast v7, Leb/e2;

    if-nez v0, :cond_6

    if-ge v5, v6, :cond_5

    goto :goto_6

    :cond_5
    move v6, v2

    goto :goto_7

    :cond_6
    :goto_6
    move v6, v1

    :goto_7
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "setup bindViewHolder "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v12, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4, v7, v5, v6}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->bindViewHolder(Landroidx/recyclerview/widget/t2;IZ)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_7
    invoke-virtual {v12, v11}, Lcom/honeyspace/ui/common/FastRecyclerView;->observePageMoved(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    invoke-virtual {v0, v13}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->moveToPageImmediately(I)V

    return-void

    :cond_8
    const-string v0, "vibratorUtil"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v15

    :cond_9
    const-string v0, "honeySystemSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v15

    :cond_a
    const-string v0, "shortcutDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v15

    :cond_b
    const-string v0, "quickOptionUtil"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v15
.end method
