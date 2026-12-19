.class public interface abstract Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_BACKGROUND_DIM_CONTROL"
    version = 0x2
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_BACKGROUND_DIM_CONTROL"

.field public static final INVALID_TRANSPARENCY:I = -0x1

.field public static final VERSION:I = 0x2


# virtual methods
.method public abstract getDimColorFromHomeUp()I
.end method

.method public getDimTransparencyFromHomeUp()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public setup(Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
