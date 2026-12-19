.class public final Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;
.super Leb/u1;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# static fields
.field public static final synthetic w:I


# instance fields
.field public final r:Ljava/lang/String;

.field public s:Lbb/q;

.field public final t:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final u:Lmm/j;

.field public v:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Leb/u1;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "OpenFullFolderContainer"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->r:Ljava/lang/String;

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p2

    const-class v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-static {p2, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->t:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    new-instance p2, Li1/a;

    const/16 v0, 0xd

    invoke-direct {p2, p0, p1, v0}, Li1/a;-><init>(Ljava/lang/Object;Landroid/content/Context;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->u:Lmm/j;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method

.method private final getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->u:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static y(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;)V
    .locals 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v0, :cond_1

    const-string v1, "binding.previewStub"

    iget-object v2, v0, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Leb/u1;->o(Landroidx/databinding/ViewStubProxy;)Landroid/view/View;

    const-string v1, "binding.paletteStub"

    iget-object v3, v0, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-static {v3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Leb/u1;->o(Landroidx/databinding/ViewStubProxy;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->A(Lbb/q;)V

    :cond_0
    invoke-virtual {v3}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lbb/k;

    iget-object v0, v0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->getShowPaletteButtons()Lmm/n;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderPreviewBinding"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lbb/m;

    iget-object v0, v0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    invoke-super {p0}, Leb/u1;->h()V

    return-void
.end method

.method public static final synthetic z(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final A(Lbb/q;)V
    .locals 3

    iget-object v0, p1, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lbb/k;

    new-instance v1, Leb/z2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Leb/z2;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;Lbb/q;I)V

    iget-object p1, v0, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, v0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->b(Lhb/i0;)V

    return-void
.end method

.method public final B(Z)V
    .locals 8

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v2, :cond_5

    iget-object v0, v2, Lbb/q;->e:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    iget-object v1, v2, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    const-string v3, "binding.dragOutGuideStub"

    iget-object v4, v2, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-static {v4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Leb/u1;->o(Landroidx/databinding/ViewStubProxy;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v3

    invoke-virtual {v3}, Lhb/i0;->q0()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v3

    iget v3, v3, Lhb/i0;->q:I

    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->D(I)V

    :cond_0
    const-string v3, "binding.dragOutGuideBottomStub"

    iget-object v4, v2, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-static {v4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Leb/u1;->o(Landroidx/databinding/ViewStubProxy;)Landroid/view/View;

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v3

    invoke-virtual {v3}, Lhb/i0;->m0()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2
    :goto_0
    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->o0()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_4
    :goto_1
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v6

    const-wide/16 v0, 0x96

    invoke-virtual {v6, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v7, Leb/a3;

    const/4 v5, 0x0

    move-object v0, v7

    move-object v1, p0

    move v3, p1

    move-object v4, v6

    invoke-direct/range {v0 .. v5}, Leb/a3;-><init>(Leb/u1;Landroidx/databinding/ViewDataBinding;ZLandroid/animation/ValueAnimator;I)V

    invoke-virtual {v6, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->start()V

    :cond_5
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final C(Lbb/q;Z)V
    .locals 2

    invoke-virtual {p0}, Leb/u1;->getPaletteAnim()Landroid/animation/AnimatorSet;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    return-void

    :cond_1
    const-string v0, "binding.previewStub"

    iget-object v1, p1, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Leb/u1;->o(Landroidx/databinding/ViewStubProxy;)Landroid/view/View;

    iget-object v0, p1, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    const-string v1, "binding.paletteStub"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Leb/u1;->o(Landroidx/databinding/ViewStubProxy;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->A(Lbb/q;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->q0()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    iget p1, p1, Lhb/i0;->q:I

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->D(I)V

    :cond_2
    invoke-virtual {p0, p2}, Leb/u1;->p(Z)V

    return-void
.end method

.method public final D(I)V
    .locals 2

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0600ea

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    iget-object p0, p0, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    instance-of v1, p0, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v1, :cond_2

    check-cast p0, Landroid/graphics/drawable/LayerDrawable;

    goto :goto_1

    :cond_2
    move-object p0, v0

    :goto_1
    if-eqz p0, :cond_3

    const v1, 0x7f0a0211

    invoke-virtual {p0, v1}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_2

    :cond_3
    move-object p0, v0

    :goto_2
    instance-of v1, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_4

    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_5
    return-void
.end method

.method public final a(Lcom/honeyspace/sdk/BackgroundUtils;I)V
    .locals 0

    const-string p0, "backgroundUtil"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v1}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    if-eqz v1, :cond_1

    check-cast v1, Lbb/m;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget-object v1, v1, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    iget-object p1, v0, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;->a(Lhb/i0;)V

    :cond_1
    return-void
.end method

.method public final c()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lbb/q;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v1}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1}, Landroidx/databinding/ViewStubProxy;->getViewStub()Landroid/view/ViewStub;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {v1}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Leb/u1;->w(Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;Landroidx/lifecycle/LifecycleOwner;)V

    :cond_1
    return-void
.end method

.method public final d(Z)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onUiModeUpdated "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->B()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v2, v0, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->o0()Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, v0, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;->a(Lhb/i0;)V

    iget-object v0, v0, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lbb/k;

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    iget-object v0, v0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "viewModel"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-static {v2, v3}, Lk9/c;->X0(II)Lan/c;

    move-result-object v2

    invoke-virtual {v2}, Lan/a;->u()Lan/b;

    move-result-object v2

    :goto_0
    iget-boolean v4, v2, Lan/b;->i:Z

    if-eqz v4, :cond_8

    invoke-virtual {v2}, Lnm/t;->a()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v4, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->c(ILhb/i0;)Z

    move-result v6

    if-eqz v6, :cond_1

    check-cast v5, Landroid/widget/ImageView;

    invoke-virtual {v1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v6

    invoke-virtual {v6, v4}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result v4

    invoke-virtual {v0, v5, v4}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->e(Landroid/widget/ImageView;I)V

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    if-eqz v4, :cond_6

    const/4 v7, 0x1

    if-eq v4, v7, :cond_5

    const/4 v7, 0x2

    if-eq v4, v7, :cond_4

    const/4 v7, 0x3

    if-eq v4, v7, :cond_3

    if-eq v4, v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v7, 0x7f080121

    invoke-virtual {v4, v7, v6}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v7, 0x7f080124

    invoke-virtual {v4, v7, v6}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v7, 0x7f080129

    invoke-virtual {v4, v7, v6}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_1

    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v7, 0x7f080126

    invoke-virtual {v4, v7, v6}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_1

    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v7, 0x7f080128

    invoke-virtual {v4, v7, v6}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    :goto_1
    if-nez v6, :cond_7

    goto/16 :goto_0

    :cond_7
    check-cast v5, Landroid/widget/ImageView;

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_0

    :cond_8
    if-eqz p1, :cond_9

    invoke-virtual {p0}, Leb/u1;->u()V

    :cond_9
    return-void
.end method

.method public final destroy()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v0, :cond_2

    iget-object v1, v0, Lbb/q;->n:Lbb/o;

    iget-object v1, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    const-string v2, "it.folderTitle.title"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;->onEditorAction(I)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->v:Lkotlinx/coroutines/Job;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->v:Lkotlinx/coroutines/Job;

    iget-object v1, p0, Leb/u1;->p:Lcom/honeyspace/ui/common/tips/TipPopup;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/tips/TipPopup;->isShowing()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/tips/TipPopup;->dismiss(Z)V

    :cond_1
    iput-object v2, p0, Leb/u1;->p:Lcom/honeyspace/ui/common/tips/TipPopup;

    iget-object p0, v0, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lbb/k;

    iget-object p0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    const-string v0, "it.paletteStub.binding a\u2026orPaletteBinding).palette"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Leb/u1;->k(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;)V

    :cond_2
    return-void
.end method

.method public final e()V
    .locals 2

    new-instance v0, Leb/y2;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Leb/y2;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final f(Z)V
    .locals 1

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->q:I

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->D(I)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Leb/u1;->u()V

    :cond_0
    return-void
.end method

.method public final g()Ljava/lang/Boolean;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lbb/k;

    iget-object p0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->getPicker()Leb/r1;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Leb/r1;->k:Lr2/b;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method

.method public getAddAppButton()Landroid/widget/ImageView;
    .locals 0

    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object p0

    return-object p0
.end method

.method public getColorButtons()Landroid/widget/ImageView;
    .locals 0

    invoke-virtual {p0}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object p0

    return-object p0
.end method

.method public getContainer()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->r:Ljava/lang/String;

    return-object p0
.end method

.method public getTitleView()Landroid/widget/EditText;
    .locals 0

    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p0

    return-object p0
.end method

.method public final h()V
    .locals 2

    new-instance v0, Leb/y2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Leb/y2;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final i(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->D(I)V

    invoke-virtual {p0}, Leb/u1;->u()V

    return-void
.end method

.method public final n(Z)Landroid/animation/AnimatorSet;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v0, :cond_2

    iget-object v1, v0, Lbb/q;->e:Landroid/widget/ImageView;

    const-string v2, "it.addApps"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    const-string v2, "it.folderColor"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->E()Z

    move-result p0

    if-eqz p0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const p0, 0x3ecccccd    # 0.4f

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-static {v1, v0, p1, p0}, Lt5/f;->p(Landroid/widget/ImageView;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;ZF)Landroid/animation/AnimatorSet;

    move-result-object p0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 10

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    const/4 v1, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-nez v0, :cond_1

    goto :goto_3

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v1, :cond_4

    invoke-virtual {p0, p2}, Leb/u1;->m(Landroid/view/DragEvent;)Z

    move-result p2

    if-eqz p2, :cond_16

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz p2, :cond_2

    iget-object p2, p2, Lbb/q;->q:Lhb/i0;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    move-object p2, p1

    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "drag started: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p2

    iget v0, p2, Lhb/i0;->L:I

    if-ne v2, v0, :cond_3

    iget-object p1, p2, Lhb/i0;->J:Landroidx/lifecycle/MutableLiveData;

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-static {p2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lhb/g0;

    invoke-direct {v7, p2, p1}, Lhb/g0;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_2
    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->B(Z)V

    invoke-virtual {p0, v3}, Leb/u1;->x(Z)V

    goto/16 :goto_c

    :cond_4
    :goto_3
    if-nez v0, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_6

    invoke-virtual {p0, p2}, Leb/u1;->m(Landroid/view/DragEvent;)Z

    move-result p1

    if-eqz p1, :cond_16

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result p1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz p0, :cond_16

    iget-object p0, p0, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    if-eqz p0, :cond_16

    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->e(I)Leb/e2;

    move-result-object p2

    if-eqz p2, :cond_16

    iget-object p2, p2, Leb/e2;->e:Lbb/i;

    if-eqz p2, :cond_16

    iget-object p2, p2, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    if-eqz p2, :cond_16

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->showScrollHintOnDragOver(FLcom/honeyspace/ui/common/CellLayout;)V

    goto/16 :goto_c

    :cond_6
    :goto_4
    if-nez v0, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_8

    goto :goto_6

    :cond_8
    :goto_5
    if-nez v0, :cond_9

    goto :goto_7

    :cond_9
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x6

    if-ne v4, v5, :cond_a

    :goto_6
    move v4, v1

    goto :goto_8

    :cond_a
    :goto_7
    move v4, v3

    :goto_8
    if-eqz v4, :cond_b

    goto/16 :goto_c

    :cond_b
    const-string v4, " "

    if-nez v0, :cond_c

    goto :goto_9

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v2, :cond_f

    invoke-virtual {p0, p2}, Leb/u1;->m(Landroid/view/DragEvent;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v2, :cond_d

    iget-object v2, v2, Lbb/q;->q:Lhb/i0;

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    :cond_d
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "drag drop: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    iget-object p1, p1, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-nez p1, :cond_e

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0, p2}, Lhb/i0;->i(Landroid/view/DragEvent;)V

    goto/16 :goto_c

    :cond_e
    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1, p2, p0, v1}, Lhb/i0;->W0(Landroid/view/DragEvent;Landroid/view/View;Z)V

    goto :goto_c

    :cond_f
    :goto_9
    if-nez v0, :cond_10

    goto :goto_b

    :cond_10
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_15

    invoke-virtual {p0, p2}, Leb/u1;->m(Landroid/view/DragEvent;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p2}, Landroid/view/DragEvent;->getResult()Z

    move-result p2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v0, :cond_11

    iget-object v0, v0, Lbb/q;->q:Lhb/i0;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_11
    move-object v0, p1

    :goto_a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "drag ended: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Leb/u1;->v(I)V

    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->B(Z)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz p2, :cond_14

    iget-object p2, p2, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    if-eqz p2, :cond_14

    const-string v0, "hideScrollHintOnDragOver()"

    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p2, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_12

    invoke-static {v0, p1, v1, p1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_12
    iput-object p1, p2, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    iget-object v0, p2, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->l:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_13

    invoke-static {v0, p1, v1, p1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_13
    iput-object p1, p2, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->l:Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->d()V

    :cond_14
    invoke-virtual {p0, v1}, Leb/u1;->x(Z)V

    goto :goto_c

    :cond_15
    :goto_b
    move v1, v3

    :cond_16
    :goto_c
    return v1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 v0, 0x1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->N0()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    iget-boolean v1, v1, Lhb/i0;->N:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eq v1, v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    :cond_1
    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->isFocused()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string p1, "clear editing title touched"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x6

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;->onEditorAction(I)V

    return v0

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_4

    sget-object v1, Lcom/honeyspace/ui/common/ScreenManagerUtil;->INSTANCE:Lcom/honeyspace/ui/common/ScreenManagerUtil;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/ScreenManagerUtil;->getScreenManager(Landroid/content/Context;)Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string p1, "ignore close task: isOnStateTransition"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "close touched "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Leb/b3;

    const/4 p1, 0x0

    invoke-direct {v4, p0, p1}, Leb/b3;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Leb/u1;->getClose()Lum/a;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_4
    :goto_0
    return v0
.end method

.method public final q(Landroid/animation/AnimatorSet;Z)V
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz p0, :cond_3

    iget-object v0, p0, Lbb/q;->n:Lbb/o;

    iget-object v0, v0, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    xor-int/lit8 v1, p2, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;->c(Z)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    iget-object v0, p0, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lbb/k;

    iget-object v1, v0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {v1, v0, p2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->a(Lbb/k;Z)Landroid/animation/AnimatorSet;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    iget-object p0, p0, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderPreviewBinding"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lbb/m;

    iget-object p0, p0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v1, v1, [F

    if-eqz p2, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    aput v2, v1, v3

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    sget-object v0, Lgb/a;->b:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p0, v0}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-eqz p2, :cond_1

    const-wide/16 v0, 0xc8

    goto :goto_1

    :cond_1
    const-wide/16 v0, 0x96

    :goto_1
    invoke-virtual {p0, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    if-eqz p2, :cond_2

    const-wide/16 v0, 0x64

    goto :goto_2

    :cond_2
    const-wide/16 v0, 0x0

    :goto_2
    invoke-virtual {p0, v0, v1}, Landroid/animation/Animator;->setStartDelay(J)V

    invoke-virtual {p1, p0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_3
    return-void
.end method

.method public final r(Landroidx/databinding/ViewStubProxy;Landroid/view/View;)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz p0, :cond_3

    iget-object v0, p0, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lbb/c;

    if-eqz p1, :cond_3

    iget-object p2, p1, Lbb/c;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->setUp(Z)V

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p2}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lbb/e;

    if-eqz p1, :cond_3

    iget-object p2, p1, Lbb/e;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->setUp(Z)V

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p2}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lbb/k;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {p2}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lbb/m;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public setTitleEditMode(I)V
    .locals 2

    new-instance v0, Lq0/n;

    const/4 v1, 0x5

    invoke-direct {v0, p1, v1, p0}, Lq0/n;-><init>(IILjava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
