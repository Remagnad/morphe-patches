.class final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finishOnLockScreen(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $isFling:Z

.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Z)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    iput-boolean p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;->$isFling:Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    const-string v1, "finishOnLockScreen, runOnceOnEnd"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-boolean v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;->$isFling:Z

    if-nez v0, :cond_0

    .line 4
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->finish()V

    return-void

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$startHomeActivity(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    .line 6
    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->cancelRecentsAnimation(Z)V

    .line 7
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$finishOnLockScreen$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getDvfsManager$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/common/boost/DvfsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/boost/DvfsManager;->releaseHomeGesture()V

    return-void
.end method
