.class public final Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static final synthetic k:I


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

.field public h:Lum/a;

.field public final i:Lmm/j;

.field public final j:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Lie/a1;

    const/4 v0, 0x5

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->i:Lmm/j;

    new-instance p2, Lie/a1;

    const/4 v0, 0x6

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->j:Lmm/j;

    return-void
.end method

.method private final getAddButtonView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->h:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lef/a;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lef/a;->e:Landroidx/appcompat/widget/AppCompatTextView;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private final getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method private final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/honeyspace/ui/common/widget/BaseData;Z)V
    .locals 3

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lef/k;

    if-eqz v0, :cond_3

    iget-object v1, v0, Lef/k;->k:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    const-string v2, "expandCellPreview"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0, p1, p2}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->a(Lef/k;Lcom/honeyspace/ui/common/widget/BaseData;Z)V

    iget-object p2, v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    if-eqz p2, :cond_0

    invoke-static {p2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :cond_0
    const/4 p2, 0x0

    iput-object p2, v1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->h:Lgf/j;

    iput-object v1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    iget-object p2, v0, Lef/k;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    iget-object v1, p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$CreateStackWidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$CreateStackWidgetList;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    iget-object p2, p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;

    invoke-static {p2, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    move p2, v2

    goto :goto_0

    :cond_1
    move p2, v0

    :goto_0
    if-ne p2, v2, :cond_2

    move v0, v2

    :cond_2
    if-eqz v0, :cond_3

    new-instance p2, Lt9/i;

    const/4 v0, 0x5

    invoke-direct {p2, v0, p0, p1}, Lt9/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_3
    return-void
.end method

.method public final b()V
    .locals 9

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->getAddButtonView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    :cond_0
    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lef/k;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v2, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v1, "context"

    invoke-static {v3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    move-object v4, p0

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    iget-object p0, v0, Lef/k;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->c()V

    :cond_1
    return-void

    :cond_2
    iget-object v1, v0, Lef/k;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v1, :cond_3

    iget-object v0, v0, Lef/k;->m:Lcom/honeyspace/ui/common/widget/BaseData;

    if-eqz v0, :cond_3

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->c(Lcom/honeyspace/ui/common/widget/BaseData;)Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object v2

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lhf/o;

    const/4 v7, 0x0

    invoke-direct {v6, v1, v2, v7}, Lhf/o;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/BaseData;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "data.componentName.packageName"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->d(Lcom/honeyspace/sdk/HoneyState;Ljava/lang/String;Z)V

    :cond_3
    return-void
.end method

.method public final c(Lcom/honeyspace/ui/common/widget/BaseData;)Lcom/honeyspace/sdk/source/entity/PendingItem;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v18, Lcom/honeyspace/sdk/source/entity/PendingItem;

    const/4 v2, -0x1

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    const-string v4, "preview"

    const/4 v5, 0x0

    if-eqz v3, :cond_4

    iget-boolean v3, v3, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->j:Z

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/widget/BaseData;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->getSpanX()I

    move-result v7

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->getSpanY()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/widget/BaseData;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    instance-of v0, v1, Lcom/honeyspace/ui/common/widget/ShortcutData;

    if-eqz v0, :cond_0

    move-object v0, v1

    check-cast v0, Lcom/honeyspace/ui/common/widget/ShortcutData;

    goto :goto_0

    :cond_0
    move-object v0, v5

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/ShortcutData;->getActivityInfo()Landroid/content/pm/LauncherActivityInfo;

    move-result-object v0

    move-object/from16 v21, v0

    goto :goto_1

    :cond_1
    move-object/from16 v21, v5

    :goto_1
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x6fc0

    const/16 v17, 0x0

    move-object/from16 v0, v18

    move v1, v2

    move v2, v3

    move-object v3, v6

    move v4, v7

    move v5, v8

    move-object v6, v9

    move v7, v10

    move v8, v11

    move v9, v12

    move v10, v13

    move/from16 v11, v19

    move-object/from16 v12, v20

    move-object/from16 v13, v21

    invoke-direct/range {v0 .. v17}, Lcom/honeyspace/sdk/source/entity/PendingItem;-><init>(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;ZILkotlin/jvm/internal/f;)V

    return-object v18

    :cond_2
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_3
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_4
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final d(Lcom/honeyspace/sdk/HoneyState;Ljava/lang/String;Z)V
    .locals 10

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    const-string v0, "det"

    const-string v1, "b"

    invoke-virtual {v7, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "PackageName"

    invoke-virtual {v7, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "a"

    :goto_0
    const-string p2, "Method"

    invoke-virtual {v7, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string p0, "context"

    invoke-static {v1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p0, p1, Lcom/honeyspace/sdk/AddWidgetMode;

    if-eqz p0, :cond_1

    const-string p1, "406"

    goto :goto_1

    :cond_1
    const-string p1, "502"

    :goto_1
    move-object v2, p1

    if-eqz p0, :cond_2

    const-string p0, "1068"

    goto :goto_2

    :cond_2
    const-string p0, "4012"

    :goto_2
    move-object v3, p0

    const-wide/16 v4, 0x0

    if-eqz p3, :cond_3

    const-string p0, "0"

    goto :goto_3

    :cond_3
    const-string p0, "1"

    :goto_3
    move-object v6, p0

    const/16 v8, 0x8

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x42

    if-ne v0, v1, :cond_4

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->h:Lum/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->getAddButtonView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->isClickable()Z

    move-result v1

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->b()V

    :cond_4
    :goto_2
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final e()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    const-string v0, "pref_lock_screen_layout"

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final onFinishInflate()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    new-instance v0, Lgf/i;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lgf/i;-><init>(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final setAddButtonSupplier(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "addButtonSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->h:Lum/a;

    return-void
.end method
