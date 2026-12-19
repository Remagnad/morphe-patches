.class public interface abstract Lcom/honeyspace/sdk/Honey;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/transition/CloseTarget;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/Honey$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract announceForShow()V
.end method

.method public abstract changeState(Lcom/honeyspace/sdk/HoneyState;F)V
.end method

.method public abstract clear()V
.end method

.method public abstract doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V
.end method

.method public abstract doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V
.end method

.method public abstract getData()Lcom/honeyspace/sdk/HoneyData;
.end method

.method public abstract getDrawingFinishingState()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getParent()Lcom/honeyspace/sdk/Honey;
.end method

.method public abstract getRoot()Lcom/honeyspace/sdk/Honey;
.end method

.method public abstract getType()Ljava/lang/String;
.end method

.method public abstract getView()Landroid/view/View;
.end method

.method public abstract isRunningDrawingMonitor()Z
.end method

.method public abstract notifyOnShown()V
.end method

.method public abstract onCreate()V
.end method

.method public abstract onDataChanged(Lum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method

.method public abstract onDestroy()V
.end method

.method public abstract onUiModeUpdated()V
.end method

.method public abstract onUpdateWindowBounds()V
.end method

.method public abstract reapplyIconUI(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
.end method

.method public abstract reapplyUI()V
.end method

.method public abstract setEnableDrawingMonitor()V
.end method

.method public abstract setStandAlone()V
.end method

.method public abstract updateData(Lcom/honeyspace/sdk/HoneyData;)V
.end method

.method public abstract updateHoneyInfo(Lcom/honeyspace/sdk/HoneyInfo;)V
.end method
