.class public final Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/HomeUpDataSource;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2;->invoke()Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field private final _applistGrid:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;",
            ">;"
        }
    .end annotation
.end field

.field private final _backgroundBlur:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;",
            ">;"
        }
    .end annotation
.end field

.field private final _backgroundDim:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;",
            ">;"
        }
    .end annotation
.end field

.field private final _backupAndRestore:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;",
            ">;"
        }
    .end annotation
.end field

.field private final _enabled:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;",
            ">;"
        }
    .end annotation
.end field

.field private final _finderAccess:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;",
            ">;"
        }
    .end annotation
.end field

.field private final _folderIconGrid:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;",
            ">;"
        }
    .end annotation
.end field

.field private final _folderSettingData:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;",
            ">;"
        }
    .end annotation
.end field

.field private final _iconView:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;",
            ">;"
        }
    .end annotation
.end field

.field private final _pageLooping:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;",
            ">;"
        }
    .end annotation
.end field

.field private final _popupFolder:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;",
            ">;"
        }
    .end annotation
.end field

.field private final _workspaceGrid:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;",
            ">;"
        }
    .end annotation
.end field

.field private final applistGrid:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;",
            ">;"
        }
    .end annotation
.end field

.field private applistGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

.field private final backgroundBlur:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;",
            ">;"
        }
    .end annotation
.end field

.field private backgroundBlurData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

.field private final backgroundDim:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;",
            ">;"
        }
    .end annotation
.end field

.field private backgroundDimData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

.field private final backupAndRestore:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;",
            ">;"
        }
    .end annotation
.end field

.field private backupAndRestoreData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

.field private final deviceDefaultHotseatCount:I

.field private final enabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;",
            ">;"
        }
    .end annotation
.end field

.field private final finderAccess:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;",
            ">;"
        }
    .end annotation
.end field

.field private finderAccessData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

.field private final folderIconGrid:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;",
            ">;"
        }
    .end annotation
.end field

.field private folderIconGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

.field private final folderSetting:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;",
            ">;"
        }
    .end annotation
.end field

.field private folderSettingData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;

.field private homeUpFeatureData:Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

.field private final iconView:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;",
            ">;"
        }
    .end annotation
.end field

.field private iconViewData:Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

.field private final pageLooping:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;",
            ">;"
        }
    .end annotation
.end field

.field private pageLoopingData:Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

.field private final popupFolder:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;",
            ">;"
        }
    .end annotation
.end field

.field private popupFolderData:Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;

.field final synthetic this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

.field private final workspaceGrid:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;",
            ">;"
        }
    .end annotation
.end field

.field private workspaceGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)V
    .locals 9

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;-><init>(Z)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->homeUpFeatureData:Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_enabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->enabled:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    new-instance v2, Landroid/graphics/Point;

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_workspaceCellX$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_workspaceCellY$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->getDisableWidgetResize()Z

    move-result v3

    invoke-direct {v0, v2, v3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;-><init>(Landroid/graphics/Point;Z)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->workspaceGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_workspaceGrid:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->workspaceGrid:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    new-instance v2, Landroid/graphics/Point;

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_applistCellX$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$get_applistCellY$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-direct {v0, v2}, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;-><init>(Landroid/graphics/Point;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->applistGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_applistGrid:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->applistGrid:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;-><init>(Z)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->pageLoopingData:Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_pageLooping:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->pageLooping:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    const/high16 v2, -0x1000000

    invoke-direct {v0, v1, v2, v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;-><init>(ZII)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundDimData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_backgroundDim:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundDim:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;-><init>(ZFZ)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundBlurData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_backgroundBlur:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundBlur:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xe

    const/4 v8, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;-><init>(ZFZZILkotlin/jvm/internal/f;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->iconViewData:Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_iconView:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->iconView:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    const/4 v4, 0x0

    const/4 v6, 0x7

    const/4 v7, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;-><init>(ZZZILkotlin/jvm/internal/f;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->finderAccessData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_finderAccess:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->finderAccess:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;-><init>(Z)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->popupFolderData:Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_popupFolder:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->popupFolder:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;-><init>(Z)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backupAndRestoreData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_backupAndRestore:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backupAndRestore:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->access$getDefaultHotseatCount$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->deviceDefaultHotseatCount:I

    new-instance p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;-><init>(I)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->folderIconGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_folderIconGrid:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->folderIconGrid:Lkotlinx/coroutines/flow/StateFlow;

    new-instance p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;

    invoke-direct {p1, v1, v1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;-><init>(ZZ)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->folderSettingData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_folderSettingData:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->folderSetting:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method private final getDisableWidgetResize()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "disableWidgetResize"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getApplistGrid()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->applistGrid:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getBackgroundBlur()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundBlur:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getBackgroundDim()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundDim:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getBackupAndRestore()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backupAndRestore:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getDeviceDefaultHotseatCount()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->deviceDefaultHotseatCount:I

    return p0
.end method

.method public getEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->enabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getFinderAccess()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->finderAccess:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getFolderIconGrid()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->folderIconGrid:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getFolderSetting()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->folderSetting:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getIconView()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->iconView:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getPageLooping()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->pageLooping:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getPopupFolder()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->popupFolder:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getWorkspaceGrid()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->workspaceGrid:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public save(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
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

    instance-of v0, p2, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;

    iget v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;-><init>(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    packed-switch v2, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_c

    :pswitch_1
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_b

    :pswitch_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_4
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_8

    :pswitch_5
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_6
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_7
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_8
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_9
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_a
    iget-object p0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->L$1:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;

    iget-object p0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_b
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_c
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->homeUpFeatureData:Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object v3

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->homeUpFeatureData:Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_enabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p2, 0x1

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_2

    return-object v1

    :cond_2
    :goto_1
    return-object v3

    :cond_3
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    if-eqz p2, :cond_6

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->workspaceGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    return-object v3

    :cond_4
    move-object p2, p1

    check-cast p2, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->workspaceGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    iget-object v2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_workspaceGrid:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p0, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->L$1:Ljava/lang/Object;

    const/4 v4, 0x2

    iput v4, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {v2, p2, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "com.sec.android.app.launcher.prefs"

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getDisableWidgetResize()Z

    move-result p1

    const-string p2, "disableWidgetResize"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_c

    :cond_6
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    if-eqz p2, :cond_9

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->applistGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    return-object v3

    :cond_7
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->applistGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_applistGrid:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p2, 0x3

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_8

    return-object v1

    :cond_8
    :goto_3
    return-object v3

    :cond_9
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

    if-eqz p2, :cond_c

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->pageLoopingData:Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    return-object v3

    :cond_a
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->pageLoopingData:Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_pageLooping:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p2, 0x4

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_b

    return-object v1

    :cond_b
    :goto_4
    return-object v3

    :cond_c
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    if-eqz p2, :cond_f

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundDimData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    return-object v3

    :cond_d
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundDimData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundDimData;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_backgroundDim:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p2, 0x5

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_e

    return-object v1

    :cond_e
    :goto_5
    return-object v3

    :cond_f
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    if-eqz p2, :cond_12

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundBlurData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_10

    return-object v3

    :cond_10
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backgroundBlurData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_backgroundBlur:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p2, 0x6

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_11

    return-object v1

    :cond_11
    :goto_6
    return-object v3

    :cond_12
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;

    if-eqz p2, :cond_15

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->popupFolderData:Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_13

    return-object v3

    :cond_13
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->popupFolderData:Lcom/honeyspace/sdk/source/HomeUpDataSource$PopupFolderData;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_popupFolder:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p2, 0x7

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_14

    return-object v1

    :cond_14
    :goto_7
    return-object v3

    :cond_15
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    if-eqz p2, :cond_18

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backupAndRestoreData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_16

    return-object v3

    :cond_16
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->backupAndRestoreData:Lcom/honeyspace/sdk/source/HomeUpDataSource$BackupAndRestoreData;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_backupAndRestore:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/16 p2, 0x8

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_17

    return-object v1

    :cond_17
    :goto_8
    return-object v3

    :cond_18
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    if-eqz p2, :cond_1b

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->iconViewData:Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_19

    return-object v3

    :cond_19
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->iconViewData:Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_iconView:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/16 p2, 0x9

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_1a

    return-object v1

    :cond_1a
    :goto_9
    return-object v3

    :cond_1b
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    if-eqz p2, :cond_1e

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->finderAccessData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1c

    return-object v3

    :cond_1c
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->finderAccessData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FinderAccessData;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_finderAccess:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/16 p2, 0xa

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_1d

    return-object v1

    :cond_1d
    :goto_a
    return-object v3

    :cond_1e
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    if-eqz p2, :cond_21

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->getFolderIconGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1f

    return-object v3

    :cond_1f
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->folderIconGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderIconGrid;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_folderIconGrid:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/16 p2, 0xb

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_20

    return-object v1

    :cond_20
    :goto_b
    return-object v3

    :cond_21
    instance-of p2, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;

    if-eqz p2, :cond_23

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->getFolderSetting()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_22

    return-object v3

    :cond_22
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->folderSettingData:Lcom/honeyspace/sdk/source/HomeUpDataSource$FolderSetting;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->_folderSettingData:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/16 p2, 0xc

    iput p2, v0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1$save$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_23

    return-object v1

    :cond_23
    :goto_c
    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public updateGridData(Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;)V
    .locals 2

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->workspaceGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getGrid()Landroid/graphics/Point;

    move-result-object v0

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getGrid()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    iput v1, v0, Landroid/graphics/Point;->x:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->workspaceGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getGrid()Landroid/graphics/Point;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$WorkspaceGrid;->getGrid()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->applistGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;->getGrid()Landroid/graphics/Point;

    move-result-object v0

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;->getGrid()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->x:I

    iput v1, v0, Landroid/graphics/Point;->x:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$homeUpDataSource$2$1;->applistGridData:Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;->getGrid()Landroid/graphics/Point;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$ApplistGrid;->getGrid()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Landroid/graphics/Point;->y:I

    :cond_1
    :goto_0
    return-void
.end method
