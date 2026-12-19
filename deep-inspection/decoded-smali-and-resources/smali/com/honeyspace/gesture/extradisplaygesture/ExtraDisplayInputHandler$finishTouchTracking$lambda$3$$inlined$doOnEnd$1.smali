.class public final Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$finishTouchTracking$lambda$3$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finishTouchTracking(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$finishTouchTracking$lambda$3$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$finishTouchTracking$lambda$3$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-static {p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$startSubHomeActivity(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$finishTouchTracking$lambda$3$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-static {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getStateCallbacks$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)Lcom/honeyspace/gesture/utils/MultiStateCallback;

    move-result-object p0

    invoke-static {}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->access$getSTATE_ANIMATION_ENDED$cp()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
