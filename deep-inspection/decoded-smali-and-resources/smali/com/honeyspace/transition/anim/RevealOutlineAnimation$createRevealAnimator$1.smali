.class public final Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/anim/RevealOutlineAnimation;->createRevealAnimator(Landroid/view/View;ZF)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $elevation:F

.field final synthetic $revealView:Landroid/view/View;

.field private isClippedToOutline:Z

.field private oldOutlineProvider:Landroid/view/ViewOutlineProvider;

.field final synthetic this$0:Lcom/honeyspace/transition/anim/RevealOutlineAnimation;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/transition/anim/RevealOutlineAnimation;F)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->this$0:Lcom/honeyspace/transition/anim/RevealOutlineAnimation;

    iput p3, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$elevation:F

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->oldOutlineProvider:Landroid/view/ViewOutlineProvider;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->isClippedToOutline:Z

    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->this$0:Lcom/honeyspace/transition/anim/RevealOutlineAnimation;

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RevealOutlineAnimation;->shouldRemoveElevationDuringAnimation()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationZ(F)V

    :cond_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getClipToOutline()Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->isClippedToOutline:Z

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getOutlineProvider()Landroid/view/ViewOutlineProvider;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->oldOutlineProvider:Landroid/view/ViewOutlineProvider;

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    iget-object v0, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->this$0:Lcom/honeyspace/transition/anim/RevealOutlineAnimation;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->this$0:Lcom/honeyspace/transition/anim/RevealOutlineAnimation;

    invoke-virtual {p1}, Lcom/honeyspace/transition/anim/RevealOutlineAnimation;->shouldRemoveElevationDuringAnimation()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$revealView:Landroid/view/View;

    iget p0, p0, Lcom/honeyspace/transition/anim/RevealOutlineAnimation$createRevealAnimator$1;->$elevation:F

    neg-float p0, p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationZ(F)V

    :cond_0
    return-void
.end method
