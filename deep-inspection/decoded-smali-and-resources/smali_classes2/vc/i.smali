.class public final Lvc/i;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneyScreen;


# instance fields
.field public final e:Lsf/e;

.field public final h:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

.field public honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Lcom/honeyspace/sdk/HoneySystemController;

.field public final j:Lcom/honeyspace/sdk/HoneySharedData;

.field public final k:Lsf/d;

.field public final l:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

.field public final m:Ljava/lang/String;

.field public final n:Landroidx/lifecycle/ViewModelLazy;

.field public o:Landroidx/appcompat/widget/f2;

.field public final p:I

.field public payHandler:Lcom/honeyspace/ui/common/SPayHandler;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public q:Lcom/honeyspace/sdk/HoneyState;

.field public r:I

.field public final s:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Loc/a;

    invoke-direct {v0}, Loc/a;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lsf/e;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;Lsf/d;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "suggestedAppsEnabledState"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemUiProxy"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemController"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "needLoadTask"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "styler"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lvc/i;->e:Lsf/e;

    iput-object p3, p0, Lvc/i;->h:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iput-object p4, p0, Lvc/i;->i:Lcom/honeyspace/sdk/HoneySystemController;

    iput-object p5, p0, Lvc/i;->j:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p6, p0, Lvc/i;->k:Lsf/d;

    iput-object p7, p0, Lvc/i;->l:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    const-string p2, "RecentscreenPot"

    iput-object p2, p0, Lvc/i;->m:Ljava/lang/String;

    new-instance v3, Lvc/h;

    invoke-direct {v3, p0}, Lvc/h;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v2, Lr9/l;

    const/16 p2, 0xf

    invoke-direct {v2, p0, p2}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance p2, Landroidx/lifecycle/ViewModelLazy;

    const-class p3, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    invoke-static {p3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v6}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lvc/i;->n:Landroidx/lifecycle/ViewModelLazy;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p2

    iput p2, p0, Lvc/i;->p:I

    sget-object p2, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    iput-object p2, p0, Lvc/i;->q:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lvc/i;->s:Z

    return-void
.end method

.method public static final a(Lvc/i;)V
    .locals 28

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->isLockToAppActive()Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_1

    iget-object v1, v0, Lvc/i;->e:Lsf/e;

    invoke-virtual {v1}, Lh8/p2;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->SUGGESTED_APPS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->hasChild(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v4, v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v7

    new-instance v9, Lcom/honeyspace/sdk/HoneyPositionData;

    move-object v8, v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const v12, 0x3f6d9168    # 0.928f

    const v13, 0x3ddd2f1b    # 0.108f

    const v14, 0x3d1374bc    # 0.036f

    const v15, 0x3f558106    # 0.834f

    const v16, 0x3d1374bc    # 0.036f

    const v17, 0x3d6978d5    # 0.057f

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const v26, 0xff03

    const/16 v27, 0x0

    invoke-direct/range {v9 .. v27}, Lcom/honeyspace/sdk/HoneyPositionData;-><init>(FFFFFFFFFFFFFFFFILkotlin/jvm/internal/f;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x7ff0

    const/16 v21, 0x0

    invoke-direct/range {v4 .. v21}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRefPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getPositionData()Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v4, v3}, Lvc/i;->layoutHoney(Ljava/lang/String;Ljava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;)V

    goto :goto_1

    :cond_1
    :goto_0
    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->SUGGESTED_APPS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getChild(Ljava/lang/String;)Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    if-eqz v1, :cond_2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v3, v2, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public final b(Landroid/widget/ImageButton;)V
    .locals 5

    new-instance v0, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f140389

    invoke-direct {v0, v1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    new-instance v1, Landroidx/appcompat/widget/f2;

    const v2, 0x800005

    invoke-direct {v1, v0, p1, v2}, Landroidx/appcompat/widget/f2;-><init>(Landroid/view/ContextThemeWrapper;Landroid/view/View;I)V

    iput-object v1, p0, Lvc/i;->o:Landroidx/appcompat/widget/f2;

    new-instance v1, Lj/k;

    invoke-direct {v1, v0}, Lj/k;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lvc/i;->o:Landroidx/appcompat/widget/f2;

    const/4 v2, 0x0

    const-string v3, "popupMenu"

    if-eqz v0, :cond_3

    iget-object v0, v0, Landroidx/appcompat/widget/f2;->a:Lk/l;

    const v4, 0x7f0f0005

    invoke-virtual {v1, v4, v0}, Lj/k;->inflate(ILandroid/view/Menu;)V

    iget-boolean v0, p0, Lvc/i;->s:Z

    const v1, 0x7f0706cd

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    iget-object v4, p0, Lvc/i;->o:Landroidx/appcompat/widget/f2;

    if-eqz v4, :cond_2

    invoke-virtual {v4, v0, v1}, Landroidx/appcompat/widget/f2;->c(II)V

    iget-object v0, p0, Lvc/i;->o:Landroidx/appcompat/widget/f2;

    if-eqz v0, :cond_1

    new-instance v1, Ln0/f;

    const/16 v2, 0x8

    invoke-direct {v1, v2, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object v1, v0, Landroidx/appcompat/widget/f2;->d:Landroidx/appcompat/widget/e2;

    new-instance p0, Lb1/a;

    invoke-direct {p0, p1}, Lb1/a;-><init>(Landroid/widget/ImageButton;)V

    iput-object p0, v0, Landroidx/appcompat/widget/f2;->e:Landroidx/appcompat/widget/d2;

    return-void

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;
    .locals 0

    iget-object p0, p0, Lvc/i;->n:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    return-object p0
.end method

.method public final cancelState()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->cancelState(Lcom/honeyspace/sdk/HoneyScreen;)V

    return-void
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;ZFZLum/f;)V
    .locals 8

    const-string p3, "honeyState"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "changeState : "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p3, Lcom/honeyspace/sdk/RecentScreen$Transition;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Transition;

    invoke-static {p1, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    const/4 v0, 0x1

    if-eqz p3, :cond_0

    const-string p3, "recent screenAlphaWhileGesture, alpha 0"

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p3

    iget-object p3, p3, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->t:Landroidx/lifecycle/MutableLiveData;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    sget-object p3, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    invoke-static {p1, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    move p3, v0

    goto :goto_0

    :cond_1
    sget-object p3, Lcom/honeyspace/sdk/RecentScreen$NormalLand;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$NormalLand;

    invoke-static {p1, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    :goto_0
    if-eqz p3, :cond_2

    const-string p3, "recent screenAlphaWhileGesture, alpah 1"

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p3

    iget-object p3, p3, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->t:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p3, p4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getBackgroundManager()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v1

    iget v2, p0, Lvc/i;->p:I

    const/4 v4, 0x0

    iget-object p3, p0, Lvc/i;->k:Lsf/d;

    invoke-virtual {p3}, Lh8/p2;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-nez p3, :cond_3

    iget-object p3, p0, Lvc/i;->q:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {p3, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    move v5, v0

    const/4 v6, 0x4

    const/4 v7, 0x0

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/sdk/BackgroundManager$DefaultImpls;->updateProperties$default(Lcom/honeyspace/sdk/BackgroundManager;ILcom/honeyspace/sdk/HoneyBackground;ZZILjava/lang/Object;)V

    if-eqz p2, :cond_4

    const/4 p2, 0x2

    new-array p2, p2, [F

    fill-array-data p2, :array_0

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    const-wide/16 p3, 0x15e

    invoke-virtual {p2, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p3, Lcom/honeyspace/transition/anim/d;

    const/4 p4, 0x3

    invoke-direct {p3, p5, p0, p4, p1}, Lcom/honeyspace/transition/anim/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p3, Lr8/j;

    const/4 p4, 0x6

    invoke-direct {p3, p4, p0, p1}, Lr8/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, p3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_3

    :cond_4
    if-eqz p5, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const-string p3, "context.getHomeContext().resources"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p5, p2, p1, p4}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iput-object p1, p0, Lvc/i;->q:Lcom/honeyspace/sdk/HoneyState;

    :goto_3
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final checkAndUpdateBackgroundEffect(Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->checkAndUpdateBackgroundEffect(Lcom/honeyspace/sdk/HoneyScreen;Z)V

    return-void
.end method

.method public final configurationChanged(Landroid/content/res/Configuration;IZ)V
    .locals 2

    const-string p2, "config"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "configurationChanged()"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->d(Landroid/content/Context;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->e(Landroid/content/Context;)V

    iget-object p1, p0, Lvc/i;->k:Lsf/d;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, p2}, Lh8/p2;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->A:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->M:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, p2

    :goto_0
    const-string p3, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {p1, p3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setRootView(Landroid/view/View;)V

    iget-object p2, p0, Lvc/i;->l:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p2, p3, v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final createView()Landroid/view/View;
    .locals 13

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createView itemId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d014a

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lsc/j;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setRootView(Landroid/view/View;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsc/j;->c(Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;)V

    invoke-virtual {v0, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v1, v0, Lsc/j;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object v4

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    new-instance v6, Li1/a;

    const/16 v7, 0x16

    invoke-direct {v6, v7, p0, v0}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "scope"

    invoke-static {v5, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->p:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-virtual {v4, v5, v6}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->collectTaskChangerOption(Lkotlinx/coroutines/CoroutineScope;Lum/a;)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lvc/e;

    invoke-direct {v10, p0, v0, v2}, Lvc/e;-><init>(Lvc/i;Lsc/j;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->c()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    iget-object v4, v0, Lsc/j;->m:Lsc/o;

    iget-object v4, v4, Lsc/o;->e:Landroid/widget/FrameLayout;

    new-instance v6, Lvc/a;

    invoke-direct {v6, p0, v3}, Lvc/a;-><init>(Lvc/i;I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, v0, Lsc/j;->j:Lsc/h;

    iget-object v6, v4, Lsc/h;->e:Landroid/widget/ImageButton;

    const-string v7, "moreContainerTablet.moreIcon"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lvc/i;->b(Landroid/widget/ImageButton;)V

    new-instance v6, Lvc/a;

    invoke-direct {v6, p0, v5}, Lvc/a;-><init>(Lvc/i;I)V

    iget-object v4, v4, Lsc/h;->h:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lsc/j;->l:Lsc/l;

    iget-object v4, v4, Lsc/l;->e:Landroid/widget/FrameLayout;

    new-instance v6, Lvc/a;

    const/4 v7, 0x2

    invoke-direct {v6, p0, v7}, Lvc/a;-><init>(Lvc/i;I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, v0, Lsc/j;->i:Lsc/e;

    iget-object v6, v4, Lsc/e;->e:Landroid/widget/ImageButton;

    const-string v7, "moreContainer.moreIcon"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lvc/i;->b(Landroid/widget/ImageButton;)V

    new-instance v6, Lvc/a;

    const/4 v7, 0x3

    invoke-direct {v6, p0, v7}, Lvc/a;-><init>(Lvc/i;I)V

    iget-object v4, v4, Lsc/e;->h:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    iget-object v4, v0, Lsc/j;->h:Lsc/c;

    iget-object v6, v4, Lsc/c;->i:Landroid/widget/LinearLayout;

    new-instance v7, Lvc/a;

    const/4 v8, 0x4

    invoke-direct {v7, p0, v8}, Lvc/a;-><init>(Lvc/i;I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroidx/appcompat/widget/x1;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    new-instance v8, Lvc/d;

    invoke-direct {v8, p0, v5}, Lvc/d;-><init>(Lvc/i;I)V

    invoke-direct {v6, v7, v8}, Landroidx/appcompat/widget/x1;-><init>(Landroid/content/Context;Lvc/d;)V

    iget-object v5, v4, Lsc/c;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const-string v5, "handOffContainer.appLabel"

    iget-object v6, v4, Lsc/c;->e:Landroid/widget/TextView;

    invoke-static {v6, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Lk9/c;->O0(Landroid/widget/TextView;)V

    const-string v5, "handOffContainer.senderName"

    iget-object v6, v4, Lsc/c;->m:Landroid/widget/TextView;

    invoke-static {v6, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Lk9/c;->O0(Landroid/widget/TextView;)V

    const-string v5, "handOffContainer.openButton"

    iget-object v4, v4, Lsc/c;->l:Landroid/widget/TextView;

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lk9/c;->O0(Landroid/widget/TextView;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->A:Landroidx/lifecycle/MutableLiveData;

    new-instance v5, La2/c;

    const/16 v6, 0x17

    invoke-direct {v5, v6, v0, p0}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Lcom/honeyspace/ui/common/d;

    const/4 v7, 0x7

    invoke-direct {v6, v7, v5}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v4, p0, v6}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    iget-object v4, v0, Lsc/j;->e:Lsc/a;

    iget-object v5, v4, Lsc/a;->i:Landroid/widget/LinearLayout;

    new-instance v6, Lvc/a;

    const/4 v8, 0x5

    invoke-direct {v6, p0, v8}, Lvc/a;-><init>(Lvc/i;I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lvc/a;

    const/4 v6, 0x6

    invoke-direct {v5, p0, v6}, Lvc/a;-><init>(Lvc/i;I)V

    iget-object v6, v4, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lvc/a;

    invoke-direct {v5, p0, v7}, Lvc/a;-><init>(Lvc/i;I)V

    iget-object v4, v4, Lsc/a;->j:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, p0, Lvc/i;->j:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v5, "OpenRecents"

    invoke-static {v4, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v5

    if-eqz v5, :cond_1

    new-instance v6, Lvc/b;

    invoke-direct {v6, p0, v2}, Lvc/b;-><init>(Lvc/i;Lkotlin/coroutines/Continuation;)V

    invoke-static {v5, v6}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    const-string v5, "CloseRecents"

    invoke-static {v4, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    if-eqz v4, :cond_2

    new-instance v5, Lvc/c;

    invoke-direct {v5, p0, v2}, Lvc/c;-><init>(Lvc/i;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v2, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_2
    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->M:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Lvc/d;

    invoke-direct {v2, p0, v3}, Lvc/d;-><init>(Lvc/i;I)V

    new-instance v3, Lcom/honeyspace/ui/common/d;

    const/16 v4, 0x8

    invoke-direct {v3, v4, v2}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v1, p0, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    const-string v0, "root"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final d()V
    .locals 3

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "showFgsManagerDialog(): fgsNum = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ltf/d;

    invoke-direct {v1, v0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v0, Ltf/a;

    invoke-direct {v0}, Ltf/a;-><init>()V

    const-string v2, "Select FGS"

    iput-object v2, v0, Ltf/a;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    iget-object p0, p0, Lvc/i;->h:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->showFgsManagerDialog()V

    return-void
.end method

.method public final e()V
    .locals 2

    iget-object v0, p0, Lvc/i;->o:Landroidx/appcompat/widget/f2;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/appcompat/widget/f2;->d()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "More options"

    new-instance v1, Ltf/d;

    invoke-direct {v1, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    iput-object v0, p0, Ltf/a;->a:Ljava/lang/String;

    invoke-static {v1, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    return-void

    :cond_0
    const-string p0, "popupMenu"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final f()V
    .locals 13

    sget-object v0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultHome(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v3, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v2, v4}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    invoke-virtual {v3, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v0

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "android.intent.category.HOME"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const/high16 v4, 0x10000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v3

    const-string v4, "Intent(Intent.ACTION_MAI\u2026t.FLAG_ACTIVITY_NEW_TASK)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "extra_enter_search_screen"

    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v3

    const-string v4, "createHomeIntent().putEx\u2026NTER_SEARCH_SCREEN, true)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setIntent(Landroid/content/Intent;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->RECENTS_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    invoke-virtual {v0, v3}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v0

    iget-object v3, p0, Lvc/i;->i:Lcom/honeyspace/sdk/HoneySystemController;

    invoke-interface {v3, v0}, Lcom/honeyspace/sdk/HoneySystemController;->startCloseRecents(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "com.sec.android.app.launcher.search.SearchActivity"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const v3, 0x10008000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    const-string v3, "Intent()\n               \u2026t.FLAG_ACTIVITY_NEW_TASK)"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {v0, v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ltf/d;

    invoke-direct {v0, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    const-string v3, "Select search"

    iput-object v3, p0, Ltf/a;->a:Ljava/lang/String;

    invoke-static {v0, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    sget-object v4, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    const-string v5, "FD_1002"

    const-string v6, "FD_101"

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    new-array p0, v2, [Lmm/f;

    new-instance v0, Lmm/f;

    const-string v2, "det"

    const-string v3, "RECENTS"

    invoke-direct {v0, v2, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v0, p0, v1

    invoke-static {p0}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v10

    const/16 v11, 0xc

    const/4 v12, 0x0

    invoke-static/range {v4 .. v12}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final g(Z)V
    .locals 5

    const-string v0, "startHome"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->isLockToAppActive()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0, v1}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v2, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    invoke-virtual {v2, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v0

    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.intent.action.MAIN"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "android.intent.category.HOME"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/high16 v4, 0x10000000

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v2

    const-string v4, "Intent(Intent.ACTION_MAI\u2026t.FLAG_ACTIVITY_NEW_TASK)"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "extra_close_all_open_views"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "createHomeIntent()\n     \u2026SE_ALL_OPEN_VIEWS, false)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setIntent(Landroid/content/Intent;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->RECENTS_CLOSE:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    invoke-virtual {v0, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v0

    xor-int/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setNeedContentsAnimation(Z)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object p1

    iget-object p0, p0, Lvc/i;->i:Lcom/honeyspace/sdk/HoneySystemController;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneySystemController;->startCloseRecents(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V

    :cond_1
    return-void
.end method

.method public final getContextHash()I
    .locals 0

    iget p0, p0, Lvc/i;->p:I

    return p0
.end method

.method public final getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lvc/i;->q:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public final getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lvc/i;->q:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public final getName()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 0

    sget-object p0, Lcom/honeyspace/sdk/RecentScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/RecentScreen$Normal;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/RecentScreen;->getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lvc/i;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final hide()V
    .locals 1

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->T:Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final isStandAlone()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final layoutHoney(Ljava/lang/String;Ljava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;)V
    .locals 7

    const-string v0, "type"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "positionData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "layoutHoney() honeyGroup="

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "apply() honey="

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p4, " view="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p4, -0x1

    invoke-direct {p3, p4, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object p1

    sget-object p4, Lcom/honeyspace/sdk/HoneyType;->TASKLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final onActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onActivityResult(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/ActivityResultInfo;)V

    return-void
.end method

.method public final onCancelScreenAnimation()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onCancelScreenAnimation(Lcom/honeyspace/sdk/HoneyScreen;)V

    return-void
.end method

.method public final onPlayStarted(Lcom/honeyspace/sdk/HoneyState;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onPlayStarted(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;J)V

    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onSaveInstanceState(Lcom/honeyspace/sdk/HoneyScreen;Landroid/os/Bundle;)V

    return-void
.end method

.method public final onShown()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->onShown(Lcom/honeyspace/sdk/HoneyScreen;)V

    return-void
.end method

.method public final onUpdateWindowBounds()V
    .locals 4

    const-string v0, "onUpdateWindowBounds"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lvc/i;->l:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->d(Landroid/content/Context;)V

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onUpdateWindowBounds()V

    return-void
.end method

.method public final onViewCreated()V
    .locals 11

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    iget-object v1, p0, Lvc/i;->q:Lcom/honeyspace/sdk/HoneyState;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/honeyspace/sdk/transition/ContentsAnimation$DefaultImpls;->updateBackground$default(Lcom/honeyspace/sdk/transition/ContentsAnimation;Lcom/honeyspace/sdk/HoneyState;ZILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v0

    const-string v1, "context.getSystemService\u2026ystemBars()\n            )"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lvc/g;

    invoke-direct {v8, p0, v4}, Lvc/g;-><init>(Lvc/i;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lvc/f;

    invoke-direct {v1, p0, v4}, Lvc/f;-><init>(Lvc/i;Lkotlin/coroutines/Continuation;)V

    iget-object v2, p0, Lvc/i;->e:Lsf/e;

    invoke-static {v2, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/honeypots/recentscreen/presentation/RecentscreenPot$onViewCreated$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/honeypots/recentscreen/presentation/RecentscreenPot$onViewCreated$2;-><init>(Lvc/i;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->observeUiLifecycle(Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V

    return-void
.end method

.method public final play(Lcom/honeyspace/sdk/HoneyState;FZZLum/g;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->play(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;FZZLum/g;)V

    return-void
.end method

.method public final playContentAnimator(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZ)V
    .locals 4

    const-string p3, "type"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p1

    instance-of p3, p1, Landroid/view/ViewGroup;

    const/4 p4, 0x0

    if-eqz p3, :cond_0

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object p1, p4

    :goto_0
    if-eqz p1, :cond_5

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    move-object p4, p1

    check-cast p4, Landroid/view/ViewGroup;

    :cond_1
    if-eqz p4, :cond_5

    invoke-virtual {p4, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_5

    instance-of p4, p1, Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v0, 0x40000000    # 2.0f

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup"

    if-eqz p4, :cond_3

    move-object p4, p1

    check-cast p4, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroidx/recyclerview/widget/x1;->i()Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    move p3, v3

    :cond_2
    if-eqz p3, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    neg-int p0, p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    mul-float/2addr p0, p2

    invoke-virtual {p4, p0}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_2

    :cond_3
    iget-boolean p3, p0, Lvc/i;->s:Z

    if-eqz p3, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    neg-int p0, p0

    :goto_1
    int-to-float p0, p0

    mul-float/2addr p0, v0

    mul-float/2addr p0, p2

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    :cond_5
    :goto_2
    return-void
.end method

.method public final preHide()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->preHide(Lcom/honeyspace/sdk/HoneyScreen;)V

    return-void
.end method

.method public final preShown(Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->preShown(Lcom/honeyspace/sdk/HoneyScreen;Z)V

    return-void
.end method

.method public final setCurrentHoneyState(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lvc/i;->q:Lcom/honeyspace/sdk/HoneyState;

    return-void
.end method

.method public final setStandAlone()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setStandAlone(Z)V

    return-void
.end method

.method public final show(Lcom/honeyspace/sdk/HoneyState;ZLum/f;)V
    .locals 0

    const-string p2, "honeyState"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->T:Landroidx/lifecycle/MutableLiveData;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method
