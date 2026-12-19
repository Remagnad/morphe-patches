package com.honeyspace.gesture.usecase;

import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.gesture.inputconsumer.RecentsAnimationState;
import com.honeyspace.gesture.repository.navigation.NavigationRepository;
import com.honeyspace.gesture.repository.settings.SettingsRepository;
import com.honeyspace.gesture.repository.systemui.SystemUiRepository;
import com.honeyspace.gesture.repository.task.TaskStackRepository;
import com.honeyspace.gesture.repository.taskbar.TaskbarRepository;
import com.honeyspace.gesture.repository.taskchanger.TaskChangerRepository;
import com.honeyspace.sdk.NaviMode;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class SystemGestureUseCase implements SystemUiState {
    private final NavigationRepository navigationRepository;
    private final SettingsRepository settingsRepository;
    private final SystemUiRepository systemUiRepository;
    private final TaskChangerRepository taskChangerRepository;
    private final TaskStackRepository taskStackRepository;
    private final TaskbarRepository taskbarRepository;

    @Inject
    public SystemGestureUseCase(SystemUiRepository systemUiRepository, SettingsRepository settingsRepository, TaskStackRepository taskStackRepository, NavigationRepository navigationRepository, TaskbarRepository taskbarRepository, TaskChangerRepository taskChangerRepository) {
        k.m(systemUiRepository, "systemUiRepository");
        k.m(settingsRepository, "settingsRepository");
        k.m(taskStackRepository, "taskStackRepository");
        k.m(navigationRepository, "navigationRepository");
        k.m(taskbarRepository, "taskbarRepository");
        k.m(taskChangerRepository, "taskChangerRepository");
        this.systemUiRepository = systemUiRepository;
        this.settingsRepository = settingsRepository;
        this.taskStackRepository = taskStackRepository;
        this.navigationRepository = navigationRepository;
        this.taskbarRepository = taskbarRepository;
        this.taskChangerRepository = taskChangerRepository;
    }

    private final boolean enabledGesturesInGameOnImmersiveMode() {
        return isImmersiveMode() && isGameDoubleSwipeEnable() && this.settingsRepository.getShowGameFloatingIcon();
    }

    private final boolean isGameDoubleSwipeEnable() {
        return isGameToolsShowing() && this.settingsRepository.getEnabledGameDoubleSwipe();
    }

    private final boolean isTaskbarEnabled() {
        return this.settingsRepository.getTaskbarEnabled();
    }

    public final boolean canStartSystemGesture(boolean z2) {
        return new RecentsAnimationState(this, this.taskStackRepository.getTaskListFrozen(), this.taskChangerRepository.getEnableGestureInFullScreen(), enabledGesturesInGameOnImmersiveMode(), this.navigationRepository.getCurrentMode() == NaviMode.S_GESTURE, z2).canStartSystemGesture();
    }

    public final boolean canStartSystemGestureOnExtraDisplay() {
        return ((!isNavbarGone() && this.navigationRepository.getCurrentMode() == NaviMode.THREE_BUTTON) || isImmersiveMode() || isQuickSettingsExpanded()) ? false : true;
    }

    public final boolean canStartWithNavHidden() {
        return new RecentsAnimationState(this, this.taskStackRepository.getTaskListFrozen(), this.taskChangerRepository.getEnableGestureInFullScreen(), enabledGesturesInGameOnImmersiveMode(), this.navigationRepository.getCurrentMode() == NaviMode.S_GESTURE, false, 32, null).canStartWithNavHidden();
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isAccessibilityMenuAvailable() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), 16L);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isAccessibilityMenuShortcutAvailable() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), 32L);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isAllowGestureIgnoringBarVisibility() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_ALLOW_GESTURE_IGNORING_BAR_VISIBILITY);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isBackDisabled() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_BACK_DISABLED);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isBlockGesturesInGame() {
        return isGameDoubleSwipeEnable() && !this.settingsRepository.getShowGameFloatingIcon();
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isBubblesExpanded() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED);
    }

    public final boolean isDefaultKeyOrder() {
        return this.settingsRepository.getNavigationbarKeyOrder();
    }

    public final boolean isDisableQuickSwitch() {
        return (this.navigationRepository.gestureHintEnabled() || this.settingsRepository.getNavigationbarSwitchAppsWhenHintHidden()) ? false : true;
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isGameToolsShowing() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_GAME_TOOLS_SHOWING);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isHomeDisabled() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), 256L);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isImeShowing() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_IME_SHOWING);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isImmersiveMode() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), 2L);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isKeyguardShowingOccluded() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), 512L);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isNavbarGone() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_NAV_BAR_VIS_GONE);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isNotificationPanelExpanded() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), 4L);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isOverviewDisabled() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), 128L);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isQuickSettingsExpanded() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_QUICK_SETTINGS_EXPANDED);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isRequestedSystemKey() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_REQUESTED_RECENT_KEY) || SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_REQUESTED_HOME_KEY);
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isScreenPinningActive() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), 1L);
    }

    public final boolean isShowNavigationForSubscreen() {
        return this.settingsRepository.getShowNavigationForSubscreen();
    }

    public final boolean isSysUiOverlayShown() {
        return (isBubblesExpanded() && !isNotificationPanelExpanded()) || isSystemUiDialogShowing();
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public boolean isSystemUiDialogShowing() {
        return SystemGestureUseCaseKt.has(this.systemUiRepository.getSystemUiFlags(), QuickStepContract.SYSUI_STATE_DIALOG_SHOWING);
    }

    public final boolean isTouchAndHoldToSearchEnabled() {
        return this.settingsRepository.getTouchAndHoldToSearch();
    }

    public final boolean isTwoFingerGestureEnabled() {
        return this.settingsRepository.getOpenInSplitScreenView();
    }

    @Override // com.honeyspace.gesture.usecase.SystemUiState
    public void showGameToolsFloatingIcon() {
        this.settingsRepository.setShowGameFloatingIcon(true);
    }

    public final int taskbarSize() {
        if (isTaskbarEnabled()) {
            return this.taskbarRepository.getTaskbarSize();
        }
        return 0;
    }
}
