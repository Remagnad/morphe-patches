.class public interface abstract Lcom/honeyspace/sdk/systemui/SystemUiProxy;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract asBinder()Landroid/os/IBinder;
.end method

.method public abstract cancelSearcle()V
.end method

.method public abstract connectToFgsManager(Z)V
.end method

.method public abstract invokeSearcle()V
.end method

.method public abstract isActive()Z
.end method

.method public abstract moveHintDistance(IIIJ)V
.end method

.method public abstract notifyAccessibilityButtonClicked(I)V
.end method

.method public abstract notifyAccessibilityButtonLongClicked()V
.end method

.method public abstract notifyOnLongPressRecentsWithMultiStar()V
.end method

.method public abstract notifyTaskbarNavigationBarInitialized()V
.end method

.method public abstract notifyTaskbarSPluginButtonClicked()V
.end method

.method public abstract onAssistantGestureCompletion(F)V
.end method

.method public abstract onAssistantProgress(F)V
.end method

.method public abstract onBackPressed()V
.end method

.method public abstract onImeSwitcherPressed()V
.end method

.method public abstract onStatusBarMotionEvent(Landroid/view/MotionEvent;)V
.end method

.method public abstract resetHintVI()V
.end method

.method public abstract setProxy(Lcom/android/systemui/shared/recents/ISystemUiProxy;)V
.end method

.method public abstract showFgsManagerDialog()V
.end method

.method public abstract startAssistant(Landroid/os/Bundle;)V
.end method

.method public abstract startHintVI(I)V
.end method

.method public abstract startScreenPinning(IZLjava/lang/String;)V
.end method

.method public abstract startSearcle()V
.end method

.method public abstract stopScreenPinning()V
.end method
