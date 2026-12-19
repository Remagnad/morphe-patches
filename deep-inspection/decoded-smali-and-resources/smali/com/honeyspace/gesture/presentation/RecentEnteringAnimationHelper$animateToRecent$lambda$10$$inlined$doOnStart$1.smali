.class public final Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnStart$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->animateToRecent(Lum/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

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
    .locals 3

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->access$getHideLeash$p(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper$animateToRecent$lambda$10$$inlined$doOnStart$1;->this$0:Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;->access$getLeashUpdateCallback$p(Lcom/honeyspace/gesture/presentation/RecentEnteringAnimationHelper;)Lum/g;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, v0, p1, v1, v2}, Lum/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
