.class public final Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/utils/MultiValueUpdateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "FloatProp"
.end annotation


# instance fields
.field private final delay:J

.field private final duration:J

.field private final end:F

.field private final interpolator:Landroid/view/animation/Interpolator;

.field private final startValue:F

.field final synthetic this$0:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

.field private value:F


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;FFJJLandroid/view/animation/Interpolator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFJJ",
            "Landroid/view/animation/Interpolator;",
            ")V"
        }
    .end annotation

    const-string v0, "i"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->this$0:Lcom/honeyspace/transition/utils/MultiValueUpdateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->startValue:F

    iput p2, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->value:F

    iput p3, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->end:F

    iput-wide p4, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->delay:J

    iput-wide p6, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->duration:J

    iput-object p8, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->interpolator:Landroid/view/animation/Interpolator;

    invoke-static {p1}, Lcom/honeyspace/transition/utils/MultiValueUpdateListener;->access$getAllProperties$p(Lcom/honeyspace/transition/utils/MultiValueUpdateListener;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final getDelay$transition_release()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->delay:J

    return-wide v0
.end method

.method public final getDuration$transition_release()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->duration:J

    return-wide v0
.end method

.method public final getEnd$transition_release()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->end:F

    return p0
.end method

.method public final getInterpolator$transition_release()Landroid/view/animation/Interpolator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->interpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method public final getStartValue()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->startValue:F

    return p0
.end method

.method public final getValue()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->value:F

    return p0
.end method

.method public final setValue(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/utils/MultiValueUpdateListener$FloatProp;->value:F

    return-void
.end method
