.class public final Lcom/honeyspace/gesture/motiondetector/MotionPauseListener$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static onMotionPauseChanged(Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;Landroid/view/MotionEvent;Z)V
    .locals 0

    const-string p0, "ev"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
