.class public final Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Lmm/j;

.field public final i:Lmm/j;

.field public final j:Lmm/j;

.field public final k:Lmm/j;

.field public final l:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "MinusOneEditPage"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->e:Ljava/lang/String;

    new-instance p2, Lie/a1;

    const/16 v0, 0xb

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->h:Lmm/j;

    new-instance p2, Lie/a1;

    const/16 v0, 0xa

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->i:Lmm/j;

    new-instance p1, Lof/n;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lof/n;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->j:Lmm/j;

    new-instance p1, Lof/n;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lof/n;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->k:Lmm/j;

    new-instance p1, Lof/n;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lof/n;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->l:Lmm/j;

    return-void
.end method

.method public static final synthetic a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;)Lkf/c;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->getBinding()Lkf/c;

    move-result-object p0

    return-object p0
.end method

.method private final getBinding()Lkf/c;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkf/c;

    return-object p0
.end method

.method private final getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method private final getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    return-object p0
.end method

.method private final getMinusOnePageUtils()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    return-object p0
.end method

.method private final getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    return-object p0
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToWindow()V
    .locals 5

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v1, Lof/o;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lof/o;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->getMinusOnePageUtils()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->getResourceData()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f0d00b8

    invoke-static {v3, v4, p0, v2}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    check-cast v2, Lkf/e;

    invoke-virtual {v2, v1}, Lkf/e;->c(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    invoke-virtual {v2, v1}, Lkf/e;->d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    move-result-object v1

    check-cast v2, Lkf/f;

    iput-object v1, v2, Lkf/e;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llf/r;

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v4

    iget-object v3, v3, Llf/r;->V:Lmm/j;

    if-ne v4, v2, :cond_1

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    :cond_2
    :goto_1
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setDividerDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
