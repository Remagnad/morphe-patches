.class public interface abstract Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_HOME_BLUR_SETTING"
    version = 0x2
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_HOME_BLUR_SETTING"

.field public static final CONFIG_BG_DARKEN:I = 0x1e

.field public static final VERSION:I = 0x2


# virtual methods
.method public getBgDarkenConfig()I
    .locals 0

    const/16 p0, 0x1e

    return p0
.end method

.method public abstract getBlurSettingScaleFactor()F
.end method

.method public isRemoveAllBlurEnabledFromHomeUp()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public setup(Ljava/util/function/Consumer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    return-void
.end method
