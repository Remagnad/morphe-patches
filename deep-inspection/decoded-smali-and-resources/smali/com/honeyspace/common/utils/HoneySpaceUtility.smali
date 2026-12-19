.class public interface abstract Lcom/honeyspace/common/utils/HoneySpaceUtility;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract getCoverSyncHelper(Landroid/content/Context;)Lcom/honeyspace/common/utils/CoverSyncHelper;
.end method

.method public abstract getHoneySpaceManager(I)Lcom/honeyspace/sdk/HoneySpaceManager;
.end method

.method public abstract getHoneySystemController(I)Lcom/honeyspace/sdk/HoneySystemController;
.end method

.method public abstract getPreferenceDataSource(I)Lcom/honeyspace/sdk/source/PreferenceDataSource;
.end method

.method public abstract getTaskBarController(I)Lcom/honeyspace/common/ui/taskbar/TaskbarController;
.end method

.method public abstract getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;
.end method
