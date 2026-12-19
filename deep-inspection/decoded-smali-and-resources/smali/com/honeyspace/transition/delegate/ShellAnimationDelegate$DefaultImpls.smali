.class public final Lcom/honeyspace/transition/delegate/ShellAnimationDelegate$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static destroy(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 0

    return-void
.end method

.method public static endAnimation(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 0

    return-void
.end method

.method public static getComponentName(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Landroid/content/ComponentName;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCornerRadius(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)F
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static getCurrentRect(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Landroid/graphics/RectF;
    .locals 0

    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0
.end method

.method public static getCurrentShellAnimator(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Ljava/util/Map;)Landroid/animation/AnimatorSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/animation/AnimatorSet;"
        }
    .end annotation

    .line 1
    const-string p0, "transitionInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCurrentShellAnimator(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;
    .locals 0

    .line 2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic getCurrentShellAnimator$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZILjava/lang/Object;)Landroid/animation/AnimatorSet;
    .locals 7

    move/from16 v0, p9

    if-nez p10, :cond_7

    and-int/lit8 v1, v0, 0x2

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object v1, p2

    :goto_0
    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_1

    move-object v3, v2

    goto :goto_1

    :cond_1
    move-object v3, p3

    :goto_1
    and-int/lit8 v4, v0, 0x8

    if-eqz v4, :cond_2

    move-object v4, v2

    goto :goto_2

    :cond_2
    move-object v4, p4

    :goto_2
    and-int/lit8 v5, v0, 0x10

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    move-object v2, p5

    :goto_3
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_4

    const/4 v5, 0x0

    goto :goto_4

    :cond_4
    move v5, p6

    :goto_4
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_5

    const/4 v6, 0x1

    goto :goto_5

    :cond_5
    move v6, p7

    :goto_5
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    goto :goto_6

    :cond_6
    move v0, p8

    :goto_6
    move-object p2, p0

    move-object p3, p1

    move-object p4, v1

    move-object p5, v3

    move-object p6, v4

    move-object p7, v2

    move p8, v5

    move/from16 p9, v6

    move/from16 p10, v0

    invoke-interface/range {p2 .. p10}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->getCurrentShellAnimator([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZZ)Landroid/animation/AnimatorSet;

    move-result-object v0

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: getCurrentShellAnimator"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getLaunchId(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public static getPipTransaction(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Landroid/window/PictureInPictureSurfaceTransaction;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getProgress(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)Lmm/f;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    new-instance p0, Lmm/f;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static onAnimationCancelled(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 0

    return-void
.end method

.method public static onAnimationStart(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/transition/anim/AnimationResult;)V
    .locals 0

    return-void
.end method

.method public static playAppEnterCancelRunnable(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 0

    return-void
.end method

.method public static playTransferCallback(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V
    .locals 0

    return-void
.end method

.method public static setCancelAnimationDelegate(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/transition/delegate/CancelAnimationDelegate;)V
    .locals 0

    const-string p0, "delegate"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static setInfo(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;",
            "Lcom/honeyspace/sdk/transition/ShellTransition$Info;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Integer;",
            "Lmm/f;",
            ">;",
            "Lcom/honeyspace/transition/utils/RunnableList;",
            ")V"
        }
    .end annotation

    const-string p0, "info"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic setInfo$default(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;ILjava/lang/Object;)V
    .locals 1

    if-nez p5, :cond_2

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move-object p3, v0

    :cond_1
    invoke-interface {p0, p1, p2, p3}, Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;->setInfo(Lcom/honeyspace/sdk/transition/ShellTransition$Info;Ljava/util/LinkedHashMap;Lcom/honeyspace/transition/utils/RunnableList;)V

    return-void

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: setInfo"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
