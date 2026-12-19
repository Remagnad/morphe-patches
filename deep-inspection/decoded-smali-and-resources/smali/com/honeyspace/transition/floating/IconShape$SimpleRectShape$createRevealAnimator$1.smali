.class public final Lcom/honeyspace/transition/floating/IconShape$SimpleRectShape$createRevealAnimator$1;
.super Lcom/honeyspace/transition/anim/RoundedRectRevealOutlineProvider;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/IconShape$SimpleRectShape;->createRevealAnimator(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;FZ)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# direct methods
.method public constructor <init>(FLandroid/graphics/Rect;Landroid/graphics/Rect;F)V
    .locals 0

    invoke-direct {p0, p4, p1, p2, p3}, Lcom/honeyspace/transition/anim/RoundedRectRevealOutlineProvider;-><init>(FFLandroid/graphics/Rect;Landroid/graphics/Rect;)V

    return-void
.end method


# virtual methods
.method public shouldRemoveElevationDuringAnimation()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
