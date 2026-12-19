.class public final Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.implements Landroid/view/View$OnClickListener;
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

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "MinusOneSwitch"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->e:Ljava/lang/String;

    new-instance p2, Lie/a1;

    const/16 v0, 0xd

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->h:Lmm/j;

    new-instance p2, Lie/a1;

    const/16 v0, 0xc

    invoke-direct {p2, p1, v0}, Lie/a1;-><init>(Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->i:Lmm/j;

    new-instance p1, Lof/r;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lof/r;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->j:Lmm/j;

    new-instance p1, Lof/r;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lof/r;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->k:Lmm/j;

    new-instance p1, Lof/r;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lof/r;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->l:Lmm/j;

    return-void
.end method

.method public static final synthetic a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;)Lkf/g;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getBinding()Lkf/g;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;)Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic c(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;)Landroidx/appcompat/widget/SwitchCompat;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getSwitch()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object p0

    return-object p0
.end method

.method private final getBinding()Lkf/g;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkf/g;

    return-object p0
.end method

.method private final getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method private final getContentSize()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getMinusOnePageUtils()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->getResourceData()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method private final getMinusOnePageUtils()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    return-object p0
.end method

.method private final getSwitch()Landroidx/appcompat/widget/SwitchCompat;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/appcompat/widget/SwitchCompat;

    return-object p0
.end method

.method private final getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    return-object p0
.end method


# virtual methods
.method public final d(Landroidx/appcompat/widget/SwitchCompat;)V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getContentSize()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getMinusOnePageUtils()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->getResourceData()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f1301c2

    goto :goto_0

    :cond_1
    const v0, 0x7f1301c0

    :goto_0
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToWindow()V
    .locals 9

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v1, Lof/s;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lof/s;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getSwitch()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getSwitch()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getSwitch()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lof/q;

    invoke-direct {v6, v0, p0, v2}, Lof/q;-><init>(Landroidx/appcompat/widget/SwitchCompat;Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getSwitch()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->d(Landroidx/appcompat/widget/SwitchCompat;)V

    new-instance v0, Ls2/a0;

    const/16 v1, 0x8

    invoke-direct {v0, v1, p0}, Ls2/a0;-><init>(ILjava/lang/Object;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getSwitch()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object p0

    invoke-static {p0, v0}, Ly0/y0;->j(Landroid/view/View;Ly0/c;)V

    return-void
.end method

.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 6

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onCheckedChange, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lof/t;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p2, p1}, Lof/t;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getSwitch()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->d(Landroidx/appcompat/widget/SwitchCompat;)V

    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 8

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->getSwitch()Landroidx/appcompat/widget/SwitchCompat;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p0

    const-string v1, "601"

    const-string v2, "6018"

    int-to-long v3, p0

    const/4 v5, 0x0

    const/4 p0, 0x1

    new-array p0, p0, [Lmm/f;

    new-instance p1, Lmm/f;

    const-string v6, "Location"

    const-string v7, "1"

    invoke-direct {p1, v6, v7}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x0

    aput-object p1, p0, v6

    invoke-static {p0}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v6

    const/16 v7, 0x8

    invoke-static/range {v0 .. v7}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    return-void
.end method
