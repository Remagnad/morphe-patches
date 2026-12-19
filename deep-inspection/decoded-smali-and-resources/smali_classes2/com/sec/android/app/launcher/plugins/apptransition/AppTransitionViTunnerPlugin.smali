.class public interface abstract Lcom/sec/android/app/launcher/plugins/apptransition/AppTransitionViTunnerPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_APP_TANSITION_VI_TUNNER"
    version = 0x1
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_APP_TANSITION_VI_TUNNER"

.field public static final VERSION:I = 0x1


# virtual methods
.method public abstract getAnimDelay(I)I
.end method

.method public abstract getAnimDuration(I)I
.end method

.method public abstract getAnimationOption(I)Z
.end method

.method public abstract getFrom(I)F
.end method

.method public abstract getInterpolator(I)Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getTo(I)F
.end method

.method public abstract setUpdateCallback(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method
