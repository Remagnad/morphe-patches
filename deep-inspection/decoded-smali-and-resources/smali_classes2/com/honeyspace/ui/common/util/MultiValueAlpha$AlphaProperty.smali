.class public final Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/MultiValueAlpha;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AlphaProperty"
.end annotation


# instance fields
.field private consumer:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final myMask:I

.field private others:F

.field private prevValue:F

.field final synthetic this$0:Lcom/honeyspace/ui/common/util/MultiValueAlpha;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/util/MultiValueAlpha;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->this$0:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->myMask:I

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->prevValue:F

    iput p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->others:F

    return-void
.end method

.method private final updateVisibility(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p0

    const v0, 0x3c23d70a    # 0.01f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    const/4 v1, 0x4

    if-eq p0, v1, :cond_0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result p0

    cmpl-float p0, p0, v0

    if-lez p0, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_2

    instance-of p0, p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getDescendantFocusability()I

    move-result p0

    const/high16 v1, 0x60000

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public final animateToValue(F)Landroid/animation/Animator;
    .locals 4

    sget-object v0, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->Companion:Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$Companion;->getVALUE()Landroid/util/FloatProperty;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [F

    const/4 v3, 0x0

    aput p1, v2, v3

    invoke-static {p0, v0, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/animation/ObjectAnimator;->setAutoCancel(Z)V

    return-object p0
.end method

.method public final getValue()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->prevValue:F

    return p0
.end method

.method public final setConsumer(Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->consumer:Ljava/util/function/Consumer;

    if-eqz p1, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->prevValue:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setValue(F)V
    .locals 5

    iget v0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->prevValue:F

    cmpg-float v0, v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->this$0:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    invoke-static {v0}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->access$getValidMask$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)I

    move-result v0

    iget v2, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->myMask:I

    and-int/2addr v0, v2

    if-nez v0, :cond_3

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->others:F

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->this$0:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    invoke-static {v0}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->access$getProperties$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)[Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    move-result-object v0

    array-length v2, v0

    :goto_1
    if-ge v1, v2, :cond_3

    aget-object v3, v0, v1

    if-eq v3, p0, :cond_2

    iget v4, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->others:F

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v3, v3, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->prevValue:F

    mul-float/2addr v4, v3

    iput v4, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->others:F

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->this$0:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    iget v1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->myMask:I

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->access$setValidMask$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;I)V

    iput p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->prevValue:F

    iget v0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->others:F

    mul-float/2addr v0, p1

    iget-object p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->this$0:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    invoke-static {p1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->access$getMView$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->this$0:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    invoke-static {p1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->access$getUpdateVisibility$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->this$0:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    invoke-static {p1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->access$getMView$p(Lcom/honeyspace/ui/common/util/MultiValueAlpha;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->updateVisibility(Landroid/view/View;)V

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->consumer:Ljava/util/function/Consumer;

    if-eqz p1, :cond_5

    iget p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->prevValue:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->prevValue:F

    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
