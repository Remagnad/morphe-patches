.class public interface abstract Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;
.implements Lcom/sec/android/app/launcher/plugins/folder/FolderControllable;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_FOLDER_FLEXIBLE_GRID"
    version = 0x2
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_FOLDER_FLEXIBLE_GRID"

.field public static final VERSION:I = 0x2


# virtual methods
.method public abstract getFolderContainerXSize()I
.end method

.method public abstract getFolderContainerYSize()I
.end method

.method public abstract getFolderIconXSize()I
.end method

.method public abstract getFolderIconYSize()I
.end method

.method public abstract setCurrentFolderGrid(II)V
.end method

.method public setEnabled(Z)V
    .locals 0

    return-void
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
