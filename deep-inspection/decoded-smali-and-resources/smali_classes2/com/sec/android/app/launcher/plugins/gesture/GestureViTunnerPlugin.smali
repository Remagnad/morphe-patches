.class public interface abstract Lcom/sec/android/app/launcher/plugins/gesture/GestureViTunnerPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_GESTURE_VI_TUNNER"
    version = 0x1
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_GESTURE_VI_TUNNER"

.field public static final VERSION:I = 0x1


# virtual methods
.method public abstract getDampingNStiffnessBounceAnimation()Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getDampingNStiffnessScaleAnimation()Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getEndProgress()F
.end method

.method public abstract getHeightScale()F
.end method

.method public abstract getProgressMultiple()F
.end method

.method public abstract getVelocityPercent()Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract setIsAdaptiveAnim(Z)V
.end method
