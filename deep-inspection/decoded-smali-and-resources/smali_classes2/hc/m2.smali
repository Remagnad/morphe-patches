.class public final Lhc/m2;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public final h:Lcom/honeyspace/sdk/HoneyActionController;

.field public final i:Lcc/f;

.field public final j:Lcc/c;

.field public final k:Ljava/lang/String;

.field public l:Landroid/view/View;

.field public m:Landroid/graphics/Rect;

.field public n:Landroid/graphics/Rect;

.field public o:Lec/i;

.field public final p:Ljava/lang/Object;

.field public screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyActionController;Lcc/f;Lcc/c;)V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyActionController"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskUtil"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "previewPresenter"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lhc/m2;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lhc/m2;->h:Lcom/honeyspace/sdk/HoneyActionController;

    iput-object p4, p0, Lhc/m2;->i:Lcc/f;

    iput-object p5, p0, Lhc/m2;->j:Lcc/c;

    const-string p1, "PreviewWindowPot"

    iput-object p1, p0, Lhc/m2;->k:Ljava/lang/String;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhc/m2;->p:Ljava/lang/Object;

    return-void
.end method

.method public static final a(Lhc/m2;)V
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "binding"

    if-eqz v0, :cond_1

    new-instance v0, Landroid/view/SemBlurInfo$Builder;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b00c5

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/SemBlurInfo$Builder;->setRadius(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f06038b

    invoke-static {v3, v4}, Ln0/g;->b(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/SemBlurInfo$Builder;->setBackgroundColor(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0705ec

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/SemBlurInfo$Builder;->setBackgroundCornerRadius(F)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object v0

    const-string v3, "Builder(SemBlurInfo.BLUR\u2026\n                .build()"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/m2;->o:Lec/i;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lec/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v0, p0, Lhc/m2;->o:Lec/i;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const v1, 0x7f08023e

    invoke-virtual {p0, v1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    iget-object v0, v0, Lec/i;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final b(II)Z
    .locals 6

    const-string v0, "[AERO] isInsidePreviewWindow x="

    const-string v1, "[AERO] isInsidePreviewWindow previewWindowRect="

    iget-object v2, p0, Lhc/m2;->p:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lhc/m2;->n:Landroid/graphics/Rect;

    if-eqz v3, :cond_0

    invoke-virtual {v3, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v3

    iget-object v4, p0, Lhc/m2;->n:Landroid/graphics/Rect;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", y="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " result="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    monitor-exit v2

    return v3

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0
.end method

.method public final createView()Landroid/view/View;
    .locals 13

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d0140

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lec/i;

    invoke-virtual {v1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v4, v1, Lec/i;->h:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_0

    check-cast v5, Landroid/view/View;

    iput-object v5, p0, Lhc/m2;->l:Landroid/view/View;

    :cond_0
    iget-object v5, p0, Lhc/m2;->l:Landroid/view/View;

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lyc/g;

    if-eqz v6, :cond_1

    check-cast v5, Lyc/g;

    iget-object v5, v5, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_0

    :cond_1
    const-string v6, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lfc/i;

    invoke-virtual {v5}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    :goto_0
    move-object v8, v5

    const-string v5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v8, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v8

    check-cast v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x3

    if-gt v6, v7, :cond_2

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    :cond_2
    new-instance v6, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    invoke-direct {v6, v7}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    invoke-virtual {v4, v6}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-instance v7, Lhc/j2;

    invoke-direct {v7, v5}, Lhc/j2;-><init>(I)V

    iput-object v7, v6, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    new-instance v5, Lhc/i2;

    iget-object v9, p0, Lhc/m2;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v10, p0, Lhc/m2;->h:Lcom/honeyspace/sdk/HoneyActionController;

    iget-object v11, p0, Lhc/m2;->screenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-eqz v11, :cond_4

    iget-object v12, p0, Lhc/m2;->i:Lcc/f;

    move-object v6, v5

    move-object v7, p0

    invoke-direct/range {v6 .. v12}, Lhc/i2;-><init>(Lhc/m2;Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneyScreenManager;Lcc/f;)V

    invoke-virtual {v4, v5}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    const-string v2, "root"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->isLayoutRequested()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {p0}, Lhc/m2;->a(Lhc/m2;)V

    goto :goto_1

    :cond_3
    new-instance v2, Lhc/k2;

    invoke-direct {v2, p0, v3}, Lhc/k2;-><init>(Lhc/m2;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :goto_1
    const-string v1, "inflate<PreviewWindowPot\u2026wBackground() }\n        }"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lec/i;

    iput-object v0, p0, Lhc/m2;->o:Lec/i;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    const-string v0, "binding.root"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_4
    const-string p0, "screenManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    const-string p0, "anchorView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhc/m2;->k:Ljava/lang/String;

    return-object p0
.end method

.method public final onViewCreated()V
    .locals 10

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    const/4 v0, 0x2

    new-array v1, v0, [I

    iget-object v2, p0, Lhc/m2;->l:Landroid/view/View;

    const-string v3, "anchorView"

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v2, Landroid/graphics/Rect;

    const/4 v5, 0x0

    aget v5, v1, v5

    const/4 v6, 0x1

    aget v7, v1, v6

    iget-object v8, p0, Lhc/m2;->l:Landroid/view/View;

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v8

    add-int/2addr v8, v5

    aget v1, v1, v6

    iget-object v9, p0, Lhc/m2;->l:Landroid/view/View;

    if-eqz v9, :cond_3

    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v3, v1

    invoke-direct {v2, v5, v7, v8, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v2, p0, Lhc/m2;->m:Landroid/graphics/Rect;

    iget-object v1, p0, Lhc/m2;->o:Lec/i;

    const-string v2, "binding"

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroidx/picker/features/composable/widget/b;

    const/4 v5, 0x6

    invoke-direct {v3, v5, p0}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v1, p0, Lhc/m2;->o:Lec/i;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    new-instance v3, Lcom/android/systemui/shared/rotation/b;

    invoke-direct {v3, v0, p0}, Lcom/android/systemui/shared/rotation/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    iget-object v0, p0, Lhc/m2;->o:Lec/i;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lhc/k2;

    invoke-direct {v1, p0, v6}, Lhc/k2;-><init>(Lhc/m2;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method
