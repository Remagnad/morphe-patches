.class public interface abstract Lcom/sec/android/app/launcher/plugins/gts/GtsRequestProvider;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_GTS"
    version = 0x1
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_GTS"

.field public static final RECREATE_CODE:I = 0x3e8

.field public static final VERSION:I = 0x1


# virtual methods
.method public setProviderCallback(Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
