.class public interface abstract Lcom/honeyspace/sdk/HoneyScreen;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/BackgroundEffectOperator;
.implements Lcom/honeyspace/sdk/ConfigurationHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;,
        Lcom/honeyspace/sdk/HoneyScreen$Name;
    }
.end annotation


# virtual methods
.method public abstract cancelState()V
.end method

.method public abstract changeState(Lcom/honeyspace/sdk/HoneyState;ZFZLum/f;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/HoneyState;",
            "ZFZ",
            "Lum/f;",
            ")V"
        }
    .end annotation
.end method

.method public abstract getContextHash()I
.end method

.method public abstract getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;
.end method

.method public abstract getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;
.end method

.method public abstract getName()Lcom/honeyspace/sdk/HoneyScreen$Name;
.end method

.method public abstract hide()V
.end method

.method public abstract isStandAlone()Z
.end method

.method public abstract onActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V
.end method

.method public abstract onCancelScreenAnimation()V
.end method

.method public abstract onPlayStarted(Lcom/honeyspace/sdk/HoneyState;J)V
.end method

.method public abstract onSaveInstanceState(Landroid/os/Bundle;)V
.end method

.method public abstract onShown()V
.end method

.method public abstract play(Lcom/honeyspace/sdk/HoneyState;FZZLum/g;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/HoneyState;",
            "FZZ",
            "Lum/g;",
            ")V"
        }
    .end annotation
.end method

.method public abstract playContentAnimator(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZ)V
.end method

.method public abstract preHide()V
.end method

.method public abstract preShown(Z)V
.end method

.method public abstract setCurrentHoneyState(Lcom/honeyspace/sdk/HoneyState;)V
.end method

.method public abstract show(Lcom/honeyspace/sdk/HoneyState;ZLum/f;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/HoneyState;",
            "Z",
            "Lum/f;",
            ")V"
        }
    .end annotation
.end method
