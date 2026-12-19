.class public interface abstract Lcom/sec/android/app/launcher/plugins/feature/HomeUpFeaturePlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXTENSION_FEATURE"
    version = 0x1
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXTENSION_FEATURE"

.field public static final BACKUP_N_RESOTRE_FEATURE:I = 0x1

.field public static final DEFAULT_FEATURE:I = 0x0

.field public static final VERSION:I = 0x1


# virtual methods
.method public getFeatures(I)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
