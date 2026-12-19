package com.honeyspace.ui.common.preference;

import android.graphics.Point;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.sdk.source.HomeUpDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class BasePreferenceDataSource$homeUpDataSource$2 extends k implements a {
    final /* synthetic */ BasePreferenceDataSource this$0;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.BasePreferenceDataSource$homeUpDataSource$2$1, reason: invalid class name */
    public static final class AnonymousClass1 implements HomeUpDataSource {
        private final MutableStateFlow<HomeUpDataSource.ApplistGrid> _applistGrid;
        private final MutableStateFlow<HomeUpDataSource.BackgroundBlurData> _backgroundBlur;
        private final MutableStateFlow<HomeUpDataSource.BackgroundDimData> _backgroundDim;
        private final MutableStateFlow<HomeUpDataSource.BackupAndRestoreData> _backupAndRestore;
        private final MutableStateFlow<HomeUpDataSource.HomeUpFeature> _enabled;
        private final MutableStateFlow<HomeUpDataSource.FinderAccessData> _finderAccess;
        private final MutableStateFlow<HomeUpDataSource.FolderIconGrid> _folderIconGrid;
        private final MutableStateFlow<HomeUpDataSource.FolderSetting> _folderSettingData;
        private final MutableStateFlow<HomeUpDataSource.IconViewData> _iconView;
        private final MutableStateFlow<HomeUpDataSource.PageLoopingData> _pageLooping;
        private final MutableStateFlow<HomeUpDataSource.PopupFolderData> _popupFolder;
        private final MutableStateFlow<HomeUpDataSource.WorkspaceGrid> _workspaceGrid;
        private final StateFlow<HomeUpDataSource.ApplistGrid> applistGrid;
        private HomeUpDataSource.ApplistGrid applistGridData;
        private final StateFlow<HomeUpDataSource.BackgroundBlurData> backgroundBlur;
        private HomeUpDataSource.BackgroundBlurData backgroundBlurData;
        private final StateFlow<HomeUpDataSource.BackgroundDimData> backgroundDim;
        private HomeUpDataSource.BackgroundDimData backgroundDimData;
        private final StateFlow<HomeUpDataSource.BackupAndRestoreData> backupAndRestore;
        private HomeUpDataSource.BackupAndRestoreData backupAndRestoreData;
        private final int deviceDefaultHotseatCount;
        private final StateFlow<HomeUpDataSource.HomeUpFeature> enabled;
        private final StateFlow<HomeUpDataSource.FinderAccessData> finderAccess;
        private HomeUpDataSource.FinderAccessData finderAccessData;
        private final StateFlow<HomeUpDataSource.FolderIconGrid> folderIconGrid;
        private HomeUpDataSource.FolderIconGrid folderIconGridData;
        private final StateFlow<HomeUpDataSource.FolderSetting> folderSetting;
        private HomeUpDataSource.FolderSetting folderSettingData;
        private HomeUpDataSource.HomeUpFeature homeUpFeatureData;
        private final StateFlow<HomeUpDataSource.IconViewData> iconView;
        private HomeUpDataSource.IconViewData iconViewData;
        private final StateFlow<HomeUpDataSource.PageLoopingData> pageLooping;
        private HomeUpDataSource.PageLoopingData pageLoopingData;
        private final StateFlow<HomeUpDataSource.PopupFolderData> popupFolder;
        private HomeUpDataSource.PopupFolderData popupFolderData;
        final /* synthetic */ BasePreferenceDataSource this$0;
        private final StateFlow<HomeUpDataSource.WorkspaceGrid> workspaceGrid;
        private HomeUpDataSource.WorkspaceGrid workspaceGridData;

        public AnonymousClass1(BasePreferenceDataSource basePreferenceDataSource) {
            this.this$0 = basePreferenceDataSource;
            HomeUpDataSource.HomeUpFeature homeUpFeature = new HomeUpDataSource.HomeUpFeature(false);
            this.homeUpFeatureData = homeUpFeature;
            MutableStateFlow<HomeUpDataSource.HomeUpFeature> MutableStateFlow = StateFlowKt.MutableStateFlow(homeUpFeature);
            this._enabled = MutableStateFlow;
            this.enabled = FlowKt.asStateFlow(MutableStateFlow);
            HomeUpDataSource.WorkspaceGrid workspaceGrid = new HomeUpDataSource.WorkspaceGrid(new Point(((Number) basePreferenceDataSource._workspaceCellX.getValue()).intValue(), ((Number) basePreferenceDataSource._workspaceCellY.getValue()).intValue()), getDisableWidgetResize());
            this.workspaceGridData = workspaceGrid;
            MutableStateFlow<HomeUpDataSource.WorkspaceGrid> MutableStateFlow2 = StateFlowKt.MutableStateFlow(workspaceGrid);
            this._workspaceGrid = MutableStateFlow2;
            this.workspaceGrid = FlowKt.asStateFlow(MutableStateFlow2);
            HomeUpDataSource.ApplistGrid applistGrid = new HomeUpDataSource.ApplistGrid(new Point(((Number) basePreferenceDataSource._applistCellX.getValue()).intValue(), ((Number) basePreferenceDataSource._applistCellY.getValue()).intValue()));
            this.applistGridData = applistGrid;
            MutableStateFlow<HomeUpDataSource.ApplistGrid> MutableStateFlow3 = StateFlowKt.MutableStateFlow(applistGrid);
            this._applistGrid = MutableStateFlow3;
            this.applistGrid = FlowKt.asStateFlow(MutableStateFlow3);
            HomeUpDataSource.PageLoopingData pageLoopingData = new HomeUpDataSource.PageLoopingData(false);
            this.pageLoopingData = pageLoopingData;
            MutableStateFlow<HomeUpDataSource.PageLoopingData> MutableStateFlow4 = StateFlowKt.MutableStateFlow(pageLoopingData);
            this._pageLooping = MutableStateFlow4;
            this.pageLooping = FlowKt.asStateFlow(MutableStateFlow4);
            HomeUpDataSource.BackgroundDimData backgroundDimData = new HomeUpDataSource.BackgroundDimData(false, TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR, 0);
            this.backgroundDimData = backgroundDimData;
            MutableStateFlow<HomeUpDataSource.BackgroundDimData> MutableStateFlow5 = StateFlowKt.MutableStateFlow(backgroundDimData);
            this._backgroundDim = MutableStateFlow5;
            this.backgroundDim = FlowKt.asStateFlow(MutableStateFlow5);
            HomeUpDataSource.BackgroundBlurData backgroundBlurData = new HomeUpDataSource.BackgroundBlurData(false, 0.0f, false);
            this.backgroundBlurData = backgroundBlurData;
            MutableStateFlow<HomeUpDataSource.BackgroundBlurData> MutableStateFlow6 = StateFlowKt.MutableStateFlow(backgroundBlurData);
            this._backgroundBlur = MutableStateFlow6;
            this.backgroundBlur = FlowKt.asStateFlow(MutableStateFlow6);
            HomeUpDataSource.IconViewData iconViewData = new HomeUpDataSource.IconViewData(false, 0.0f, false, false, 14, null);
            this.iconViewData = iconViewData;
            MutableStateFlow<HomeUpDataSource.IconViewData> MutableStateFlow7 = StateFlowKt.MutableStateFlow(iconViewData);
            this._iconView = MutableStateFlow7;
            this.iconView = FlowKt.asStateFlow(MutableStateFlow7);
            HomeUpDataSource.FinderAccessData finderAccessData = new HomeUpDataSource.FinderAccessData(false, false, false, 7, null);
            this.finderAccessData = finderAccessData;
            MutableStateFlow<HomeUpDataSource.FinderAccessData> MutableStateFlow8 = StateFlowKt.MutableStateFlow(finderAccessData);
            this._finderAccess = MutableStateFlow8;
            this.finderAccess = FlowKt.asStateFlow(MutableStateFlow8);
            HomeUpDataSource.PopupFolderData popupFolderData = new HomeUpDataSource.PopupFolderData(false);
            this.popupFolderData = popupFolderData;
            MutableStateFlow<HomeUpDataSource.PopupFolderData> MutableStateFlow9 = StateFlowKt.MutableStateFlow(popupFolderData);
            this._popupFolder = MutableStateFlow9;
            this.popupFolder = FlowKt.asStateFlow(MutableStateFlow9);
            HomeUpDataSource.BackupAndRestoreData backupAndRestoreData = new HomeUpDataSource.BackupAndRestoreData(false);
            this.backupAndRestoreData = backupAndRestoreData;
            MutableStateFlow<HomeUpDataSource.BackupAndRestoreData> MutableStateFlow10 = StateFlowKt.MutableStateFlow(backupAndRestoreData);
            this._backupAndRestore = MutableStateFlow10;
            this.backupAndRestore = FlowKt.asStateFlow(MutableStateFlow10);
            this.deviceDefaultHotseatCount = basePreferenceDataSource.defaultHotseatCount;
            HomeUpDataSource.FolderIconGrid folderIconGrid = new HomeUpDataSource.FolderIconGrid(3);
            this.folderIconGridData = folderIconGrid;
            MutableStateFlow<HomeUpDataSource.FolderIconGrid> MutableStateFlow11 = StateFlowKt.MutableStateFlow(folderIconGrid);
            this._folderIconGrid = MutableStateFlow11;
            this.folderIconGrid = FlowKt.asStateFlow(MutableStateFlow11);
            HomeUpDataSource.FolderSetting folderSetting = new HomeUpDataSource.FolderSetting(false, false);
            this.folderSettingData = folderSetting;
            MutableStateFlow<HomeUpDataSource.FolderSetting> MutableStateFlow12 = StateFlowKt.MutableStateFlow(folderSetting);
            this._folderSettingData = MutableStateFlow12;
            this.folderSetting = FlowKt.asStateFlow(MutableStateFlow12);
        }

        private final boolean getDisableWidgetResize() {
            return this.this$0.getContext().getSharedPreferences("com.sec.android.app.launcher.prefs", 0).getBoolean("disableWidgetResize", false);
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.ApplistGrid> getApplistGrid() {
            return this.applistGrid;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.BackgroundBlurData> getBackgroundBlur() {
            return this.backgroundBlur;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.BackgroundDimData> getBackgroundDim() {
            return this.backgroundDim;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.BackupAndRestoreData> getBackupAndRestore() {
            return this.backupAndRestore;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public int getDeviceDefaultHotseatCount() {
            return this.deviceDefaultHotseatCount;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.HomeUpFeature> getEnabled() {
            return this.enabled;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.FinderAccessData> getFinderAccess() {
            return this.finderAccess;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.FolderIconGrid> getFolderIconGrid() {
            return this.folderIconGrid;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.FolderSetting> getFolderSetting() {
            return this.folderSetting;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.IconViewData> getIconView() {
            return this.iconView;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.PageLoopingData> getPageLooping() {
            return this.pageLooping;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.PopupFolderData> getPopupFolder() {
            return this.popupFolder;
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public StateFlow<HomeUpDataSource.WorkspaceGrid> getWorkspaceGrid() {
            return this.workspaceGrid;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public Object save(HomeUpDataSource.HomeUpData homeUpData, Continuation<? super n> continuation) {
            BasePreferenceDataSource$homeUpDataSource$2$1$save$1 basePreferenceDataSource$homeUpDataSource$2$1$save$1;
            if (continuation instanceof BasePreferenceDataSource$homeUpDataSource$2$1$save$1) {
                basePreferenceDataSource$homeUpDataSource$2$1$save$1 = (BasePreferenceDataSource$homeUpDataSource$2$1$save$1) continuation;
                int i6 = basePreferenceDataSource$homeUpDataSource$2$1$save$1.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = i6 - Integer.MIN_VALUE;
                } else {
                    basePreferenceDataSource$homeUpDataSource$2$1$save$1 = new BasePreferenceDataSource$homeUpDataSource$2$1$save$1(this, continuation);
                }
            } else {
                basePreferenceDataSource$homeUpDataSource$2$1$save$1 = new BasePreferenceDataSource$homeUpDataSource$2$1$save$1(this, continuation);
            }
            Object obj = basePreferenceDataSource$homeUpDataSource$2$1$save$1.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = basePreferenceDataSource$homeUpDataSource$2$1$save$1.label;
            n nVar = n.f17980a;
            switch (i10) {
                case 0:
                    uh.a.l0(obj);
                    if (homeUpData instanceof HomeUpDataSource.HomeUpFeature) {
                        if (gi.k.d(this.homeUpFeatureData, homeUpData)) {
                            return nVar;
                        }
                        HomeUpDataSource.HomeUpFeature homeUpFeature = (HomeUpDataSource.HomeUpFeature) homeUpData;
                        this.homeUpFeatureData = homeUpFeature;
                        MutableStateFlow<HomeUpDataSource.HomeUpFeature> mutableStateFlow = this._enabled;
                        basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 1;
                        return mutableStateFlow.emit(homeUpFeature, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                    }
                    if (homeUpData instanceof HomeUpDataSource.WorkspaceGrid) {
                        if (gi.k.d(this.workspaceGridData, homeUpData)) {
                            return nVar;
                        }
                        HomeUpDataSource.WorkspaceGrid workspaceGrid = (HomeUpDataSource.WorkspaceGrid) homeUpData;
                        this.workspaceGridData = workspaceGrid;
                        MutableStateFlow<HomeUpDataSource.WorkspaceGrid> mutableStateFlow2 = this._workspaceGrid;
                        basePreferenceDataSource$homeUpDataSource$2$1$save$1.L$0 = this;
                        basePreferenceDataSource$homeUpDataSource$2$1$save$1.L$1 = homeUpData;
                        basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 2;
                        if (mutableStateFlow2.emit(workspaceGrid, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        this.this$0.getContext().getSharedPreferences("com.sec.android.app.launcher.prefs", 0).edit().putBoolean("disableWidgetResize", ((HomeUpDataSource.WorkspaceGrid) homeUpData).getDisableWidgetResize()).apply();
                    } else {
                        if (homeUpData instanceof HomeUpDataSource.ApplistGrid) {
                            if (gi.k.d(this.applistGridData, homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.ApplistGrid applistGrid = (HomeUpDataSource.ApplistGrid) homeUpData;
                            this.applistGridData = applistGrid;
                            MutableStateFlow<HomeUpDataSource.ApplistGrid> mutableStateFlow3 = this._applistGrid;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 3;
                            return mutableStateFlow3.emit(applistGrid, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (homeUpData instanceof HomeUpDataSource.PageLoopingData) {
                            if (gi.k.d(this.pageLoopingData, homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.PageLoopingData pageLoopingData = (HomeUpDataSource.PageLoopingData) homeUpData;
                            this.pageLoopingData = pageLoopingData;
                            MutableStateFlow<HomeUpDataSource.PageLoopingData> mutableStateFlow4 = this._pageLooping;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 4;
                            return mutableStateFlow4.emit(pageLoopingData, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (homeUpData instanceof HomeUpDataSource.BackgroundDimData) {
                            if (gi.k.d(this.backgroundDimData, homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.BackgroundDimData backgroundDimData = (HomeUpDataSource.BackgroundDimData) homeUpData;
                            this.backgroundDimData = backgroundDimData;
                            MutableStateFlow<HomeUpDataSource.BackgroundDimData> mutableStateFlow5 = this._backgroundDim;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 5;
                            return mutableStateFlow5.emit(backgroundDimData, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (homeUpData instanceof HomeUpDataSource.BackgroundBlurData) {
                            if (gi.k.d(this.backgroundBlurData, homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.BackgroundBlurData backgroundBlurData = (HomeUpDataSource.BackgroundBlurData) homeUpData;
                            this.backgroundBlurData = backgroundBlurData;
                            MutableStateFlow<HomeUpDataSource.BackgroundBlurData> mutableStateFlow6 = this._backgroundBlur;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 6;
                            return mutableStateFlow6.emit(backgroundBlurData, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (homeUpData instanceof HomeUpDataSource.PopupFolderData) {
                            if (gi.k.d(this.popupFolderData, homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.PopupFolderData popupFolderData = (HomeUpDataSource.PopupFolderData) homeUpData;
                            this.popupFolderData = popupFolderData;
                            MutableStateFlow<HomeUpDataSource.PopupFolderData> mutableStateFlow7 = this._popupFolder;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 7;
                            return mutableStateFlow7.emit(popupFolderData, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (homeUpData instanceof HomeUpDataSource.BackupAndRestoreData) {
                            if (gi.k.d(this.backupAndRestoreData, homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.BackupAndRestoreData backupAndRestoreData = (HomeUpDataSource.BackupAndRestoreData) homeUpData;
                            this.backupAndRestoreData = backupAndRestoreData;
                            MutableStateFlow<HomeUpDataSource.BackupAndRestoreData> mutableStateFlow8 = this._backupAndRestore;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 8;
                            return mutableStateFlow8.emit(backupAndRestoreData, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (homeUpData instanceof HomeUpDataSource.IconViewData) {
                            if (gi.k.d(this.iconViewData, homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.IconViewData iconViewData = (HomeUpDataSource.IconViewData) homeUpData;
                            this.iconViewData = iconViewData;
                            MutableStateFlow<HomeUpDataSource.IconViewData> mutableStateFlow9 = this._iconView;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 9;
                            return mutableStateFlow9.emit(iconViewData, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (homeUpData instanceof HomeUpDataSource.FinderAccessData) {
                            if (gi.k.d(this.finderAccessData, homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.FinderAccessData finderAccessData = (HomeUpDataSource.FinderAccessData) homeUpData;
                            this.finderAccessData = finderAccessData;
                            MutableStateFlow<HomeUpDataSource.FinderAccessData> mutableStateFlow10 = this._finderAccess;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 10;
                            return mutableStateFlow10.emit(finderAccessData, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (homeUpData instanceof HomeUpDataSource.FolderIconGrid) {
                            if (gi.k.d(getFolderIconGrid(), homeUpData)) {
                                return nVar;
                            }
                            HomeUpDataSource.FolderIconGrid folderIconGrid = (HomeUpDataSource.FolderIconGrid) homeUpData;
                            this.folderIconGridData = folderIconGrid;
                            MutableStateFlow<HomeUpDataSource.FolderIconGrid> mutableStateFlow11 = this._folderIconGrid;
                            basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 11;
                            return mutableStateFlow11.emit(folderIconGrid, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (!(homeUpData instanceof HomeUpDataSource.FolderSetting) || gi.k.d(getFolderSetting(), homeUpData)) {
                            return nVar;
                        }
                        HomeUpDataSource.FolderSetting folderSetting = (HomeUpDataSource.FolderSetting) homeUpData;
                        this.folderSettingData = folderSetting;
                        MutableStateFlow<HomeUpDataSource.FolderSetting> mutableStateFlow12 = this._folderSettingData;
                        basePreferenceDataSource$homeUpDataSource$2$1$save$1.label = 12;
                        if (mutableStateFlow12.emit(folderSetting, basePreferenceDataSource$homeUpDataSource$2$1$save$1) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    return nVar;
                case 1:
                    uh.a.l0(obj);
                case 2:
                    homeUpData = (HomeUpDataSource.HomeUpData) basePreferenceDataSource$homeUpDataSource$2$1$save$1.L$1;
                    this = (AnonymousClass1) basePreferenceDataSource$homeUpDataSource$2$1$save$1.L$0;
                    uh.a.l0(obj);
                    this.this$0.getContext().getSharedPreferences("com.sec.android.app.launcher.prefs", 0).edit().putBoolean("disableWidgetResize", ((HomeUpDataSource.WorkspaceGrid) homeUpData).getDisableWidgetResize()).apply();
                    return nVar;
                case 3:
                    uh.a.l0(obj);
                case 4:
                    uh.a.l0(obj);
                case 5:
                    uh.a.l0(obj);
                case 6:
                    uh.a.l0(obj);
                case 7:
                    uh.a.l0(obj);
                case 8:
                    uh.a.l0(obj);
                case 9:
                    uh.a.l0(obj);
                case 10:
                    uh.a.l0(obj);
                case 11:
                    uh.a.l0(obj);
                case 12:
                    uh.a.l0(obj);
                    return nVar;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        @Override // com.honeyspace.sdk.source.HomeUpDataSource
        public void updateGridData(HomeUpDataSource.HomeUpData homeUpData) {
            gi.k.m(homeUpData, "value");
            if (homeUpData instanceof HomeUpDataSource.WorkspaceGrid) {
                HomeUpDataSource.WorkspaceGrid workspaceGrid = (HomeUpDataSource.WorkspaceGrid) homeUpData;
                this.workspaceGridData.getGrid().x = workspaceGrid.getGrid().x;
                this.workspaceGridData.getGrid().y = workspaceGrid.getGrid().y;
                return;
            }
            if (homeUpData instanceof HomeUpDataSource.ApplistGrid) {
                HomeUpDataSource.ApplistGrid applistGrid = (HomeUpDataSource.ApplistGrid) homeUpData;
                this.applistGridData.getGrid().x = applistGrid.getGrid().x;
                this.applistGridData.getGrid().y = applistGrid.getGrid().y;
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public BasePreferenceDataSource$homeUpDataSource$2(BasePreferenceDataSource basePreferenceDataSource) {
        super(0);
        this.this$0 = basePreferenceDataSource;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final AnonymousClass1 mo181invoke() {
        return new AnonymousClass1(this.this$0);
    }
}
