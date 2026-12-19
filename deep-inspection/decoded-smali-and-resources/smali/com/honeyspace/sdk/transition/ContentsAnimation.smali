.class public interface abstract Lcom/honeyspace/sdk/transition/ContentsAnimation;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/transition/ContentsAnimation$DefaultImpls;,
        Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;
    }
.end annotation


# virtual methods
.method public abstract playContentAnimation(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;Landroid/animation/ValueAnimator;ZLandroid/animation/AnimatorSet;)V
.end method

.method public abstract playQuickSwitchAnimation(FZ)V
.end method

.method public abstract setDimAndBlurAnimEnabled(Z)V
.end method

.method public abstract updateBackground(Lcom/honeyspace/sdk/HoneyState;Z)V
.end method
