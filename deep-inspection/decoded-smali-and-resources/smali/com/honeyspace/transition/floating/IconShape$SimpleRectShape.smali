.class public abstract Lcom/honeyspace/transition/floating/IconShape$SimpleRectShape;
.super Lcom/honeyspace/transition/floating/IconShape;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/floating/IconShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "SimpleRectShape"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/IconShape;-><init>()V

    return-void
.end method


# virtual methods
.method public createRevealAnimator(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;FZ)Landroid/animation/Animator;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ":",
            "Lcom/honeyspace/transition/floating/ClipPathView;",
            ">(TT;",
            "Landroid/graphics/Rect;",
            "Landroid/graphics/Rect;",
            "FZ)",
            "Landroid/animation/Animator;"
        }
    .end annotation

    const-string v0, "startRect"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "endRect"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/floating/IconShape$SimpleRectShape;->getStartRadius(Landroid/graphics/Rect;)F

    move-result p0

    new-instance v0, Lcom/honeyspace/transition/floating/IconShape$SimpleRectShape$createRevealAnimator$1;

    invoke-direct {v0, p4, p2, p3, p0}, Lcom/honeyspace/transition/floating/IconShape$SimpleRectShape$createRevealAnimator$1;-><init>(FLandroid/graphics/Rect;Landroid/graphics/Rect;F)V

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v1, p1

    move v2, p5

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/transition/anim/RevealOutlineAnimation;->createRevealAnimator$default(Lcom/honeyspace/transition/anim/RevealOutlineAnimation;Landroid/view/View;ZFILjava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method public abstract getStartRadius(Landroid/graphics/Rect;)F
.end method
