.class final Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/IconView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BounceAnimatorListener"
.end annotation


# instance fields
.field private isLabelHided:Z

.field private listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

.field private needToResetTranslation:Z

.field private textFade:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private translationReset:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# direct methods
.method public constructor <init>(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/AnimatorListenerAdapter;Lum/c;Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/animation/ValueAnimator$AnimatorUpdateListener;",
            "Landroid/animation/AnimatorListenerAdapter;",
            "Lum/c;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    .line 5
    iput-object p4, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/AnimatorListenerAdapter;Lum/c;Lum/a;ILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_1

    move-object p2, v0

    .line 6
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;-><init>(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/AnimatorListenerAdapter;Lum/c;Lum/a;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/AnimatorListenerAdapter;Lum/c;Lum/a;ILjava/lang/Object;)Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->copy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/AnimatorListenerAdapter;Lum/c;Lum/a;)Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final add()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener$add$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener$add$1;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getBounceAnimator$cp()Landroid/animation/ValueAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getBounceAnimator$cp()Landroid/animation/ValueAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->isLabelHided:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    if-eqz v0, :cond_0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->needToResetTranslation:Z

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final component1()Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    return-object p0
.end method

.method public final component2()Landroid/animation/AnimatorListenerAdapter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    return-object p0
.end method

.method public final component3()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    return-object p0
.end method

.method public final component4()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    return-object p0
.end method

.method public final copy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/AnimatorListenerAdapter;Lum/c;Lum/a;)Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/animation/ValueAnimator$AnimatorUpdateListener;",
            "Landroid/animation/AnimatorListenerAdapter;",
            "Lum/c;",
            "Lum/a;",
            ")",
            "Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;"
        }
    .end annotation

    new-instance p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;-><init>(Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/AnimatorListenerAdapter;Lum/c;Lum/a;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    iget-object v3, p1, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    iget-object v3, p1, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    iget-object v3, p1, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    iget-object p1, p1, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getListenerAdapter()Landroid/animation/AnimatorListenerAdapter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    return-object p0
.end method

.method public final getNeedToResetTranslation()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->needToResetTranslation:Z

    return p0
.end method

.method public final getTextFade()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    return-object p0
.end method

.method public final getTranslationReset()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    return-object p0
.end method

.method public final getUpdateListener()Landroid/animation/ValueAnimator$AnimatorUpdateListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    if-nez v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    if-nez p0, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    return v0
.end method

.method public final isLabelHided()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->isLabelHided:Z

    return p0
.end method

.method public final remove()V
    .locals 3

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getBounceAnimator$cp()Landroid/animation/ValueAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->removeUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getBounceAnimator$cp()Landroid/animation/ValueAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getBounceAnimator$cp()Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/Animator;->getListeners()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getBounceAnimator$cp()Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/Animator;->getListeners()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getBounceAnimator$cp()Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->isLabelHided:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->isLabelHided:Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    if-eqz v0, :cond_2

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->needToResetTranslation:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_3
    iput-boolean v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->needToResetTranslation:Z

    return-void
.end method

.method public final setLabelHided(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->isLabelHided:Z

    return-void
.end method

.method public final setListenerAdapter(Landroid/animation/AnimatorListenerAdapter;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    return-void
.end method

.method public final setNeedToResetTranslation(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->needToResetTranslation:Z

    return-void
.end method

.method public final setTextFade(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    return-void
.end method

.method public final setTranslationReset(Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    return-void
.end method

.method public final setUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->updateListener:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->listenerAdapter:Landroid/animation/AnimatorListenerAdapter;

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->textFade:Lum/c;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$BounceAnimatorListener;->translationReset:Lum/a;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BounceAnimatorListener(updateListener="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", listenerAdapter="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", textFade="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", translationReset="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
