.class public final Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;
.super Landroid/widget/FrameLayout;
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

.field public final m:Lmm/j;

.field public n:I

.field public o:F

.field public p:Landroid/animation/ObjectAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "DeletePageLayout"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->e:Ljava/lang/String;

    new-instance p2, Lof/d;

    const/4 v0, 0x1

    invoke-direct {p2, p0, v0}, Lof/d;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->h:Lmm/j;

    new-instance p2, Lof/d;

    const/4 v0, 0x3

    invoke-direct {p2, p0, v0}, Lof/d;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->i:Lmm/j;

    new-instance p2, Lof/d;

    const/4 v0, 0x2

    invoke-direct {p2, p0, v0}, Lof/d;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->j:Lmm/j;

    new-instance p2, Lof/d;

    const/4 v0, 0x6

    invoke-direct {p2, p0, v0}, Lof/d;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->k:Lmm/j;

    new-instance p2, Lof/d;

    const/4 v0, 0x5

    invoke-direct {p2, p0, v0}, Lof/d;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->l:Lmm/j;

    new-instance p2, Lof/d;

    const/4 v0, 0x4

    invoke-direct {p2, p0, v0}, Lof/d;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->m:Lmm/j;

    const/4 p2, -0x1

    iput p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->n:I

    new-instance p2, Landroid/animation/ObjectAnimator;

    invoke-direct {p2}, Landroid/animation/ObjectAnimator;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->p:Landroid/animation/ObjectAnimator;

    new-instance p2, Lv1/d;

    const/16 v0, 0x16

    invoke-direct {p2, v0, p0, p1}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static a(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Landroid/content/Context;Landroid/view/View;)V
    .locals 8

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getPageId()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B1:Lcom/honeyspace/common/di/HoneySpaceType;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "click delete page button, pageId = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", space = "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->w:Z

    if-nez v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    if-nez v0, :cond_2

    const-string p1, "deletePage, skip due to running AddDeleteAnimation"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-nez v0, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    if-eqz v0, :cond_4

    const-string p1, "deletePage, skip due to invisible"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    if-eqz p0, :cond_9

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R1:Lum/a;

    if-eqz p0, :cond_9

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto/16 :goto_5

    :cond_4
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getPageId()I

    move-result v3

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v4}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K(I)Z

    move-result v0

    if-eqz v0, :cond_5

    move v0, v2

    goto :goto_3

    :cond_5
    move v0, v1

    :goto_3
    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    move v2, v1

    :goto_4
    if-nez v2, :cond_7

    const-string p1, "deletePage, skip due to existing item on HomeOnly"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_7
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-result-object v0

    if-eqz v0, :cond_8

    const-string v2, "view"

    invoke-static {p2, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/ui/common/util/VibratorUtil;->Companion:Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;->getVIBRATION_DELETE_PAGE()I

    move-result v2

    invoke-virtual {v0, p2, v2}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback(Landroid/view/View;I)V

    :cond_8
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p2

    if-eqz p2, :cond_9

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getPageId()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K(I)Z

    move-result v0

    new-instance v2, Lof/c;

    invoke-direct {v2, p1, p0, p2}, Lof/c;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    invoke-static {v0, v2}, Lcom/honeyspace/common/utils/BooleanExtensionKt;->then(ZLum/a;)Z

    move-result p1

    new-instance v0, Lof/d;

    invoke-direct {v0, p0, v1}, Lof/d;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    invoke-static {p1, v0}, Lcom/honeyspace/common/utils/BooleanExtensionKt;->else(ZLum/a;)Z

    move-result p0

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v0

    const-string v1, "601"

    const-string v2, "6002"

    int-to-long v3, p0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x18

    invoke-static/range {v0 .. v7}, Lpf/k;->e(Lpf/k;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/LinkedHashMap;I)V

    :cond_9
    :goto_5
    return-void
.end method

.method public static final synthetic b(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lkf/a;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getBinding()Lkf/a;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic c(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic d(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getPageId()I

    move-result p0

    return p0
.end method

.method public static final synthetic e(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getRank()I

    move-result p0

    return p0
.end method

.method public static final synthetic f(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static final g(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)V
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->t:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->h:Lmf/b;

    check-cast v0, Ljf/q;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljf/q;->s(IZ)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    iput v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->n:I

    return-void
.end method

.method private final getBinding()Lkf/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkf/a;

    return-object p0
.end method

.method private final getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    return-object p0
.end method

.method private final getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method private final getPageId()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getRank()I
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    sget-object v0, Ly0/e1;->e:Ly0/e1;

    if-nez p0, :cond_0

    sget-object p0, Lcn/e;->a:Lcn/e;

    goto :goto_0

    :cond_0
    new-instance v1, Lcn/i;

    new-instance v2, Lgf/a;

    const/16 v3, 0x15

    invoke-direct {v2, v3, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {v1, v0, v2}, Lcn/i;-><init>(Lum/c;Lgf/a;)V

    move-object p0, v1

    :goto_0
    sget-object v0, Ljc/c0;->D:Ljc/c0;

    invoke-static {p0, v0}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    invoke-static {p0}, Lcn/m;->C0(Lcn/g;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;->getRank()I

    move-result p0

    return p0
.end method

.method private final getVibratorUtil()Lcom/honeyspace/ui/common/util/VibratorUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/VibratorUtil;

    return-object p0
.end method

.method private final getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    return-object p0
.end method

.method public static final h(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V
    .locals 8

    iget v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->o:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    const-string p1, "updateDeletePageAlpha return by not visible"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getPageId()I

    move-result v0

    iget v4, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->n:I

    iget v5, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->o:F

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "type? "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Li4/e;->B(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", this? "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", target = {"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getPageId()I

    move-result v4

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v5}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K(I)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v3

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    if-ne v0, v3, :cond_3

    move v0, v3

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    if-eqz v0, :cond_4

    goto :goto_6

    :cond_4
    iget v0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->n:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getPageId()I

    move-result v4

    if-eq v0, v4, :cond_8

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getPageId()I

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPreview()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->h:Lmf/b;

    check-cast v6, Ljf/q;

    invoke-virtual {v6, v4, v5}, Ljf/q;->t(IZ)I

    move-result v4

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->t:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-eq v4, v5, :cond_6

    iget v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->v:I

    if-ne v4, v0, :cond_5

    goto :goto_3

    :cond_5
    move v0, v2

    goto :goto_4

    :cond_6
    :goto_3
    move v0, v3

    :goto_4
    if-ne v0, v3, :cond_7

    move v0, v3

    goto :goto_5

    :cond_7
    move v0, v2

    :goto_5
    if-eqz v0, :cond_9

    :cond_8
    iget v1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->o:F

    :cond_9
    :goto_6
    if-eqz p1, :cond_d

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_b

    if-eq p1, v3, :cond_a

    const/4 v0, 0x2

    if-eq p1, v0, :cond_a

    goto :goto_7

    :cond_a
    new-array p1, v3, [F

    aput v1, p1, v2

    invoke-static {p0, p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->animateAlpha(Landroid/view/View;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->p:Landroid/animation/ObjectAnimator;

    goto :goto_7

    :cond_b
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->p:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/Animator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->p:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/Animator;->cancel()V

    :cond_c
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_7
    return-void

    :cond_d
    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToWindow()V
    .locals 5

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v2, Lof/i;

    const/4 v3, 0x0

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-direct {v2, v4, p0, v3}, Lof/i;-><init>(Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/common/log/LogTag;I)V

    new-instance v3, Lof/e;

    invoke-direct {v3, p0, v1}, Lof/e;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    new-instance v2, Lof/f;

    invoke-direct {v2, p0, v0, v1}, Lof/f;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lkotlin/coroutines/Continuation;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T0:Lkotlinx/coroutines/flow/SharedFlow;

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->getFrvModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v2, Lof/g;

    invoke-direct {v2, p0, v0, v1}, Lof/g;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;Lkotlin/coroutines/Continuation;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->t:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {v0, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method
