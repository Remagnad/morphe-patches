.class public final Lxa/l;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Lcom/honeyspace/common/log/SALogging;

.field public final j:Ljava/lang/String;

.field public final k:Landroidx/lifecycle/ViewModelLazy;

.field public l:Lva/a;

.field public m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

.field public final n:Lcom/android/systemui/plugins/omni/b;

.field public final o:Ljava/util/LinkedHashMap;

.field public p:I

.field public q:Landroidx/appcompat/widget/SearchView;

.field public r:Landroid/widget/EditText;

.field public final s:Z

.field public t:Z

.field public u:Ljava/lang/String;

.field public final v:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/log/SALogging;)V
    .locals 8
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lxa/l;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lxa/l;->h:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p4, p0, Lxa/l;->i:Lcom/honeyspace/common/log/SALogging;

    const-string p2, "AppPickerPot"

    iput-object p2, p0, Lxa/l;->j:Ljava/lang/String;

    new-instance v4, Lxa/j;

    invoke-direct {v4, p0}, Lxa/j;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v3, Lr9/l;

    const/4 p2, 0x5

    invoke-direct {v3, p0, p2}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance p2, Landroidx/lifecycle/ViewModelLazy;

    const-class p4, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    invoke-static {p4}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p2

    invoke-direct/range {v1 .. v7}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lxa/l;->k:Landroidx/lifecycle/ViewModelLazy;

    new-instance p2, Lcom/android/systemui/plugins/omni/b;

    const/16 p4, 0x9

    invoke-direct {p2, p4}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    iput-object p2, p0, Lxa/l;->n:Lcom/android/systemui/plugins/omni/b;

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Lxa/l;->o:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p1

    const/4 p2, 0x0

    const/4 p4, 0x1

    if-ne p1, p4, :cond_0

    move p1, p4

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    iput-boolean p1, p0, Lxa/l;->s:Z

    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p3, p2, p4, v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    move p2, p4

    :cond_2
    iput-boolean p2, p0, Lxa/l;->v:Z

    return-void
.end method

.method public static final synthetic a(Lxa/l;)Landroidx/picker/widget/SeslAppPickerSelectLayout;
    .locals 0

    iget-object p0, p0, Lxa/l;->m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    return-object p0
.end method


# virtual methods
.method public final b()V
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lxa/l;->i:Lcom/honeyspace/common/log/SALogging;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v3

    iget v3, v3, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->q:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    const-string v3, "706"

    goto :goto_0

    :cond_0
    sget-object v3, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {v3}, Lcom/honeyspace/common/utils/AppPickerUtils;->isHomeFolder()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "305"

    goto :goto_0

    :cond_1
    const-string v3, "405"

    :goto_0
    sget-object v11, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {v11}, Lcom/honeyspace/common/utils/AppPickerUtils;->isFolderOpened()Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "3043"

    goto :goto_1

    :cond_2
    const-string v4, "3053"

    :goto_1
    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lxa/d;

    const/4 v1, 0x0

    invoke-direct {v15, v0, v1}, Lxa/d;-><init>(Lxa/l;Lkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 v0, 0x0

    invoke-virtual {v11, v0}, Lcom/honeyspace/common/utils/AppPickerUtils;->setAppsPickerState(Z)V

    return-void
.end method

.method public final c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;
    .locals 0

    iget-object p0, p0, Lxa/l;->k:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    return-object p0
.end method

.method public final clear()V
    .locals 3

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clear()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    const-string v2, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setRootView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final createView()Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0024

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    const-string v6, "context as Activity).window.decorView"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v6

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->j:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v6

    const/16 v7, 0x20

    const/16 v8, 0x8

    const/4 v9, 0x1

    const/16 v10, 0x10

    if-nez v6, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v6, v6, 0x30

    if-ne v6, v7, :cond_0

    move v6, v9

    goto :goto_0

    :cond_0
    move v6, v4

    :goto_0
    if-nez v6, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f05000a

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-interface {v6, v8, v8}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_1
    invoke-virtual {v5}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-interface {v5, v10, v10}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    goto :goto_2

    :cond_2
    invoke-virtual {v5}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v6

    const v7, 0x7f060506

    if-eqz v6, :cond_3

    invoke-interface {v6, v4, v7}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_3
    invoke-virtual {v5}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-interface {v5, v4, v7}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    goto :goto_2

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v6, v6, 0x30

    if-ne v6, v7, :cond_5

    move v6, v9

    goto :goto_1

    :cond_5
    move v6, v4

    :goto_1
    if-eqz v6, :cond_7

    invoke-virtual {v5}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v6

    if-eqz v6, :cond_6

    invoke-interface {v6, v4, v8}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_6
    invoke-virtual {v5}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-interface {v5, v4, v10}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    goto :goto_2

    :cond_7
    invoke-virtual {v5}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v6

    if-eqz v6, :cond_8

    invoke-interface {v6, v8, v8}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_8
    invoke-virtual {v5}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-interface {v5, v10, v10}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_9
    :goto_2
    sget-object v5, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {v5, v9}, Lcom/honeyspace/common/utils/AppPickerUtils;->setAppsPickerState(Z)V

    sget v6, Lva/a;->q:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v6

    invoke-static {v6, v1, v2}, Landroidx/databinding/ViewDataBinding;->bind(Ljava/lang/Object;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    check-cast v2, Lva/a;

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v6

    new-instance v7, Lwa/d;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v11, v0, Lxa/l;->h:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-direct {v7, v10, v11}, Lwa/d;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    iput-object v7, v6, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    invoke-virtual {v2, v6}, Lva/a;->c(Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;)V

    iput-object v2, v0, Lxa/l;->l:Lva/a;

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Lcom/honeyspace/common/utils/AppPickerUtils;->getFolderId()I

    move-result v5

    iput v5, v6, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->p:I

    const/4 v7, 0x2

    if-nez v5, :cond_a

    move v5, v9

    goto :goto_3

    :cond_a
    move v5, v7

    :goto_3
    iput v5, v6, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->q:I

    iget-object v5, v2, Lva/a;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-lez v6, :cond_b

    invoke-virtual {v5}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_b
    iget-boolean v6, v0, Lxa/l;->v:Z

    const-string v10, "apppickerview"

    if-eqz v6, :cond_c

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v6

    sget v12, Lva/e;->i:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v12

    const v13, 0x7f0d0026

    invoke-static {v6, v13, v3, v4, v12}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v6

    check-cast v6, Lva/e;

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v12

    invoke-virtual {v6, v12}, Lva/e;->c(Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;)V

    iget-object v12, v6, Lva/e;->e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-static {v12, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Lxa/l;->e(Landroidx/picker/widget/SeslAppPickerSelectLayout;)V

    goto :goto_4

    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v6

    sget v12, Lva/c;->i:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v12

    const v13, 0x7f0d0025

    invoke-static {v6, v13, v3, v4, v12}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v6

    check-cast v6, Lva/c;

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v12

    invoke-virtual {v6, v12}, Lva/c;->c(Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;)V

    iget-object v12, v6, Lva/c;->e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-static {v12, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Lxa/l;->e(Landroidx/picker/widget/SeslAppPickerSelectLayout;)V

    :goto_4
    invoke-virtual {v6}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iput v4, v0, Lxa/l;->p:I

    new-instance v5, Lk2/g;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lk2/g;-><init>(Landroid/content/Context;)V

    iget-object v6, v5, Lk2/g;->e:Li2/d;

    iget v10, v5, Lk2/g;->h:I

    invoke-virtual {v6, v10}, Li2/c;->a(I)Ljava/util/List;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "getPackages="

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lx1/b;->c(Lx1/a;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v5

    iget v10, v5, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->q:I

    if-ne v10, v7, :cond_d

    move v10, v9

    goto :goto_5

    :cond_d
    move v10, v4

    :goto_5
    if-nez v10, :cond_e

    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->a()Ljava/util/List;

    move-result-object v5

    goto/16 :goto_8

    :cond_e
    iget v10, v5, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->p:I

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "load() folderId="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v10, v5, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->p:I

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iget-object v13, v5, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->h:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v13}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v13

    iput-object v13, v5, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->o:Ljava/util/List;

    iget-object v13, v5, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->e:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v14, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-interface {v13, v14, v10}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v14

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v3, "init : honeyDataList count = "

    invoke-direct {v15, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " containerId="

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v13

    sget-object v14, Lya/a;->a:[I

    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    move-result v13

    aget v13, v14, v13

    if-ne v13, v9, :cond_11

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_f

    goto :goto_6

    :cond_f
    new-instance v14, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v15

    invoke-direct {v14, v13, v15}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    iget-object v13, v5, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->o:Ljava/util/List;

    invoke-interface {v13, v14}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_10

    sget-object v13, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v10

    invoke-virtual {v13, v10}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(I)Z

    move-result v10

    if-nez v10, :cond_10

    const-string v10, "folder children is not active"

    invoke-static {v5, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :cond_10
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_11
    const-string v10, "Invalid app picker item"

    invoke-static {v5, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :cond_12
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v9

    if-eqz v3, :cond_13

    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v3

    iput v3, v5, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->u:I

    :cond_13
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_14

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v13, Lmm/f;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-direct {v13, v14, v12}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_14
    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->a()Ljava/util/List;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object v5, v3

    :goto_8
    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iget-object v12, v3, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->n:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->clear()V

    sget-object v13, Lcom/honeyspace/sdk/database/field/HiddenType;->GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->h:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v3, v13}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems(Lcom/honeyspace/sdk/database/field/HiddenType;)Ljava/util/List;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sget-object v13, Lcom/honeyspace/sdk/database/field/HiddenType;->USER_AND_GAME:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-interface {v3, v13}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems(Lcom/honeyspace/sdk/database/field/HiddenType;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_15

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "componentKey.componentName.packageName"

    invoke-static {v12, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_15
    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v3

    iget v3, v3, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->q:I

    if-ne v3, v7, :cond_16

    move v3, v9

    goto :goto_a

    :cond_16
    move v3, v4

    :goto_a
    iget-object v12, v0, Lxa/l;->o:Ljava/util/LinkedHashMap;

    if-eqz v3, :cond_1c

    sget-object v3, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {v3}, Lcom/honeyspace/common/utils/AppPickerUtils;->getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v3

    if-eqz v3, :cond_17

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getProfileId()I

    move-result v3

    sget-object v10, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/UserHandleWrapper;->getMyUserId()I

    move-result v10

    if-ne v3, v10, :cond_17

    move v3, v9

    goto :goto_b

    :cond_17
    move v3, v4

    :goto_b
    if-nez v3, :cond_18

    new-instance v3, Lxa/h;

    check-cast v5, Ljava/util/ArrayList;

    invoke-direct {v3, v5, v0, v4}, Lxa/h;-><init>(Ljava/util/ArrayList;Lxa/l;I)V

    new-instance v5, Lcom/honeyspace/ui/common/widget/d;

    const/4 v10, 0x5

    invoke-direct {v5, v10, v3}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {v6, v5}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    goto/16 :goto_13

    :cond_18
    new-instance v3, Lxa/h;

    check-cast v5, Ljava/util/ArrayList;

    invoke-direct {v3, v5, v0, v9}, Lxa/h;-><init>(Ljava/util/ArrayList;Lxa/l;I)V

    new-instance v5, Lcom/honeyspace/ui/common/widget/d;

    const/4 v10, 0x6

    invoke-direct {v5, v10, v3}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {v6, v5}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ln2/d;

    invoke-interface {v5}, Ln2/d;->o()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v5}, Ln2/b;->f()Ln2/c;

    move-result-object v13

    iget v13, v13, Ln2/c;->i:I

    invoke-virtual {v12}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_d
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1a

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    invoke-interface {v15}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v7, v16

    check-cast v7, Ln2/c;

    iget-object v7, v7, Ln2/c;->e:Ljava/lang/String;

    invoke-static {v7, v10, v4}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_19

    invoke-interface {v15}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ln2/c;

    iget v7, v7, Ln2/c;->i:I

    if-ne v7, v13, :cond_19

    move v7, v9

    goto :goto_e

    :cond_19
    const/4 v7, 0x2

    goto :goto_d

    :cond_1a
    move v7, v4

    :goto_e
    invoke-interface {v5, v7}, Ln2/d;->a(Z)V

    const/4 v7, 0x2

    goto :goto_c

    :cond_1b
    invoke-interface {v12}, Ljava/util/Map;->size()I

    move-result v3

    iput v3, v0, Lxa/l;->p:I

    goto/16 :goto_13

    :cond_1c
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_23

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ln2/d;

    invoke-interface {v7}, Ln2/d;->o()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v7}, Ln2/b;->f()Ln2/c;

    move-result-object v14

    iget v14, v14, Ln2/c;->i:I

    invoke-virtual {v12}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_10
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1e

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/util/Map$Entry;

    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v8, v17

    check-cast v8, Ln2/c;

    iget-object v8, v8, Ln2/c;->e:Ljava/lang/String;

    invoke-static {v8, v13, v4}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_1d

    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ln2/c;

    iget v8, v8, Ln2/c;->i:I

    if-ne v8, v14, :cond_1d

    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ln2/c;

    goto :goto_11

    :cond_1d
    const/16 v8, 0x8

    goto :goto_10

    :cond_1e
    const/4 v8, 0x0

    :goto_11
    new-instance v13, Lmm/f;

    invoke-interface {v7}, Ln2/d;->o()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v7}, Ln2/b;->f()Ln2/c;

    move-result-object v15

    iget v15, v15, Ln2/c;->i:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-direct {v13, v14, v15}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v5, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1f

    if-eqz v8, :cond_20

    :cond_1f
    invoke-virtual {v12, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v8, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_21

    :cond_20
    move v8, v9

    goto :goto_12

    :cond_21
    move v8, v4

    :goto_12
    invoke-interface {v7, v8}, Ln2/d;->a(Z)V

    invoke-interface {v7}, Ln2/d;->g()Z

    move-result v7

    if-eqz v7, :cond_22

    iget v7, v0, Lxa/l;->p:I

    add-int/2addr v7, v9

    iput v7, v0, Lxa/l;->p:I

    :cond_22
    const/16 v8, 0x8

    goto/16 :goto_f

    :cond_23
    new-instance v3, Lt/a;

    invoke-direct {v3, v10, v9}, Lt/a;-><init>(Ljava/util/List;I)V

    new-instance v5, Lcom/honeyspace/ui/common/widget/d;

    const/4 v7, 0x7

    invoke-direct {v5, v7, v3}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {v6, v5}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    :goto_13
    new-instance v3, Lxa/i;

    invoke-direct {v3, v0, v4}, Lxa/i;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;I)V

    new-instance v5, Lcom/honeyspace/ui/common/widget/d;

    const/16 v7, 0x8

    invoke-direct {v5, v7, v3}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {v6, v5}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    iget-object v3, v0, Lxa/l;->m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    const-string v5, "appPickerView"

    if-eqz v3, :cond_45

    invoke-virtual {v3}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->d()V

    invoke-virtual {v3, v6}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->n(Ljava/util/List;)V

    iget-boolean v7, v3, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    const/4 v8, 0x4

    if-eqz v7, :cond_24

    iget-object v7, v3, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    invoke-virtual {v7}, Landroidx/picker/widget/m;->b()Ljava/util/ArrayList;

    move-result-object v7

    iget-object v10, v3, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {v10, v7}, Landroidx/picker/widget/u;->k(Ljava/util/List;)V

    new-instance v7, Landroidx/picker/widget/e;

    invoke-direct {v7, v3, v8}, Landroidx/picker/widget/e;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {v3, v7}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_24
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    iget-object v10, v3, Landroidx/picker/widget/SeslAppPickerSelectLayout;->r:Landroid/view/View;

    if-nez v7, :cond_25

    invoke-virtual {v10, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_14

    :cond_25
    invoke-virtual {v10, v8}, Landroid/view/View;->setVisibility(I)V

    :goto_14
    iget-object v3, v3, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {v3, v6}, Landroidx/picker/widget/u;->k(Ljava/util/List;)V

    iget v3, v0, Lxa/l;->p:I

    const-string v6, "appsPickerContainerViewBinding"

    if-lez v3, :cond_27

    iget-object v3, v0, Lxa/l;->l:Lva/a;

    if-eqz v3, :cond_26

    iget-object v3, v3, Lva/a;->n:Landroid/widget/TextView;

    const-string v7, "appsPickerContainerViewBinding.selectCountText"

    invoke-static {v3, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    iget v8, v0, Lxa/l;->p:I

    new-array v10, v9, [Ljava/lang/Object;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v10, v4

    const v12, 0x7f110008

    invoke-virtual {v7, v12, v8, v10}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_15

    :cond_26
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v3, 0x0

    throw v3

    :cond_27
    :goto_15
    const/4 v3, 0x0

    invoke-virtual/range {p0 .. p0}, Lxa/l;->f()V

    iget-object v7, v2, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    iput-object v7, v0, Lxa/l;->q:Landroidx/appcompat/widget/SearchView;

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->b()Z

    move-result v8

    iget-object v10, v2, Lva/a;->k:Landroid/widget/Button;

    iget-object v12, v2, Lva/a;->l:Landroid/widget/Button;

    if-eqz v8, :cond_29

    invoke-static {v11, v4, v9, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_28

    sget-object v3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v3

    if-nez v3, :cond_29

    :cond_28
    invoke-virtual {v12, v4}, Landroid/view/View;->setVisibility(I)V

    const/16 v3, 0x8

    invoke-virtual {v10, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_29
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    const v8, 0x7f060038

    invoke-virtual {v3, v8}, Landroid/content/Context;->getColor(I)I

    move-result v3

    iget-object v8, v2, Lva/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v8, v3}, Landroid/widget/ImageView;->setColorFilter(I)V

    iget-object v3, v0, Lxa/l;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

    if-eqz v3, :cond_44

    iget-object v11, v2, Lva/a;->o:Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    invoke-virtual {v11, v3}, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->setSystemController(Lcom/honeyspace/sdk/HoneySystemController;)V

    invoke-virtual/range {p0 .. p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v3

    iget v3, v3, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->q:I

    invoke-virtual {v11, v3}, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->setAppsPickerMode(I)V

    invoke-virtual {v7, v9}, Landroidx/appcompat/widget/SearchView;->setIconified(Z)V

    invoke-virtual {v7, v4}, Landroid/view/View;->setVisibility(I)V

    const/16 v3, 0x8

    invoke-virtual {v11, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v7}, Landroidx/appcompat/widget/SearchView;->clearFocus()V

    const v3, 0x7f0a046b

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const-string v13, "searchview.findViewById(\u2026btn\n                    )"

    invoke-static {v3, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroidx/appcompat/widget/AppCompatImageView;

    const v13, 0x7f0800ad

    invoke-virtual {v3, v13}, Landroidx/appcompat/widget/AppCompatImageView;->setBackgroundResource(I)V

    iget-boolean v13, v0, Lxa/l;->s:Z

    if-eqz v13, :cond_2a

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    const v15, 0x7f070110

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v14

    invoke-virtual {v3, v4, v4, v14, v4}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_16

    :cond_2a
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    :goto_16
    new-instance v14, Lv1/d;

    const/16 v15, 0xd

    invoke-direct {v14, v15, v2, v0}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v14}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v13, :cond_2b

    invoke-virtual {v7, v4}, Landroid/view/View;->setLayoutDirection(I)V

    :cond_2b
    iget-object v3, v0, Lxa/l;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz v3, :cond_43

    sget-object v13, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBUTTON_BACKGROUND_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v13

    invoke-interface {v3, v13}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_2c

    goto :goto_17

    :cond_2c
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_2d

    :goto_17
    move v3, v9

    goto :goto_18

    :cond_2d
    move v3, v4

    :goto_18
    if-eqz v3, :cond_2e

    const v3, 0x7f08020c

    invoke-virtual {v10, v3}, Landroid/view/View;->setBackgroundResource(I)V

    invoke-virtual {v12, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_2e
    new-instance v3, Lxa/c;

    invoke-direct {v3, v0, v4}, Lxa/c;-><init>(Lxa/l;I)V

    invoke-virtual {v7, v3}, Landroidx/appcompat/widget/SearchView;->setOnSearchClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lxa/e;

    invoke-direct {v3, v2, v0}, Lxa/e;-><init>(Lva/a;Lxa/l;)V

    invoke-virtual {v7, v3}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/v2;)V

    iget-object v3, v0, Lxa/l;->u:Ljava/lang/String;

    if-eqz v3, :cond_30

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2f

    goto :goto_19

    :cond_2f
    move v3, v4

    goto :goto_1a

    :cond_30
    :goto_19
    move v3, v9

    :goto_1a
    if-nez v3, :cond_31

    iget-object v3, v0, Lxa/l;->u:Ljava/lang/String;

    goto :goto_1b

    :cond_31
    iget-object v3, v0, Lxa/l;->r:Landroid/widget/EditText;

    if-eqz v3, :cond_32

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    if-eqz v3, :cond_32

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1b

    :cond_32
    const/4 v3, 0x0

    :goto_1b
    iget-boolean v13, v0, Lxa/l;->t:Z

    if-nez v13, :cond_35

    if-eqz v3, :cond_34

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_33

    goto :goto_1c

    :cond_33
    move v13, v4

    goto :goto_1d

    :cond_34
    :goto_1c
    move v13, v9

    :goto_1d
    if-nez v13, :cond_3c

    :cond_35
    iget-object v13, v0, Lxa/l;->l:Lva/a;

    if-eqz v13, :cond_42

    iget-object v13, v13, Lva/a;->n:Landroid/widget/TextView;

    const/16 v14, 0x8

    invoke-virtual {v13, v14}, Landroid/view/View;->setVisibility(I)V

    iget-object v13, v0, Lxa/l;->l:Lva/a;

    if-eqz v13, :cond_41

    iget-object v6, v13, Lva/a;->o:Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    invoke-virtual {v6, v4}, Landroid/view/View;->setVisibility(I)V

    if-eqz v3, :cond_37

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_36

    goto :goto_1e

    :cond_36
    move v6, v4

    goto :goto_1f

    :cond_37
    :goto_1e
    move v6, v9

    :goto_1f
    if-nez v6, :cond_38

    invoke-virtual {v0, v3}, Lxa/l;->d(Ljava/lang/String;)V

    :cond_38
    const/16 v6, 0x8

    invoke-virtual {v11, v6}, Landroid/view/View;->setVisibility(I)V

    const/4 v6, 0x0

    iput-object v6, v0, Lxa/l;->u:Ljava/lang/String;

    invoke-virtual {v7, v4}, Landroidx/appcompat/widget/SearchView;->setIconified(Z)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setFocusable(Z)V

    iget-boolean v6, v0, Lxa/l;->t:Z

    if-ne v6, v9, :cond_3b

    invoke-virtual {v7, v3, v4}, Landroidx/appcompat/widget/SearchView;->u(Ljava/lang/String;Z)V

    if-eqz v3, :cond_3a

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_39

    goto :goto_20

    :cond_39
    move v3, v4

    goto :goto_21

    :cond_3a
    :goto_20
    move v3, v9

    :goto_21
    if-eqz v3, :cond_3c

    invoke-virtual {v11, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_22

    :cond_3b
    invoke-virtual {v7, v3, v9}, Landroidx/appcompat/widget/SearchView;->u(Ljava/lang/String;Z)V

    :cond_3c
    :goto_22
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v6, "search"

    invoke-virtual {v3, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v6, "null cannot be cast to non-null type android.app.SearchManager"

    invoke-static {v3, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/app/SearchManager;

    new-instance v6, Landroid/content/ComponentName;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const-string v11, "com.sec.android.app.launcher.apppicker.AppPickerActivity"

    invoke-direct {v6, v7, v11}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v7, v0, Lxa/l;->q:Landroidx/appcompat/widget/SearchView;

    if-eqz v7, :cond_3f

    invoke-virtual {v3, v6}, Landroid/app/SearchManager;->getSearchableInfo(Landroid/content/ComponentName;)Landroid/app/SearchableInfo;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroidx/appcompat/widget/SearchView;->setSearchableInfo(Landroid/app/SearchableInfo;)V

    const v3, 0x7f0a0479

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    iput-object v3, v0, Lxa/l;->r:Landroid/widget/EditText;

    if-nez v3, :cond_3d

    goto :goto_23

    :cond_3d
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "context"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v7, v9, [Landroid/text/InputFilter;

    new-instance v11, Lxa/a;

    invoke-direct {v11, v6}, Lxa/a;-><init>(Landroid/content/Context;)V

    aput-object v11, v7, v4

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    :goto_23
    iget-object v3, v0, Lxa/l;->r:Landroid/widget/EditText;

    if-nez v3, :cond_3e

    goto :goto_24

    :cond_3e
    const-string v4, "disableImage=true;disableSticker=true;disableGifKeyboard=true"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    :goto_24
    iget-object v3, v0, Lxa/l;->r:Landroid/widget/EditText;

    if-eqz v3, :cond_3f

    new-instance v4, La7/b;

    const/4 v6, 0x2

    invoke-direct {v4, v6, v0}, La7/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    :cond_3f
    iget-object v3, v0, Lxa/l;->m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    if-eqz v3, :cond_40

    new-instance v4, Lxa/e;

    invoke-direct {v4, v2, v0}, Lxa/e;-><init>(Lva/a;Lxa/l;)V

    invoke-virtual {v3, v4}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->setOnStateChangeListener(Landroidx/picker/widget/b;)V

    new-instance v2, Lxa/c;

    invoke-direct {v2, v0, v9}, Lxa/c;-><init>(Lxa/l;I)V

    invoke-virtual {v8, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lxa/c;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v3}, Lxa/c;-><init>(Lxa/l;I)V

    invoke-virtual {v10, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lxa/c;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3}, Lxa/c;-><init>(Lxa/l;I)V

    invoke-virtual {v12, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createView itemId = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    :cond_40
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_41
    const/4 v0, 0x0

    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_42
    const/4 v0, 0x0

    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_43
    const/4 v0, 0x0

    const-string v1, "globalSettingsDataSource"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_44
    const/4 v0, 0x0

    const-string v1, "honeySystemController"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_45
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final d(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lxa/l;->m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lxa/l;->n:Lcom/android/systemui/plugins/omni/b;

    iput-object p0, v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->y:Landroidx/picker/widget/t;

    iget-object p0, v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    iget-object v0, v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->z:Landroidx/picker/widget/f0;

    invoke-virtual {p0, p1, v0}, Landroidx/picker/widget/u;->j(Ljava/lang/String;Landroidx/picker/widget/t;)V

    return-void

    :cond_0
    const-string p0, "appPickerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final e(Landroidx/picker/widget/SeslAppPickerSelectLayout;)V
    .locals 3

    iput-object p1, p0, Lxa/l;->m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-virtual {p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->getAppPickerStateView()Landroidx/picker/widget/u;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutDirection(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->seslSetFastScrollerEnabled(Z)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->seslSetGoToTopEnabled(Z)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->j:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, 0x7f06008f

    goto :goto_0

    :cond_0
    const p0, 0x7f060039

    :goto_0
    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    sget-object p0, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/AppPickerUtils;->isFolderOpened()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    iput-boolean v1, p1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    iget-object p0, p1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    invoke-virtual {p0}, Landroidx/picker/widget/m;->b()Ljava/util/ArrayList;

    move-result-object p0

    iget-object v0, p1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {v0, p0}, Landroidx/picker/widget/u;->k(Ljava/util/List;)V

    new-instance p0, Landroidx/picker/widget/e;

    invoke-direct {p0, p1, v1}, Landroidx/picker/widget/e;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f130108

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->setSelectedViewTitle(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final f()V
    .locals 10

    iget-object v0, p0, Lxa/l;->o:Ljava/util/LinkedHashMap;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    invoke-virtual {p0}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->b()Z

    move-result v1

    const v2, 0x3ecccccd    # 0.4f

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x7f06003b

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v7, "appsPickerContainerViewBinding"

    const/4 v8, 0x0

    if-eqz v1, :cond_7

    iget-object v1, p0, Lxa/l;->h:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v1, v6, v5, v8}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-nez v1, :cond_7

    :cond_0
    iget-object v1, p0, Lxa/l;->l:Lva/a;

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/content/Context;->getColor(I)I

    move-result v4

    iget-object v1, v1, Lva/a;->l:Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v0, :cond_3

    iget-object v0, p0, Lxa/l;->l:Lva/a;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lva/a;->l:Landroid/widget/Button;

    invoke-virtual {v0, v6}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p0, Lxa/l;->l:Lva/a;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lva/a;->l:Landroid/widget/Button;

    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_1
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_2
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_3
    iget-object v0, p0, Lxa/l;->l:Lva/a;

    if-eqz v0, :cond_5

    iget-object v0, v0, Lva/a;->l:Landroid/widget/Button;

    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p0, Lxa/l;->l:Lva/a;

    if-eqz p0, :cond_4

    iget-object p0, p0, Lva/a;->l:Landroid/widget/Button;

    invoke-virtual {p0, v3}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_4
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_5
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_6
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_7
    iget-object v1, p0, Lxa/l;->l:Lva/a;

    if-eqz v1, :cond_d

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9, v4}, Landroid/content/Context;->getColor(I)I

    move-result v4

    iget-object v1, v1, Lva/a;->k:Landroid/widget/Button;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v0, :cond_a

    iget-object v0, p0, Lxa/l;->l:Lva/a;

    if-eqz v0, :cond_9

    iget-object v0, v0, Lva/a;->k:Landroid/widget/Button;

    invoke-virtual {v0, v6}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p0, Lxa/l;->l:Lva/a;

    if-eqz p0, :cond_8

    iget-object p0, p0, Lva/a;->k:Landroid/widget/Button;

    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_8
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_9
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_a
    iget-object v0, p0, Lxa/l;->l:Lva/a;

    if-eqz v0, :cond_c

    iget-object v0, v0, Lva/a;->k:Landroid/widget/Button;

    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p0, Lxa/l;->l:Lva/a;

    if-eqz p0, :cond_b

    iget-object p0, p0, Lva/a;->k:Landroid/widget/Button;

    invoke-virtual {p0, v3}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    return-void

    :cond_b
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_c
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_d
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lxa/l;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onCreate()V
    .locals 4

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onCreate()V

    const-string v0, "GetVoiceSearchText"

    iget-object v1, p0, Lxa/l;->e:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-instance v3, Lxa/f;

    invoke-direct {v3, p0, v2}, Lxa/f;-><init>(Lxa/l;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    const-string v0, "LocateApp"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lxa/g;

    invoke-direct {v1, p0, v2}, Lxa/g;-><init>(Lxa/l;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method

.method public final onViewCreated()V
    .locals 1

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    const-string v0, "onViewCreated"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
