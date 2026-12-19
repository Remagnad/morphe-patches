.class public interface abstract Lcom/sec/android/app/launcher/plugins/overview/OverviewScreenshotPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_OVERVIEW_SCREENSHOT_ACTIONS"
    version = 0x1
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_OVERVIEW_SCREENSHOT_ACTIONS"

.field public static final VERSION:I = 0x1


# virtual methods
.method public abstract setupActions(Landroid/view/ViewGroup;Landroid/graphics/Bitmap;Landroid/app/Activity;)V
.end method
