.class public abstract Leb/u1;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Leb/s1;


# static fields
.field public static final synthetic q:I


# instance fields
.field public e:Lhb/i0;

.field public h:Landroid/animation/AnimatorSet;

.field public i:Z

.field public j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

.field public k:Landroid/widget/ImageView;

.field public l:Landroid/widget/ImageView;

.field public m:Lcom/honeyspace/sdk/HoneyWindowController;

.field public n:Lfb/f;

.field public o:Lum/a;

.field public p:Lcom/honeyspace/ui/common/tips/TipPopup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private final getLastIconView()Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 2

    invoke-virtual {p0}, Leb/u1;->getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getViewHolder(I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    instance-of v1, p0, Leb/e2;

    if-eqz v1, :cond_1

    check-cast p0, Leb/e2;

    goto :goto_1

    :cond_1
    move-object p0, v0

    :goto_1
    if-eqz p0, :cond_2

    iget-object p0, p0, Leb/e2;->e:Lbb/i;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    goto :goto_2

    :cond_2
    move-object p0, v0

    :goto_2
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    return-object p0

    :cond_3
    return-object v0
.end method

.method public static k(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;)V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->i:Leb/r1;

    if-eqz v1, :cond_0

    iget-object v2, v1, Leb/r1;->k:Lr2/b;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lf/n0;->dismiss()V

    iput-object v0, v1, Leb/r1;->k:Lr2/b;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dismiss picker "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->i:Leb/r1;

    return-void
.end method

.method private final setKeyListener(Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_0

    new-instance v0, Leb/t1;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Leb/t1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_0
    return-void
.end method

.method private final setPosition(Lcom/honeyspace/ui/common/tips/TipPopup;)V
    .locals 3

    invoke-direct {p0}, Leb/u1;->getLastIconView()Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x2

    new-array v1, v0, [I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v2, 0x0

    aget v2, v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    div-int/2addr p0, v0

    add-int/2addr p0, v2

    const/4 v0, 0x1

    aget v0, v1, v0

    invoke-virtual {p1, p0, v0}, Lcom/honeyspace/ui/common/tips/TipPopup;->setTargetPosition(II)V

    :cond_0
    return-void
.end method


# virtual methods
.method public d(Z)V
    .locals 0

    return-void
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->c0:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->c0:I

    invoke-virtual {p0}, Leb/u1;->getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v2

    invoke-virtual {v3, v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->findViewById(II)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    instance-of v2, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_1

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->stopBounceAnimation()V

    :cond_2
    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    iput v1, v0, Lhb/i0;->c0:I

    :cond_3
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public e()V
    .locals 0

    return-void
.end method

.method public g()Ljava/lang/Boolean;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getAddAppButton()Landroid/widget/ImageView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getAddAppsButton()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Leb/u1;->k:Landroid/widget/ImageView;

    return-object p0
.end method

.method public final getClose()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Leb/u1;->o:Lum/a;

    return-object p0
.end method

.method public getColorButton()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Leb/u1;->l:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getColorButtons()Landroid/widget/ImageView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract synthetic getContainer()Landroid/view/View;
.end method

.method public getFirstIconView()Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 3

    invoke-virtual {p0}, Leb/u1;->getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getViewHolder(I)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    instance-of v2, p0, Leb/e2;

    if-eqz v2, :cond_1

    check-cast p0, Leb/e2;

    goto :goto_1

    :cond_1
    move-object p0, v1

    :goto_1
    if-eqz p0, :cond_2

    iget-object p0, p0, Leb/e2;->e:Lbb/i;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    :cond_2
    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    return-object v1
.end method

.method public abstract getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;
.end method

.method public getHoneyWindowController()Lcom/honeyspace/sdk/HoneyWindowController;
    .locals 0

    iget-object p0, p0, Leb/u1;->m:Lcom/honeyspace/sdk/HoneyWindowController;

    return-object p0
.end method

.method public final getKeyAction()Lfb/f;
    .locals 0

    iget-object p0, p0, Leb/u1;->n:Lfb/f;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "keyAction"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public abstract synthetic getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;
.end method

.method public final getPaletteAnim()Landroid/animation/AnimatorSet;
    .locals 0

    iget-object p0, p0, Leb/u1;->h:Landroid/animation/AnimatorSet;

    return-object p0
.end method

.method public getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;
    .locals 0

    iget-object p0, p0, Leb/u1;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    return-object p0
.end method

.method public getTitleView()Landroid/widget/EditText;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getViewModel()Lhb/i0;
    .locals 0

    iget-object p0, p0, Leb/u1;->e:Lhb/i0;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public h()V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Leb/u1;->i:Z

    invoke-virtual {p0}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    invoke-virtual {p0}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusable(I)V

    :goto_1
    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_2
    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v0, v2}, Landroid/view/View;->setFocusable(I)V

    :goto_3
    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_4
    return-void
.end method

.method public abstract i(I)V
.end method

.method public final j(I)V
    .locals 1

    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    invoke-virtual {p0}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_2
    return-void
.end method

.method public final l(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 1

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Leb/s1;->c()V

    iget-object p1, p0, Leb/u1;->p:Lcom/honeyspace/ui/common/tips/TipPopup;

    if-eqz p1, :cond_0

    invoke-direct {p0, p1}, Leb/u1;->setPosition(Lcom/honeyspace/ui/common/tips/TipPopup;)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/tips/TipPopup;->show(I)V

    :cond_0
    return-void
.end method

.method public final m(Landroid/view/DragEvent;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->J()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isInterestingData(Landroid/view/DragEvent;Lcom/honeyspace/sdk/HoneyType;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public abstract n(Z)Landroid/animation/AnimatorSet;
.end method

.method public final o(Landroidx/databinding/ViewStubProxy;)Landroid/view/View;
    .locals 2

    invoke-virtual {p1}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p1}, Landroidx/databinding/ViewStubProxy;->getViewStub()Landroid/view/ViewStub;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1, v0}, Leb/u1;->r(Landroidx/databinding/ViewStubProxy;Landroid/view/View;)V

    move-object v1, v0

    :cond_1
    return-object v1
.end method

.method public final p(Z)V
    .locals 3

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    iput-boolean p1, p0, Leb/u1;->i:Z

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, v1}, Leb/u1;->n(Z)Landroid/animation/AnimatorSet;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {p0, v0, p1}, Leb/u1;->q(Landroid/animation/AnimatorSet;Z)V

    iput-object v0, p0, Leb/u1;->h:Landroid/animation/AnimatorSet;

    new-instance v1, Landroidx/recyclerview/widget/a0;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0, p1}, Landroidx/recyclerview/widget/a0;-><init>(ILandroid/view/ViewGroup;Z)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public abstract q(Landroid/animation/AnimatorSet;Z)V
.end method

.method public abstract r(Landroidx/databinding/ViewStubProxy;Landroid/view/View;)V
.end method

.method public final s(Lcom/honeyspace/common/utils/DisplayHelper;ZLcom/honeyspace/sdk/HoneyWindowController;Lcom/honeyspace/sdk/source/entity/FolderItem;)V
    .locals 9

    invoke-virtual {p0, p3}, Leb/u1;->setHoneyWindowController(Lcom/honeyspace/sdk/HoneyWindowController;)V

    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p3

    invoke-direct {p0, p3}, Leb/u1;->setKeyListener(Landroid/view/View;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p3

    invoke-virtual {p3}, Lhb/i0;->m0()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v1

    invoke-virtual {v1}, Lhb/i0;->E()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const v1, 0x3ecccccd    # 0.4f

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    new-instance v8, Lcom/honeyspace/ui/common/quickoption/a;

    const/4 v7, 0x1

    move-object v1, v8

    move-object v2, p0

    move-object v3, p4

    move-object v4, p1

    move v5, p2

    move-object v6, v0

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/ui/common/quickoption/a;-><init>(Landroid/widget/FrameLayout;Ljava/lang/Object;Lcom/honeyspace/common/log/LogTag;ZLjava/lang/Object;I)V

    invoke-virtual {v0, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object p1

    invoke-direct {p0, p1}, Leb/u1;->setKeyListener(Landroid/view/View;)V

    :cond_2
    invoke-virtual {p3}, Lhb/i0;->o0()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object p1

    invoke-direct {p0, p1}, Leb/u1;->setKeyListener(Landroid/view/View;)V

    :cond_3
    invoke-virtual {p3}, Lhb/i0;->t0()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p2

    if-nez p2, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    :cond_5
    :goto_1
    invoke-virtual {p3}, Lhb/i0;->q0()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p1

    iget p1, p1, Lhb/i0;->q:I

    invoke-virtual {p0, p1}, Leb/u1;->i(I)V

    :cond_6
    return-void
.end method

.method public setAddAppsButton(Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Leb/u1;->k:Landroid/widget/ImageView;

    return-void
.end method

.method public final setClose(Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Leb/u1;->o:Lum/a;

    return-void
.end method

.method public setCloseAction(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "close"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Leb/u1;->o:Lum/a;

    return-void
.end method

.method public setColorButton(Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Leb/u1;->l:Landroid/widget/ImageView;

    return-void
.end method

.method public setEducationWork(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)V
    .locals 3

    const-string v0, "workProfileStringCache"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/tips/TipPopup;

    invoke-virtual {p0}, Leb/u1;->getContainer()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/tips/TipPopup;-><init>(Landroid/view/View;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getWorkProfileEdu()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/tips/TipPopup;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/tips/TipPopup;->setExpanded(Z)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getWorkProfileEduAccept()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lka/e0;

    invoke-direct {v2, v0, v1}, Lka/e0;-><init>(Lcom/honeyspace/ui/common/tips/TipPopup;I)V

    invoke-virtual {v0, p1, v2}, Lcom/honeyspace/ui/common/tips/TipPopup;->setAction(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    iput-object v0, p0, Leb/u1;->p:Lcom/honeyspace/ui/common/tips/TipPopup;

    return-void
.end method

.method public setHoneyWindowController(Lcom/honeyspace/sdk/HoneyWindowController;)V
    .locals 0

    iput-object p1, p0, Leb/u1;->m:Lcom/honeyspace/sdk/HoneyWindowController;

    return-void
.end method

.method public final setKeyAction(Lfb/f;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Leb/u1;->n:Lfb/f;

    return-void
.end method

.method public final setPaletteAnim(Landroid/animation/AnimatorSet;)V
    .locals 0

    iput-object p1, p0, Leb/u1;->h:Landroid/animation/AnimatorSet;

    return-void
.end method

.method public final setPaletteOpen(Z)V
    .locals 0

    iput-boolean p1, p0, Leb/u1;->i:Z

    return-void
.end method

.method public setTitle(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;)V
    .locals 0

    iput-object p1, p0, Leb/u1;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    return-void
.end method

.method public setTitleEditMode(I)V
    .locals 0

    return-void
.end method

.method public final setViewModel(Lhb/i0;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Leb/u1;->e:Lhb/i0;

    return-void
.end method

.method public final t(Z)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x10

    :goto_1
    invoke-interface {p0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    :cond_2
    invoke-interface {p0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateIndicatorAccessibility(I)V

    :cond_3
    invoke-interface {p0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2, v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemForKeyboard(I)V

    :cond_4
    invoke-interface {p0}, Leb/s1;->getTitleView()Landroid/widget/EditText;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setFocusable(I)V

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v2, p1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    :cond_5
    invoke-interface {p0}, Leb/s1;->getAddAppButton()Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(I)V

    :cond_6
    invoke-interface {p0}, Leb/s1;->getColorButtons()Landroid/widget/ImageView;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(I)V

    :cond_7
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - visibility:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", alpha:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u()V
    .locals 7

    invoke-virtual {p0}, Leb/u1;->getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    iget-object p0, p0, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-nez p0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_6

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v4, v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    check-cast v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    goto :goto_1

    :cond_2
    move-object v3, v5

    :goto_1
    if-eqz v3, :cond_5

    invoke-static {v3}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v3

    invoke-virtual {v3}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    instance-of v6, v4, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v6, :cond_3

    check-cast v4, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_3

    :cond_3
    move-object v4, v5

    :goto_3
    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v4, p0}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    goto :goto_2

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method public final v(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateOptionVisibility "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/u1;->getAddAppsButton()Landroid/widget/ImageView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    invoke-virtual {p0}, Leb/u1;->getColorButton()Landroid/widget/ImageView;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method public final w(Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    invoke-virtual {p1, p2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    iget-object p0, p0, Lhb/i0;->H:Lcb/h;

    if-eqz p0, :cond_4

    iget-object p0, p0, Lcb/h;->t:Lcb/i;

    if-eqz p0, :cond_4

    iget-object p1, p1, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;->pageIndicator:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p2, p1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz p2, :cond_0

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcb/i;->n()I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    :goto_1
    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcb/i;->p()I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :goto_2
    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Lcb/i;->o()I

    move-result p0

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    :cond_4
    :goto_3
    return-void
.end method

.method public final x(Z)V
    .locals 3

    invoke-virtual {p0}, Leb/u1;->getHoneyWindowController()Lcom/honeyspace/sdk/HoneyWindowController;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneyWindowController;->getWindowInfo(Landroid/content/Context;)Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateSystemUI "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    sget-object p0, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/SystemUIControlUtils;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->showStatusBar(Landroid/view/Window;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->showNavigationBar(Landroid/view/Window;)V

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/SystemUIControlUtils;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->hideStatusBar(Landroid/view/Window;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->hideNavigationBar(Landroid/view/Window;)V

    :cond_1
    :goto_0
    return-void
.end method
