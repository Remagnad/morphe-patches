.class public final Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnStart$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/anim/ContentsAnimator;->create(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $this_apply$inlined:Landroid/animation/ValueAnimator;

.field final synthetic this$0:Lcom/honeyspace/transition/anim/ContentsAnimator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/anim/ContentsAnimator;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/transition/anim/ContentsAnimator;

    iput-object p2, p0, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnStart$1;->$this_apply$inlined:Landroid/animation/ValueAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/transition/anim/ContentsAnimator;

    iget-object v0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnStart$1;->$this_apply$inlined:Landroid/animation/ValueAnimator;

    invoke-static {p1, v0}, Lcom/honeyspace/transition/anim/ContentsAnimator;->access$setRunningAnim$p(Lcom/honeyspace/transition/anim/ContentsAnimator;Landroid/animation/ValueAnimator;)V

    iget-object p0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/transition/anim/ContentsAnimator;

    const-string p1, "ContentsAnimator start"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
