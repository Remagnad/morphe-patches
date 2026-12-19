.class public abstract Lcom/honeyspace/ui/common/entity/HoneyPot;
.super Lcom/honeyspace/ui/common/entity/HoneyUIComponent;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/Honey;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;,
        Lcom/honeyspace/ui/common/entity/HoneyPot$WhenMappings;
    }
.end annotation


# instance fields
.field private final _honeys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/Honey;",
            ">;"
        }
    .end annotation
.end field

.field private final _isChildrenDrawn:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private daggerComponent:Ljava/lang/Object;

.field private enableIconCache:Z

.field private hasChangedToNormalWhileHomeIsNotShown:Z

.field private hiltComponent:Lcom/honeyspace/common/di/HoneyComponent;

.field public honeyData:Lcom/honeyspace/sdk/HoneyData;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private honeyDrawingMonitor:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

.field public honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeyGeneratedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeyPotScope:Lkotlinx/coroutines/CoroutineScope;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySpaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final honeys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/Honey;",
            ">;"
        }
    .end annotation
.end field

.field private final isChildrenDrawn:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private isHoneyDrawingMonitor:Z

.field private rootView:Landroid/view/View;

.field private standAlone:Z

.field private final tag:Ljava/lang/String;

.field private uiLifecycleJob:Lkotlinx/coroutines/Job;

.field public uiLifecycleProvider:Ljavax/inject/Provider;
    .annotation runtime Lcom/honeyspace/common/di/qualifier/UiLifeCycle;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/Lifecycle;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "retainViewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;-><init>(Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V

    .line 4
    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->context:Landroid/content/Context;

    const-string p1, "HoneyPot"

    .line 5
    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->tag:Ljava/lang/String;

    .line 6
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_honeys:Ljava/util/List;

    .line 7
    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeys:Ljava/util/List;

    .line 8
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_isChildrenDrawn:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 9
    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->isChildrenDrawn:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 1
    sget-object p2, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_POT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    .line 2
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V

    return-void
.end method

.method public static final synthetic access$get_honeys$p(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_honeys:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$get_isChildrenDrawn$p(Lcom/honeyspace/ui/common/entity/HoneyPot;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_isChildrenDrawn:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$onDestroy$s1845538510(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 0

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->onDestroy()V

    return-void
.end method

.method public static final synthetic access$recycleHoney(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->recycleHoney(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public static final synthetic access$setHoneyDrawingMonitor$p(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyDrawingMonitor:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    return-void
.end method

.method public static final synthetic access$setHoneyDrawingMonitor$p(Lcom/honeyspace/ui/common/entity/HoneyPot;Z)V
    .locals 0

    .line 2
    iput-boolean p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->isHoneyDrawingMonitor:Z

    return-void
.end method

.method private final addHoney(Lcom/honeyspace/sdk/Honey;)Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_honeys:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final checkAccessibilityFocus()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_honeys:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->isAccessibilityFocused()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyFactory()Lcom/honeyspace/sdk/HoneyFactory;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/HoneyFactory;->setA11yFocusedHoney(Lcom/honeyspace/sdk/Honey;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "accessibility focused honey = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private final clearHoneyView(Lcom/honeyspace/sdk/Honey;)V
    .locals 4

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLongClickable(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    instance-of v2, p0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_1

    move-object v2, p0

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->stopBounceAnimation()V

    invoke-virtual {v2, p1, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(Landroid/graphics/drawable/Drawable;Z)V

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/iconview/IconView;->setMinusButtonCallback(Lum/a;)V

    new-instance v3, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    invoke-direct {v3, v1, v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->setMultiSelectMode(Lcom/honeyspace/sdk/source/entity/MultiSelectMode;)V

    const-string v0, ""

    invoke-virtual {v2, v0}, Lcom/honeyspace/ui/common/iconview/IconView;->setContrastWord(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/ui/common/iconview/IconSupplier;

    if-eqz v0, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconSupplier"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconSupplier;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/iconview/IconSupplier;->clear()V

    :cond_0
    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconSupplier(Lx0/h;)V

    :cond_1
    instance-of v0, p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    if-eqz v0, :cond_2

    check-cast p0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    goto :goto_0

    :cond_2
    move-object p0, p1

    :goto_0
    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setUniversalSwitchInfo(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V

    :goto_1
    return-void
.end method

.method public static synthetic createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;
    .locals 1

    if-nez p6, :cond_3

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    const/4 p3, -0x1

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    move-object p4, v0

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: createHoney"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final disableDrawingMonitor()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->isHoneyDrawingMonitor:Z

    return-void
.end method

.method private final recycleHoney(Lcom/honeyspace/sdk/Honey;)V
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getEnableIconCache()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getStandAlone()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneyView(Lcom/honeyspace/sdk/Honey;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyFactory()Lcom/honeyspace/sdk/HoneyFactory;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneyFactory;->recycle(Lcom/honeyspace/sdk/Honey;)V

    :cond_0
    return-void
.end method

.method public static synthetic removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney(Lcom/honeyspace/sdk/Honey;Z)Z

    move-result p0

    return p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: removeHoney"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public announceForShow()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->announceForShow(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public changeState(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->changeState(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;F)V

    return-void
.end method

.method public clear()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->clear(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public clearHoneys()V
    .locals 3

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clearHoneys honey="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/entity/HoneyPot$clearHoneys$1;

    invoke-direct {v2, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$clearHoneys$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public final contains(Lcom/honeyspace/sdk/Honey;)Z
    .locals 1

    const-string v0, "honey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_honeys:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final createHoney(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lcom/honeyspace/sdk/Honey;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/honeyspace/sdk/Honey;"
        }
    .end annotation

    const-string v0, "type"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getEnableIconCache()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getStandAlone()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyFactory()Lcom/honeyspace/sdk/HoneyFactory;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/sdk/HoneyInfo;

    invoke-direct {v2, p0, p1, p2}, Lcom/honeyspace/sdk/HoneyInfo;-><init>(Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/honeyspace/sdk/HoneyData;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xc

    const/4 v9, 0x0

    move-object v3, p1

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-interface {v0, v2, p1, p2}, Lcom/honeyspace/sdk/HoneyFactory;->obtain(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->addHoney(Lcom/honeyspace/sdk/Honey;)Z

    move-object v1, p1

    :cond_0
    return-object v1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyFactory()Lcom/honeyspace/sdk/HoneyFactory;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/sdk/HoneyInfo;

    invoke-direct {v2, p0, p1, p2}, Lcom/honeyspace/sdk/HoneyInfo;-><init>(Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/honeyspace/sdk/HoneyData;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xc

    const/4 v9, 0x0

    move-object v3, p1

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-interface {v0, v2, p1, p2}, Lcom/honeyspace/sdk/HoneyFactory;->create(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->addHoney(Lcom/honeyspace/sdk/Honey;)Z

    move-object v1, p1

    :cond_2
    return-object v1
.end method

.method public abstract createView()Landroid/view/View;
.end method

.method public doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 1

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeys:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/Honey;->doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 1

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeys:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/Honey;->doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public dump(Ljava/lang/String;Ljava/io/PrintWriter;Z)V
    .locals 0

    const-string p0, "prefix"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "writer"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public findCloseTarget(Lcom/honeyspace/sdk/transition/CloseTarget$Key;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->findCloseTarget(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p0

    return-object p0
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "accessibilityUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getBackgroundManager()Lcom/honeyspace/sdk/BackgroundManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "backgroundManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getChild(Ljava/lang/String;)Lcom/honeyspace/sdk/Honey;
    .locals 3

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_honeys:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyInfo()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDaggerComponent()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->daggerComponent:Ljava/lang/Object;

    return-object p0
.end method

.method public getData()Lcom/honeyspace/sdk/HoneyData;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->getData(Lcom/honeyspace/sdk/Honey;)Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    return-object p0
.end method

.method public getDrawingFinishingState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->isChildrenDrawn:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getEnableIconCache()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->enableIconCache:Z

    return p0
.end method

.method public final getHasChangedToNormalWhileHomeIsNotShown()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->hasChangedToNormalWhileHomeIsNotShown:Z

    return p0
.end method

.method public final getHiltComponent()Lcom/honeyspace/common/di/HoneyComponent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->hiltComponent:Lcom/honeyspace/common/di/HoneyComponent;

    return-object p0
.end method

.method public final getHoneyData()Lcom/honeyspace/sdk/HoneyData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyData:Lcom/honeyspace/sdk/HoneyData;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyData"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyFactory()Lcom/honeyspace/sdk/HoneyFactory;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyFactory"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyGeneratedComponentManager()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyGeneratedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyGeneratedComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyInfo()Lcom/honeyspace/sdk/HoneyInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyPotScope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyPotScope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyScreenManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeySpaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySpaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHoneys()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/Honey;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeys:Ljava/util/List;

    return-object p0
.end method

.method public getLayoutInflater()Landroid/view/LayoutInflater;
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const-string v0, "from(context)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public getMonitoringView()Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getParent()Lcom/honeyspace/sdk/Honey;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyInfo()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyInfo;->getParentHoney()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    return-object p0
.end method

.method public getRoot()Lcom/honeyspace/sdk/Honey;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->getRoot(Lcom/honeyspace/sdk/Honey;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    return-object p0
.end method

.method public final getRootView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->rootView:Landroid/view/View;

    return-object p0
.end method

.method public getScrollableStatus(Landroid/graphics/PointF;)I
    .locals 0

    const-string p0, "pointF"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public getStandAlone()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->standAlone:Z

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTargetItemSupplier(Ljava/util/List;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;",
            ">;",
            "Lcom/honeyspace/sdk/transition/CloseTarget$Key;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;)",
            "Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;"
        }
    .end annotation

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->getTargetItemSupplier(Lcom/honeyspace/sdk/Honey;Ljava/util/List;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyInfo()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getUiLifecycleProvider()Ljavax/inject/Provider;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/Lifecycle;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->uiLifecycleProvider:Ljavax/inject/Provider;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "uiLifecycleProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->rootView:Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->rootView:Landroid/view/View;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->isRunningDrawingMonitor()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getMonitoringView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyDrawingMonitor:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyDrawingMonitor:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->ready()V

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->rootView:Landroid/view/View;

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, " RootView is not created"

    invoke-static {p0, v0}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public handleActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V
    .locals 0

    const-string p0, "activityResultInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final hasChild(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_honeys:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyInfo()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public invokeSkipScroll()V
    .locals 0

    return-void
.end method

.method public isChildPotScrolling()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isRunningDrawingMonitor()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->isHoneyDrawingMonitor:Z

    return p0
.end method

.method public isStandAlone()Z
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getStandAlone()Z

    move-result p0

    return p0
.end method

.method public isTapVacantCellEvent(Landroid/graphics/PointF;)Z
    .locals 0

    const-string p0, "pointF"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public layoutHoney(Ljava/lang/String;Ljava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;)V
    .locals 0

    const-string p0, "type"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "positionData"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public notifyOnShown()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->notifyOnShown(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public final observeUiLifecycle(Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V
    .locals 3

    const-string v0, "observer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->uiLifecycleJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getUiLifecycleProvider()Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/Lifecycle;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/entity/HoneyPot$observeUiLifecycle$1$1;

    invoke-direct {v2, v0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot$observeUiLifecycle$1$1;-><init>(Landroidx/lifecycle/Lifecycle;Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V

    invoke-static {v1, v2}, Lcom/honeyspace/common/utils/CoroutineUtilKt;->callOnCancellation(Lkotlinx/coroutines/CoroutineScope;Lum/a;)Lkotlinx/coroutines/Job;

    move-result-object v1

    :cond_1
    iput-object v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->uiLifecycleJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onCreate()V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCreate - honey="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")  honeyScope="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p0, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getStandAlone()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->registerScreen(Lcom/honeyspace/sdk/HoneyScreen;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/entity/HoneyPot$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v1, 0x0

    :cond_1
    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setEnableIconCache(Z)V

    :cond_2
    return-void
.end method

.method public onDataChanged(Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->onDataChanged(Lcom/honeyspace/sdk/Honey;Lum/a;)V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDestroy honey="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Lcom/honeyspace/ui/common/entity/HoneyPot$onDestroy$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$onDestroy$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    const-string v2, "HoneyUIComponent onDestroy"

    invoke-virtual {v0, v2, v1}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    instance-of v0, p0, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getStandAlone()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->unRegisterScreen(Lcom/honeyspace/sdk/HoneyScreen;)V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyDrawingMonitor:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->destroy()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyDrawingMonitor:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isAccessibilityEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->checkAccessibilityFocus()V

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    iget-object v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->rootView:Landroid/view/View;

    if-eqz v1, :cond_3

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :cond_3
    iput-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->rootView:Landroid/view/View;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-void
.end method

.method public onUiModeUpdated()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->onUiModeUpdated(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public onUpdateWindowBounds()V
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeys:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onUpdateWindowBounds()V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public onViewCreated()V
    .locals 0

    return-void
.end method

.method public reapplyIconUI(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->reapplyIconUI(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    return-void
.end method

.method public reapplyUI()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->reapplyUI(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public refresh(I)V
    .locals 0

    return-void
.end method

.method public final removeHoney(Lcom/honeyspace/sdk/Honey;Z)Z
    .locals 2

    const-string v0, "honey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->rootView:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeView(Landroid/view/View;Landroid/view/View;)V

    :cond_0
    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->recycleHoney(Lcom/honeyspace/sdk/Honey;)V

    :cond_1
    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->onDestroy()V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->_honeys:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final setAccessibilityUtils(Lcom/honeyspace/common/utils/AccessibilityUtils;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-void
.end method

.method public final setBackgroundManager(Lcom/honeyspace/sdk/BackgroundManager;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    return-void
.end method

.method public final setDaggerComponent(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->daggerComponent:Ljava/lang/Object;

    return-void
.end method

.method public setEnableDrawingMonitor()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->isHoneyDrawingMonitor:Z

    return-void
.end method

.method public setEnableIconCache(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->enableIconCache:Z

    return-void
.end method

.method public final setHasChangedToNormalWhileHomeIsNotShown(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->hasChangedToNormalWhileHomeIsNotShown:Z

    return-void
.end method

.method public final setHiltComponent(Lcom/honeyspace/common/di/HoneyComponent;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->hiltComponent:Lcom/honeyspace/common/di/HoneyComponent;

    return-void
.end method

.method public final setHoneyData(Lcom/honeyspace/sdk/HoneyData;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyData:Lcom/honeyspace/sdk/HoneyData;

    return-void
.end method

.method public final setHoneyFactory(Lcom/honeyspace/sdk/HoneyFactory;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;

    return-void
.end method

.method public final setHoneyGeneratedComponentManager(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyGeneratedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-void
.end method

.method public final setHoneyInfo(Lcom/honeyspace/sdk/HoneyInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;

    return-void
.end method

.method public final setHoneyPotScope(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyPotScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public final setHoneyScreenManager(Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    return-void
.end method

.method public final setHoneySpaceInfo(Lcom/honeyspace/common/di/HoneySpaceInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->honeySpaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-void
.end method

.method public final setRootView(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->rootView:Landroid/view/View;

    return-void
.end method

.method public setStandAlone()V
    .locals 1

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setStandAlone(Z)V

    return-void
.end method

.method public setStandAlone(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->standAlone:Z

    return-void
.end method

.method public final setUiLifecycleProvider(Ljavax/inject/Provider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/Lifecycle;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;->uiLifecycleProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public updateData(Lcom/honeyspace/sdk/HoneyData;)V
    .locals 1

    const-string v0, "honeyData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setHoneyData(Lcom/honeyspace/sdk/HoneyData;)V

    return-void
.end method

.method public updateHoneyInfo(Lcom/honeyspace/sdk/HoneyInfo;)V
    .locals 1

    const-string v0, "honeyInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setHoneyInfo(Lcom/honeyspace/sdk/HoneyInfo;)V

    return-void
.end method
