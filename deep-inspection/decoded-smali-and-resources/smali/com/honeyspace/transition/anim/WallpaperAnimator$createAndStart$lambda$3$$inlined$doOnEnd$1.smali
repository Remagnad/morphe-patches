.class public final Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/anim/WallpaperAnimator;->createAndStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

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
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->access$setRunningAnim$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/animation/ValueAnimator;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-static {p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->access$completeScale(Lcom/honeyspace/transition/anim/WallpaperAnimator;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-static {p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->access$destroyWallpaperSurface(Lcom/honeyspace/transition/anim/WallpaperAnimator;)V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const-string p1, "wallpaper animation end"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
