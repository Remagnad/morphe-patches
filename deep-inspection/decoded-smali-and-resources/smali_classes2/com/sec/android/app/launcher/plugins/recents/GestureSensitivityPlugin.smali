.class public interface abstract Lcom/sec/android/app/launcher/plugins/recents/GestureSensitivityPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.PLUGIN_GESTURE_SENSITIVITY"
    version = 0x2
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.PLUGIN_GESTURE_SENSITIVITY"

.field public static final VERSION:I = 0x2


# virtual methods
.method public abstract getGestureSensitivity()I
.end method

.method public abstract setUpCallback(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method
