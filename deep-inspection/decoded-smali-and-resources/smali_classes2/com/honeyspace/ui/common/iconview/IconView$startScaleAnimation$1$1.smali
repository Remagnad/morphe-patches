.class public final Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/IconView;->startScaleAnimation(Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;JLum/a;[F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $endCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field final synthetic $scales:[F

.field final synthetic $target:Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(Lum/a;Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;[FLcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            "Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;",
            "[F",
            "Lcom/honeyspace/ui/common/iconview/IconView;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->$endCallback:Lum/a;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->$target:Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->$scales:[F

    iput-object p4, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->$endCallback:Lum/a;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->$target:Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->$scales:[F

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->setScale(F)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->$target:Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;->setAnimation(Landroid/animation/ObjectAnimator;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$startScaleAnimation$1$1;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
