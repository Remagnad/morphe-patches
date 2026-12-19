.class public final Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "DeepShortcutContainer"

    .line 3
    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;->tag:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 1
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private final addDeepShortcut(Landroid/content/pm/ShortcutInfo;ZLcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "addDeepShortcut "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$layout;->deep_shortcut:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    instance-of v1, v0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-direct {p0, p3, v1}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;->initInjection(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.DeepShortcutView"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->applyShortcutInfo(Landroid/content/pm/ShortcutInfo;ZLcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;->updateDeepShortcutView(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V

    return-void
.end method

.method private final getDeepShortcuts()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/databinding/DeepShortcutContainerBinding;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/databinding/DeepShortcutContainerBinding;->getDeepShortcuts()Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<android.content.pm.ShortcutInfo>"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final initInjection(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V
    .locals 1

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHiltComponent()Lcom/honeyspace/common/di/HoneyComponent;

    move-result-object p0

    if-eqz p0, :cond_0

    const-class v0, Lcom/honeyspace/ui/common/di/UiCommonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/di/UiCommonEntryPoint;

    invoke-interface {p0, p2}, Lcom/honeyspace/ui/common/di/UiCommonEntryPoint;->inject(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getDaggerComponent()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    instance-of p1, p0, Lcom/honeyspace/ui/common/di/UiCommonInjector;

    if-eqz p1, :cond_1

    check-cast p0, Lcom/honeyspace/ui/common/di/UiCommonInjector;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    invoke-interface {p0, p2}, Lcom/honeyspace/ui/common/di/UiCommonInjector;->inject(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V

    :cond_2
    return-void
.end method

.method private final updateDeepShortcutView(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V
    .locals 4

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "context"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getBottompadding()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getTopPadding()I

    move-result v1

    add-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getHorizontalPadding()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getTopPadding()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getHorizontalPadding()I

    move-result v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getBottompadding()I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPaddingRelative(IIII)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->getTextSize()F

    move-result p0

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->updateView(IF)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final bindDeepShortcut(ZLcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 1

    const-string v0, "honeyPot"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionColorUtils"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/databinding/DeepShortcutContainerBinding;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/honeyspace/ui/common/databinding/DeepShortcutContainerBinding;->deepShortcutContainer:Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;->getForegroundColor()I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;->getDeepShortcuts()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ShortcutInfo;

    invoke-direct {p0, v0, p1, p2, p4}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;->addDeepShortcut(Landroid/content/pm/ShortcutInfo;ZLcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;->tag:Ljava/lang/String;

    return-object p0
.end method
