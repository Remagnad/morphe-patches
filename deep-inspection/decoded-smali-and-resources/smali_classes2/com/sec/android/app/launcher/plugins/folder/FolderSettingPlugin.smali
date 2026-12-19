.class public interface abstract Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;
.implements Lcom/sec/android/app/launcher/plugins/folder/FolderControllable;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.PLUGIN_FOLDER_SETTING"
    version = 0x1
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin$FolderBgSetting;
    }
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.PLUGIN_FOLDER_SETTING"

.field public static final VERSION:I = 0x1


# virtual methods
.method public setup(Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin$FolderBgSetting;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
