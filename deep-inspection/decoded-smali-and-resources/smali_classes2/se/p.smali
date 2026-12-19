.class public final Lse/p;
.super Lse/j;
.source "SourceFile"


# static fields
.field public static final J:Landroid/view/animation/PathInterpolator;

.field public static final K:Landroid/view/animation/PathInterpolator;

.field public static final L:Landroid/view/animation/PathInterpolator;

.field public static final M:Landroid/view/animation/PathInterpolator;

.field public static final N:Landroid/view/animation/PathInterpolator;

.field public static final O:Landroid/view/animation/PathInterpolator;


# instance fields
.field public final G:Lre/d;

.field public final H:Lse/o;

.field public final I:Lse/o;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e99999a    # 0.3f

    const v2, 0x3f333333    # 0.7f

    invoke-direct {v0, v1, v2, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lse/p;->J:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v3, 0x3d8f5c29    # 0.07f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3dcccccd    # 0.1f

    invoke-direct {v0, v4, v3, v4, v5}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lse/p;->K:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v3, 0x3e4ccccd    # 0.2f

    const v6, 0x3f666666    # 0.9f

    invoke-direct {v0, v3, v6, v3, v6}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lse/p;->L:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v3, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v4, v3, v4, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lse/p;->M:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v3, v1, v5, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lse/p;->N:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    invoke-direct {v0, v2, v1, v2, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lse/p;->O:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Lde/i;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lie/s0;)V
    .locals 1

    const-string v0, "lifecycleOwner"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskListViewModel"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskLockDelegator"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskIconDelegator"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskSceneDelegator"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "digitalWellBeingDelegator"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p10}, Lse/j;-><init>(Lde/i;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lie/s0;)V

    new-instance p2, Lre/d;

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p3, "binding.root.context"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p1}, Lre/d;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lse/p;->G:Lre/d;

    new-instance p1, Lse/o;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lse/o;-><init>(Lse/p;I)V

    iput-object p1, p0, Lse/p;->H:Lse/o;

    new-instance p1, Lse/o;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lse/o;-><init>(Lse/p;I)V

    iput-object p1, p0, Lse/p;->I:Lse/o;

    return-void
.end method

.method public static L(F)F
    .locals 9

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_0

    sget-object v1, Lse/p;->O:Landroid/view/animation/PathInterpolator;

    sget-object v2, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    sub-float v3, p0, v0

    const/4 v4, 0x0

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    const/high16 v7, 0x40400000    # 3.0f

    sget-object p0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v8

    invoke-virtual/range {v2 .. v8}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p0

    invoke-virtual {v1, p0}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result p0

    sub-float p0, v0, p0

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    const/high16 v3, 0x3f000000    # 0.5f

    const v4, 0x3f666666    # 0.9f

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    sget-object v8, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v7

    move v2, p0

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p0

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/animation/LinearInterpolator;->getInterpolation(F)F

    move-result p0

    :goto_0
    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lk9/c;->n(FFF)F

    move-result p0

    return p0
.end method


# virtual methods
.method public final A(F)V
    .locals 1

    invoke-static {p1}, Lse/p;->L(F)F

    move-result p1

    iget-object v0, p0, Lse/j;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0}, Lse/j;->D()Lee/b;

    move-result-object p0

    iget-object p0, p0, Lee/b;->f:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/time/Duration;

    if-eqz p0, :cond_0

    invoke-static {v0, p0}, Lhi/a;->f1(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;Ljava/time/Duration;)V

    :cond_0
    return-void
.end method

.method public final B(F)V
    .locals 9

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    sget-object v1, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v1

    sub-float v2, p1, v0

    invoke-virtual {v1, v2}, Landroid/view/animation/LinearInterpolator;->getInterpolation(F)F

    move-result v1

    add-float/2addr v1, v0

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    const/4 v4, 0x0

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    sget-object v1, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v8

    move v3, p1

    invoke-virtual/range {v2 .. v8}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v1

    sget-object v2, Lse/p;->L:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v2, v1}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v1

    :goto_0
    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lk9/c;->n(FFF)F

    move-result v1

    iget-object p0, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    sub-float p1, v0, p1

    const v1, 0x3ecccccd    # 0.4f

    invoke-static {p1, v2, v1}, Lk9/c;->n(FFF)F

    move-result p1

    sget-object v1, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v1

    sget-object v2, Lse/p;->M:Landroid/view/animation/PathInterpolator;

    cmpl-float v3, p1, v0

    if-lez v3, :cond_1

    sub-float/2addr p1, v0

    invoke-interface {v1, p1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p1

    add-float/2addr p1, v0

    goto :goto_1

    :cond_1
    invoke-virtual {v2, p1}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result p1

    :goto_1
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setColorFilter(F)V

    return-void
.end method

.method public final C(F)V
    .locals 9

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    sub-float v3, p1, v0

    const/4 v4, 0x0

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    sget-object p1, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v8

    invoke-virtual/range {v2 .. v8}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p1

    sget-object v1, Lse/p;->K:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v1, p1}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result p1

    add-float/2addr p1, v0

    const v1, 0x3f83d70a    # 1.03f

    invoke-static {p1, v0, v1}, Lk9/c;->n(FFF)F

    move-result p1

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f75c28f    # 0.96f

    const/high16 v5, 0x3f800000    # 1.0f

    sget-object v6, Lse/p;->J:Landroid/view/animation/PathInterpolator;

    move v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p1

    :goto_0
    iget-object p0, p0, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setScrollScale(F)V

    return-void
.end method

.method public final E()Landroidx/lifecycle/Observer;
    .locals 0

    iget-object p0, p0, Lse/p;->I:Lse/o;

    return-object p0
.end method

.method public final F()Landroidx/lifecycle/Observer;
    .locals 0

    iget-object p0, p0, Lse/p;->H:Lse/o;

    return-object p0
.end method

.method public final H()V
    .locals 2

    invoke-super {p0}, Lse/j;->H()V

    iget-object v0, p0, Lse/j;->z:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lse/j;->y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->setAlpha(F)V

    iget-object p0, p0, Lse/j;->B:Landroid/widget/TextView;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method public final I()V
    .locals 3

    iget-object v0, p0, Lse/j;->C:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    instance-of v2, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    :cond_1
    if-eqz v1, :cond_3

    const v0, 0x800053

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const v0, 0x7f070ae5

    iget-object v2, p0, Lse/r;->i:Landroid/content/res/Resources;

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object p0, p0, Lse/j;->C:Landroid/view/View;

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final J()V
    .locals 2

    iget-object v0, p0, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    iget-object v1, p0, Lse/p;->I:Lse/o;

    iget-object p0, p0, Lse/j;->n:Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public final K(Landroid/widget/TextView;)V
    .locals 1

    iget-object p1, p0, Lse/j;->p:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    iget-object v0, p0, Lse/p;->H:Lse/o;

    iget-object p0, p0, Lse/j;->n:Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {p1, p0, v0}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public final q(F)V
    .locals 4

    invoke-virtual {p0, p1}, Lse/p;->C(F)V

    invoke-virtual {p0, p1}, Lse/p;->B(F)V

    sget-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getLINEAR_INTERPOLATOR()Landroid/view/animation/LinearInterpolator;

    move-result-object v0

    sget-object v1, Lse/p;->N:Landroid/view/animation/PathInterpolator;

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, p1, v2

    if-lez v3, :cond_0

    sub-float v1, p1, v2

    invoke-interface {v0, v1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v0

    add-float/2addr v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1, p1}, Landroid/view/animation/PathInterpolator;->getInterpolation(F)F

    move-result v0

    :goto_0
    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Lk9/c;->n(FFF)F

    move-result v0

    iget-object v1, p0, Lse/j;->y:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->setAlpha(F)V

    iget-object v0, p0, Lse/j;->B:Landroid/widget/TextView;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lse/p;->L(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_1
    invoke-virtual {p0, p1}, Lse/p;->A(F)V

    return-void
.end method

.method public final s()Lre/a;
    .locals 0

    iget-object p0, p0, Lse/p;->G:Lre/d;

    return-object p0
.end method
