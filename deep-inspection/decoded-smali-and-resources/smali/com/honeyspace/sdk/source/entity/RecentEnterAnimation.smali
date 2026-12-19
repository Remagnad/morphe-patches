.class public final Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

.field private final recentEnterAnimator:Landroid/animation/Animator;


# direct methods
.method public constructor <init>(Landroid/animation/Animator;Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    const-string v0, "recentEnterAnimator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimator:Landroid/animation/Animator;

    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;Landroid/animation/Animator;Landroid/animation/Animator$AnimatorListener;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimator:Landroid/animation/Animator;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->copy(Landroid/animation/Animator;Landroid/animation/Animator$AnimatorListener;)Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/animation/Animator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimator:Landroid/animation/Animator;

    return-object p0
.end method

.method public final component2()Landroid/animation/Animator$AnimatorListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

    return-object p0
.end method

.method public final copy(Landroid/animation/Animator;Landroid/animation/Animator$AnimatorListener;)Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;
    .locals 0

    const-string p0, "recentEnterAnimator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;-><init>(Landroid/animation/Animator;Landroid/animation/Animator$AnimatorListener;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimator:Landroid/animation/Animator;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimator:Landroid/animation/Animator;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getRecentEnterAnimationEndListener()Landroid/animation/Animator$AnimatorListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

    return-object p0
.end method

.method public final getRecentEnterAnimator()Landroid/animation/Animator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimator:Landroid/animation/Animator;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_0
    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimator:Landroid/animation/Animator;

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->recentEnterAnimationEndListener:Landroid/animation/Animator$AnimatorListener;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RecentEnterAnimation(recentEnterAnimator="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", recentEnterAnimationEndListener="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
