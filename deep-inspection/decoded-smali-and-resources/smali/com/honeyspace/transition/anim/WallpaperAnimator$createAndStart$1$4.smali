.class final Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/anim/WallpaperAnimator;->createAndStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $bounds:Landroid/graphics/Rect;

.field final synthetic this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    iput-object p2, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;->$bounds:Landroid/graphics/Rect;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/animation/Animator;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;->invoke(Landroid/animation/Animator;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    const-string v0, "wallpaper animation pause"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;->this$0:Lcom/honeyspace/transition/anim/WallpaperAnimator;

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;->$bounds:Landroid/graphics/Rect;

    invoke-static {p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->access$getCurrentValue$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;)F

    move-result v0

    invoke-static {p1, p0, v0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->access$calculateCurrentRectF(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;F)Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->setCurrentRectF(Landroid/graphics/RectF;)V

    return-void
.end method
