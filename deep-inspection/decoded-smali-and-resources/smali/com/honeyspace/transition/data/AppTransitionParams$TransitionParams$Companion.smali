.class public final Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getACCEL_1_5()Landroid/view/animation/Interpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getACCEL_1_5$cp()Landroid/view/animation/Interpolator;

    move-result-object p0

    return-object p0
.end method

.method public final getACCEL_4()Landroid/view/animation/Interpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getACCEL_4$cp()Landroid/view/animation/Interpolator;

    move-result-object p0

    return-object p0
.end method

.method public final getDelayMap()Landroid/util/SparseIntArray;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getDelayMap$cp()Landroid/util/SparseIntArray;

    move-result-object p0

    return-object p0
.end method

.method public final getDurationMap()Landroid/util/SparseIntArray;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getDurationMap$cp()Landroid/util/SparseIntArray;

    move-result-object p0

    return-object p0
.end method

.method public final getEXAGGERATED_EASE()Landroid/view/animation/PathInterpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getEXAGGERATED_EASE$delegate$cp()Lmm/d;

    move-result-object p0

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/animation/PathInterpolator;

    return-object p0
.end method

.method public final getFromMap()Landroid/util/SparseArray;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getFromMap$cp()Landroid/util/SparseArray;

    move-result-object p0

    return-object p0
.end method

.method public final getInterpolatorMap()Landroid/util/SparseArray;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Landroid/view/animation/Interpolator;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getInterpolatorMap$cp()Landroid/util/SparseArray;

    move-result-object p0

    return-object p0
.end method

.method public final getLINEAR()Landroid/view/animation/Interpolator;
    .locals 0

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getLINEAR$cp()Landroid/view/animation/Interpolator;

    move-result-object p0

    return-object p0
.end method

.method public final getToMap()Landroid/util/SparseArray;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->access$getToMap$cp()Landroid/util/SparseArray;

    move-result-object p0

    return-object p0
.end method
