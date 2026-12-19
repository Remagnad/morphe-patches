.class public interface abstract Lcom/sec/android/app/launcher/plugins/model/BackupLayout;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.PLUGIN_BACKUP_LAYOUT"
    version = 0x2
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/launcher/plugins/model/BackupLayout$RestoreLayoutInfo;,
        Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;
    }
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.PLUGIN_BACKUP_LAYOUT"

.field public static final VERSION:I = 0x2


# virtual methods
.method public backupComplete()V
    .locals 0

    return-void
.end method

.method public init()V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public abstract onRequestPermissionResult(IZ)Z
.end method

.method public restoreComplete()V
    .locals 0

    return-void
.end method

.method public setup(Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer;",
            "Ljava/util/function/Consumer<",
            "Lcom/sec/android/app/launcher/plugins/model/BackupLayout$BackupLayoutInfo;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Lcom/sec/android/app/launcher/plugins/model/BackupLayout$RestoreLayoutInfo;",
            ">;Z)V"
        }
    .end annotation

    return-void
.end method
