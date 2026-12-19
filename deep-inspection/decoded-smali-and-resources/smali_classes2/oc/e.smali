.class public final Loc/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final g:J

.field public static final h:Landroid/view/animation/LinearInterpolator;

.field public static final i:Landroid/view/animation/PathInterpolator;

.field public static final j:Landroid/view/animation/PathInterpolator;


# instance fields
.field public final a:Landroid/view/View;

.field public final b:[I

.field public final c:[I

.field public final d:Lkotlinx/coroutines/CoroutineScope;

.field public e:Loc/k;

.field public final f:Loc/f;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x64

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0xc8

    :goto_0
    sput-wide v0, Loc/e;->g:J

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Loc/e;->h:Landroid/view/animation/LinearInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ea8f5c3    # 0.33f

    const v2, 0x3f2b851f    # 0.67f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v3, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Loc/e;->i:Landroid/view/animation/PathInterpolator;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Loc/e;->j:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;[I[ILkotlinx/coroutines/CoroutineScope;Loc/k;Loc/f;)V
    .locals 1

    const-string v0, "buttonPos"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "buttonSize"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loc/e;->a:Landroid/view/View;

    iput-object p2, p0, Loc/e;->b:[I

    iput-object p3, p0, Loc/e;->c:[I

    iput-object p4, p0, Loc/e;->d:Lkotlinx/coroutines/CoroutineScope;

    iput-object p5, p0, Loc/e;->e:Loc/k;

    iput-object p6, p0, Loc/e;->f:Loc/f;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Loc/e;->f:Loc/f;

    invoke-interface {v2}, Loc/f;->a()V

    iget-object v2, v0, Loc/e;->b:[I

    const/4 v3, 0x0

    aget v4, v2, v3

    iget-object v5, v0, Loc/e;->c:[I

    aget v6, v5, v3

    const/4 v7, 0x2

    div-int/2addr v6, v7

    add-int/2addr v6, v4

    int-to-float v4, v6

    iget-object v6, v0, Loc/e;->a:Landroid/view/View;

    invoke-virtual {v6, v4}, Landroid/view/View;->setPivotX(F)V

    const/4 v4, 0x1

    aget v2, v2, v4

    aget v5, v5, v4

    div-int/2addr v5, v7

    add-int/2addr v5, v2

    int-to-float v2, v5

    invoke-virtual {v6, v2}, Landroid/view/View;->setPivotY(F)V

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v1, :cond_0

    sget-wide v9, Loc/e;->g:J

    move-wide v10, v9

    move v9, v8

    goto :goto_0

    :cond_0
    const-wide/16 v9, 0x0

    move-wide v10, v9

    move v9, v5

    move v5, v8

    move v8, v2

    move v2, v5

    :goto_0
    sget-object v12, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v13, v7, [F

    aput v5, v13, v3

    aput v9, v13, v4

    invoke-static {v6, v12, v13}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v5

    if-eqz v1, :cond_1

    const-wide/16 v14, 0xfa

    goto :goto_1

    :cond_1
    const-wide/16 v14, 0xc8

    :goto_1
    invoke-virtual {v5, v14, v15}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object v9, Loc/e;->i:Landroid/view/animation/PathInterpolator;

    if-eqz v1, :cond_2

    sget-object v14, Loc/e;->h:Landroid/view/animation/LinearInterpolator;

    goto :goto_2

    :cond_2
    move-object v14, v9

    :goto_2
    invoke-virtual {v5, v14}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    sget-object v14, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    invoke-virtual {v14}, Landroid/util/Property;->getName()Ljava/lang/String;

    move-result-object v14

    new-array v15, v7, [F

    aput v2, v15, v3

    aput v8, v15, v4

    invoke-static {v6, v14, v15}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v14

    sget-object v15, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-virtual {v15}, Landroid/util/Property;->getName()Ljava/lang/String;

    move-result-object v15

    new-array v12, v7, [F

    aput v2, v12, v3

    aput v8, v12, v4

    invoke-static {v6, v15, v12}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    new-instance v6, Leb/k1;

    invoke-direct {v6, v1, v4, v0}, Leb/k1;-><init>(ZILjava/lang/Object;)V

    invoke-virtual {v2, v6}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v6, Landroid/animation/AnimatorSet;

    invoke-direct {v6}, Landroid/animation/AnimatorSet;-><init>()V

    new-array v8, v7, [Landroid/animation/Animator;

    aput-object v14, v8, v3

    aput-object v2, v8, v4

    invoke-virtual {v6, v8}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    if-eqz v1, :cond_3

    const-wide/16 v12, 0x1c2

    goto :goto_3

    :cond_3
    const-wide/16 v12, 0xc8

    :goto_3
    invoke-virtual {v6, v12, v13}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    if-eqz v1, :cond_4

    sget-object v9, Loc/e;->j:Landroid/view/animation/PathInterpolator;

    :cond_4
    invoke-virtual {v6, v9}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-virtual {v2, v10, v11}, Landroid/animation/AnimatorSet;->setStartDelay(J)V

    new-array v7, v7, [Landroid/animation/Animator;

    aput-object v5, v7, v3

    aput-object v6, v7, v4

    invoke-virtual {v2, v7}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    new-instance v3, Loc/d;

    invoke-direct {v3, v0, v1}, Loc/d;-><init>(Loc/e;Z)V

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method
