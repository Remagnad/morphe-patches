.class public final Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;
.super Leb/u1;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# static fields
.field public static final synthetic u:I


# instance fields
.field public final r:Ljava/lang/String;

.field public s:Lbb/s;

.field public t:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Leb/u1;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "OpenPopupFolderContainer"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->r:Ljava/lang/String;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method


# virtual methods
.method public final A()V
    .locals 1

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->q0()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->D()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    const/high16 p0, -0x1000000

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setColorFilter(I)V

    :cond_1
    return-void

    :cond_2
    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :goto_1
    return-void
.end method

.method public final B(Z)V
    .locals 3

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->q0()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lbb/s;->m:Landroidx/databinding/ViewStubProxy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    :cond_1
    if-eqz v1, :cond_3

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;->pageIndicator:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->D()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->changeMarkerColor(Z)V

    return-void

    :cond_2
    new-instance p1, Lf/e;

    const/16 v1, 0x1a

    invoke-direct {p1, v1, v0, p0}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method

.method public final C()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Lbb/k;

    if-eqz v2, :cond_1

    check-cast v0, Lbb/k;

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_4

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Lhb/i0;->q0()Z

    move-result v2

    iget-object v0, v0, Lbb/k;->h:Landroid/widget/ImageView;

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->D()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, -0x1

    goto :goto_2

    :cond_2
    const/high16 p0, -0x1000000

    :goto_2
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setColorFilter(I)V

    goto :goto_3

    :cond_3
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :cond_4
    :goto_3
    return-void
.end method

.method public final D()V
    .locals 3

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->q0()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->D()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/high16 v0, -0x1000000

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060380

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v0

    :goto_0
    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    if-ne v1, v0, :cond_2

    const/4 v2, 0x1

    :cond_2
    if-nez v2, :cond_3

    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3
    return-void
.end method

.method public final a(Lcom/honeyspace/sdk/BackgroundUtils;I)V
    .locals 7

    const-string v0, "backgroundUtil"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lbb/s;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    if-eqz v0, :cond_1

    const/16 v1, 0xc8

    int-to-float v1, v1

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->C()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;->FolderSetting:Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/BackgroundUtils;->useHomeUpBlurFactor(Lcom/honeyspace/sdk/BackgroundUtils$CustomBlurSetting;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lhb/i0;->C()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/BackgroundUtils;->getHomeUpBlurFactor()F

    move-result p0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_0
    mul-float/2addr p0, v1

    float-to-int p0, p0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v3

    iget v4, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I

    move-result v5

    iget v6, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    add-int/2addr v5, v6

    iget v6, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    add-int/2addr v6, v1

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, p1, p2, v2, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;->a(Lcom/honeyspace/sdk/BackgroundUtils;ILandroid/graphics/Rect;I)Landroid/view/SemBlurInfo$Builder;

    :cond_1
    return-void
.end method

.method public final b(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;->a(Lhb/i0;)V

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lbb/s;->m:Landroidx/databinding/ViewStubProxy;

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

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->B(Z)V

    :cond_1
    return-void
.end method

.method public final destroy()V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz p0, :cond_0

    iget-object v0, p0, Lbb/s;->n:Lbb/u;

    iget-object v0, v0, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    const-string v1, "it.folderTitle.title"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;->onEditorAction(I)V

    iget-object p0, p0, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lbb/k;

    iget-object p0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    const-string v0, "it.paletteStub.binding a\u2026orPaletteBinding).palette"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Leb/u1;->k(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;)V

    :cond_0
    return-void
.end method

.method public final f(Z)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lbb/s;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/ColorBackground;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    iget v1, v1, Lhb/i0;->q:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->D()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->A()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->B(Z)V

    iget-boolean v0, p0, Leb/u1;->i:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->C()V

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Leb/u1;->u()V

    :cond_2
    return-void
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

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->r:Ljava/lang/String;

    return-object p0
.end method

.method public getTitleView()Landroid/widget/EditText;
    .locals 0

    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p0

    return-object p0
.end method

.method public final i(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbb/s;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/ColorBackground;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public final n(Z)Landroid/animation/AnimatorSet;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz v0, :cond_2

    iget-object v1, v0, Lbb/s;->e:Landroid/widget/ImageView;

    const-string v2, "it.addApps"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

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
    .locals 8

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

    const/4 v2, 0x0

    if-nez v0, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v1, :cond_3

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "drag started: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Leb/u1;->m(Landroid/view/DragEvent;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    iget-object p1, p1, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    sget-object p2, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p2}, Lhb/i0;->M0(Landroid/view/View;Landroid/graphics/PointF;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p2

    invoke-virtual {p2}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "finishExitedDragAnim "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_2
    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->y(Z)V

    goto/16 :goto_4

    :cond_3
    :goto_1
    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_7

    invoke-virtual {p0, p2}, Leb/u1;->m(Landroid/view/DragEvent;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz v2, :cond_5

    iget-object v2, v2, Lbb/s;->p:Lhb/i0;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "drag drop: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    iget-object p1, p1, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-nez p1, :cond_6

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0, p2}, Lhb/i0;->i(Landroid/view/DragEvent;)V

    goto/16 :goto_4

    :cond_6
    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1, p2, p0, v1}, Lhb/i0;->W0(Landroid/view/DragEvent;Landroid/view/View;Z)V

    goto/16 :goto_4

    :cond_7
    :goto_2
    if-nez v0, :cond_8

    goto :goto_3

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x6

    if-ne v3, v4, :cond_9

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "drag exited: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Leb/u1;->m(Landroid/view/DragEvent;)Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p2

    iget-object p2, p2, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p2, :cond_b

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->t:Lkotlinx/coroutines/Job;

    if-nez v0, :cond_b

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Leb/j3;

    invoke-direct {v5, p0, p2, p1}, Leb/j3;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->t:Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_9
    :goto_3
    if-nez v0, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_b

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "drag ended: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Leb/u1;->m(Landroid/view/DragEvent;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p0, v2}, Leb/u1;->v(I)V

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->y(Z)V

    :cond_b
    :goto_4
    return v1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p0, 0x1

    return p0
.end method

.method public final q(Landroid/animation/AnimatorSet;Z)V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz p0, :cond_1

    iget-object v0, p0, Lbb/s;->n:Lbb/u;

    iget-object v0, v0, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    xor-int/lit8 v1, p2, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;->c(Z)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    iget-object p0, p0, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    instance-of v0, p0, Lbb/k;

    if-eqz v0, :cond_0

    check-cast p0, Lbb/k;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    iget-object v0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {v0, p0, p2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->a(Lbb/k;Z)Landroid/animation/AnimatorSet;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_1
    return-void
.end method

.method public final r(Landroidx/databinding/ViewStubProxy;Landroid/view/View;)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz p0, :cond_0

    iget-object v0, p0, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p2}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lbb/k;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    :cond_0
    return-void
.end method

.method public final y(Z)V
    .locals 8

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->s:Lbb/s;

    if-eqz v2, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v6

    const-wide/16 v0, 0x96

    invoke-virtual {v6, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v7, Leb/a3;

    const/4 v5, 0x1

    move-object v0, v7

    move-object v1, p0

    move v3, p1

    move-object v4, v6

    invoke-direct/range {v0 .. v5}, Leb/a3;-><init>(Leb/u1;Landroidx/databinding/ViewDataBinding;ZLandroid/animation/ValueAnimator;I)V

    invoke-virtual {v6, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->start()V

    :cond_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final z(Lbb/s;Z)V
    .locals 3

    invoke-virtual {p0}, Leb/u1;->getPaletteAnim()Landroid/animation/AnimatorSet;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-void

    :cond_1
    const-string v0, "binding.paletteStub"

    iget-object v2, p1, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Leb/u1;->o(Landroidx/databinding/ViewStubProxy;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    instance-of v2, v0, Lbb/k;

    if-eqz v2, :cond_2

    check-cast v0, Lbb/k;

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_3

    new-instance v2, Leb/i3;

    invoke-direct {v2, p0, p1, v1}, Leb/i3;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;Lbb/s;I)V

    iget-object p1, v0, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, v0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->b(Lhb/i0;)V

    :cond_3
    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    invoke-virtual {p1}, Lhb/i0;->q0()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->C()V

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->B(Z)V

    :cond_4
    invoke-virtual {p0, p2}, Leb/u1;->p(Z)V

    return-void
.end method
