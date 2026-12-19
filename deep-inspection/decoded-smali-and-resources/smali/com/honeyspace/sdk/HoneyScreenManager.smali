.class public interface abstract Lcom/honeyspace/sdk/HoneyScreenManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/transition/ContentsAnimation;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HoneyScreenManager$Companion;,
        Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/HoneyScreenManager$Companion;

.field public static final DEFAULT_VELOCITY:F = -1.0f

.field public static final SCREEN_TRANSITION_DURATION_MS:J = 0x12cL

.field public static final SCREEN_TRANSITION_VELOCITY:F = 1.0f


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/HoneyScreenManager$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/HoneyScreenManager$Companion;

    sput-object v0, Lcom/honeyspace/sdk/HoneyScreenManager;->Companion:Lcom/honeyspace/sdk/HoneyScreenManager$Companion;

    return-void
.end method


# virtual methods
.method public abstract clearAppTransition()V
.end method

.method public abstract findCloseAnimationTarget(Lcom/honeyspace/sdk/transition/CloseTarget$Key;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
.end method

.method public abstract getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;
.end method

.method public abstract getPreviousState()Lcom/honeyspace/sdk/HoneyState;
.end method

.method public abstract getScreen(Lcom/honeyspace/sdk/HoneyScreen$Name;)Lcom/honeyspace/sdk/HoneyScreen;
.end method

.method public abstract getScreenStackIsEmpty()Z
.end method

.method public abstract getSettingsValue()Z
.end method

.method public abstract getWillGoToWidgetList()Z
.end method

.method public abstract gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V
.end method

.method public abstract gotoScreenWithAnimation(Lcom/honeyspace/sdk/HoneyState;FZZZZZJF)V
.end method

.method public abstract isAddWidgetState()Z
.end method

.method public abstract isAppTransitioning()Z
.end method

.method public abstract isDexAppsPanelOpen()Z
.end method

.method public abstract isEditHomescreen()Z
.end method

.method public abstract isFinalStateTo(Lcom/honeyspace/sdk/HoneyState;)Z
.end method

.method public abstract isNormalHomescreen()Z
.end method

.method public abstract isOnGoingAnimationRunning()Z
.end method

.method public abstract isOnStateTransition()Z
.end method

.method public abstract isOpenFolderMode()Z
.end method

.method public abstract isSearchable()Z
.end method

.method public abstract registerScreen(Lcom/honeyspace/sdk/HoneyScreen;)V
.end method

.method public abstract resetState()V
.end method

.method public abstract setCloseFloatingTaskbar(Lum/a;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation
.end method

.method public abstract setDexAppsPanelOpen(Z)V
.end method

.method public abstract setOnStateTransition(Z)V
.end method

.method public abstract setPreviousState(Lcom/honeyspace/sdk/HoneyState;)V
.end method

.method public abstract setSettingsValue(Z)V
.end method

.method public abstract setWillGoToWidgetList(Z)V
.end method

.method public abstract unRegisterScreen(Lcom/honeyspace/sdk/HoneyScreen;)V
.end method
