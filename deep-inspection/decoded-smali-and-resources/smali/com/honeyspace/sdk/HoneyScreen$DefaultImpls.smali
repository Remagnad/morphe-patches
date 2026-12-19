.class public final Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneyScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static cancelState(Lcom/honeyspace/sdk/HoneyScreen;)V
    .locals 0

    return-void
.end method

.method public static synthetic changeState$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;ZFZLum/f;ILjava/lang/Object;)V
    .locals 6

    if-nez p7, :cond_4

    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_0

    const/4 p2, 0x1

    :cond_0
    move v2, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_1

    const/4 p3, 0x0

    :cond_1
    move v3, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_2

    const/4 p4, 0x0

    :cond_2
    move v4, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_3

    const/4 p5, 0x0

    :cond_3
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    invoke-interface/range {v0 .. v5}, Lcom/honeyspace/sdk/HoneyScreen;->changeState(Lcom/honeyspace/sdk/HoneyState;ZFZLum/f;)V

    return-void

    :cond_4
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: changeState"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static checkAndUpdateBackgroundEffect(Lcom/honeyspace/sdk/HoneyScreen;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/BackgroundEffectOperator$DefaultImpls;->checkAndUpdateBackgroundEffect(Lcom/honeyspace/sdk/BackgroundEffectOperator;Z)V

    return-void
.end method

.method public static isStandAlone(Lcom/honeyspace/sdk/HoneyScreen;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static onActivityResult(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/ActivityResultInfo;)V
    .locals 0

    const-string p0, "activityResultInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static onCancelScreenAnimation(Lcom/honeyspace/sdk/HoneyScreen;)V
    .locals 0

    return-void
.end method

.method public static onPlayStarted(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;J)V
    .locals 0

    const-string p0, "honeyState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static onSaveInstanceState(Lcom/honeyspace/sdk/HoneyScreen;Landroid/os/Bundle;)V
    .locals 0

    const-string p0, "outState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static onShown(Lcom/honeyspace/sdk/HoneyScreen;)V
    .locals 0

    return-void
.end method

.method public static play(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;FZZLum/g;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/HoneyScreen;",
            "Lcom/honeyspace/sdk/HoneyState;",
            "FZZ",
            "Lum/g;",
            ")V"
        }
    .end annotation

    const-string p0, "honeyState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic play$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;FZZLum/g;ILjava/lang/Object;)V
    .locals 7

    if-nez p7, :cond_3

    and-int/lit8 p7, p6, 0x4

    const/4 v0, 0x1

    if-eqz p7, :cond_0

    move v4, v0

    goto :goto_0

    :cond_0
    move v4, p3

    :goto_0
    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_1

    move v5, v0

    goto :goto_1

    :cond_1
    move v5, p4

    :goto_1
    and-int/lit8 p3, p6, 0x10

    if-eqz p3, :cond_2

    const/4 p5, 0x0

    :cond_2
    move-object v6, p5

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    invoke-interface/range {v1 .. v6}, Lcom/honeyspace/sdk/HoneyScreen;->play(Lcom/honeyspace/sdk/HoneyState;FZZLum/g;)V

    return-void

    :cond_3
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: play"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static playContentAnimator(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZ)V
    .locals 0

    const-string p0, "type"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic playContentAnimator$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZILjava/lang/Object;)V
    .locals 0

    if-nez p6, :cond_1

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/HoneyScreen;->playContentAnimator(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZ)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: playContentAnimator"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static preHide(Lcom/honeyspace/sdk/HoneyScreen;)V
    .locals 0

    return-void
.end method

.method public static preShown(Lcom/honeyspace/sdk/HoneyScreen;Z)V
    .locals 0

    return-void
.end method

.method public static synthetic show$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;ZLum/f;ILjava/lang/Object;)V
    .locals 0

    if-nez p5, :cond_2

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x1

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    :cond_1
    invoke-interface {p0, p1, p2, p3}, Lcom/honeyspace/sdk/HoneyScreen;->show(Lcom/honeyspace/sdk/HoneyState;ZLum/f;)V

    return-void

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: show"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
