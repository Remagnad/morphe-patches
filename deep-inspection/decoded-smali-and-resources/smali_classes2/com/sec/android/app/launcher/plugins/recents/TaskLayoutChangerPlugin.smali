.class public interface abstract Lcom/sec/android/app/launcher/plugins/recents/TaskLayoutChangerPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.PLUGIN_TASK_LAYOUT_CHANGER"
    version = 0x2
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/launcher/plugins/recents/TaskLayoutChangerPlugin$PluginOption;,
        Lcom/sec/android/app/launcher/plugins/recents/TaskLayoutChangerPlugin$Type;
    }
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.PLUGIN_TASK_LAYOUT_CHANGER"

.field public static final VERSION:I = 0x2


# virtual methods
.method public abstract getOption()Lcom/sec/android/app/launcher/plugins/recents/TaskLayoutChangerPlugin$PluginOption;
.end method

.method public abstract getType()I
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
