.class public interface abstract Lcom/honeyspace/sdk/source/HomeUpDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;,
        Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;
    }
.end annotation


# virtual methods
.method public abstract getApplistGrid()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getBackgroundBlur()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getBackgroundDim()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getBackupAndRestore()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getDeviceDefaultHotseatCount()I
.end method

.method public abstract getEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getFolderIconGrid()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getFolderSetting()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getIconView()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPageLooping()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPopupFolder()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getWorkspaceGrid()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;",
            ">;"
        }
    .end annotation
.end method

.method public abstract save(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract updateGridData(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;)V
.end method
