.class public interface abstract Lcom/honeyspace/sdk/transition/AnimatableWidgetView;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/transition/SearchableView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/transition/AnimatableWidgetView$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract beginDeferringUpdates()V
.end method

.method public abstract endDeferringUpdates()V
.end method

.method public abstract findBackground()Landroid/view/View;
.end method

.method public abstract getEnforcedCornerRadius()F
.end method

.method public abstract getScaleToResize()F
.end method

.method public abstract hasEnforcedCornerRadius()Z
.end method

.method public abstract isStackedWidget()Z
.end method
