.class public interface abstract Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXPANDABLE_HOTSEAT"
    version = 0x2
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXPANDABLE_HOTSEAT"

.field public static final VERSION:I = 0x2


# virtual methods
.method public abstract getHotseastCount()I
.end method

.method public abstract setCurrentHotseatCount(I)V
.end method

.method public abstract setup(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method
