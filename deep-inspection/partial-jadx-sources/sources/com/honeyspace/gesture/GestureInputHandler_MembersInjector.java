package com.honeyspace.gesture;

import com.honeyspace.common.boost.TaskBooster;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.gesture.datasource.MinusOnePageSource;
import com.honeyspace.gesture.hint.GestureHintHelper;
import com.honeyspace.gesture.inputconsumer.InputConsumerFactory;
import com.honeyspace.gesture.inputproxy.InputMonitorProxy;
import com.honeyspace.gesture.keyinject.KeyInjector;
import com.honeyspace.gesture.recentinteraction.RecentInteraction;
import com.honeyspace.gesture.recentinteraction.TaskViewInteraction;
import com.honeyspace.gesture.repository.systemui.SystemUiRepository;
import com.honeyspace.gesture.session.AnimationSession;
import com.honeyspace.gesture.session.SettledListener;
import com.honeyspace.gesture.utils.Vibrator;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.transition.datasource.RefreshRateSource;
import dagger.MembersInjector;
import g5.d;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class GestureInputHandler_MembersInjector implements MembersInjector<GestureInputHandler> {
    private final Provider<AnimationSession> animationSessionProvider;
    private final Provider<InputMonitorProxy> extraInputMonitorProvider;
    private final Provider<GestureHintHelper> gestureHintHelperProvider;
    private final Provider<InputConsumerFactory> inputConsumerFactoryProvider;
    private final Provider<InputMonitorProxy> inputMonitorProvider;
    private final Provider<KeyInjector> keyInjectorProvider;
    private final Provider<MinusOnePageSource> minusOnePageSourceProvider;
    private final Provider<RecentInteraction> recentInteractionProvider;
    private final Provider<d> recentTasksProvider;
    private final Provider<RefreshRateSource> refreshRateSourceProvider;
    private final Provider<SettledListener> settledListenerProvider;
    private final Provider<HoneySpaceUtility> spaceUtilityProvider;
    private final Provider<SystemUiProxy> systemUiProxyProvider;
    private final Provider<SystemUiRepository> systemUiRepositoryProvider;
    private final Provider<TaskBooster> taskBoosterProvider;
    private final Provider<TaskViewInteraction> taskViewInteractionProvider;
    private final Provider<Vibrator> vibratorProvider;

    public GestureInputHandler_MembersInjector(Provider<InputMonitorProxy> provider, Provider<InputMonitorProxy> provider2, Provider<InputConsumerFactory> provider3, Provider<SystemUiProxy> provider4, Provider<SystemUiRepository> provider5, Provider<TaskBooster> provider6, Provider<AnimationSession> provider7, Provider<TaskViewInteraction> provider8, Provider<RecentInteraction> provider9, Provider<HoneySpaceUtility> provider10, Provider<RefreshRateSource> provider11, Provider<MinusOnePageSource> provider12, Provider<GestureHintHelper> provider13, Provider<KeyInjector> provider14, Provider<Vibrator> provider15, Provider<SettledListener> provider16, Provider<d> provider17) {
        this.inputMonitorProvider = provider;
        this.extraInputMonitorProvider = provider2;
        this.inputConsumerFactoryProvider = provider3;
        this.systemUiProxyProvider = provider4;
        this.systemUiRepositoryProvider = provider5;
        this.taskBoosterProvider = provider6;
        this.animationSessionProvider = provider7;
        this.taskViewInteractionProvider = provider8;
        this.recentInteractionProvider = provider9;
        this.spaceUtilityProvider = provider10;
        this.refreshRateSourceProvider = provider11;
        this.minusOnePageSourceProvider = provider12;
        this.gestureHintHelperProvider = provider13;
        this.keyInjectorProvider = provider14;
        this.vibratorProvider = provider15;
        this.settledListenerProvider = provider16;
        this.recentTasksProvider = provider17;
    }

    public static MembersInjector<GestureInputHandler> create(Provider<InputMonitorProxy> provider, Provider<InputMonitorProxy> provider2, Provider<InputConsumerFactory> provider3, Provider<SystemUiProxy> provider4, Provider<SystemUiRepository> provider5, Provider<TaskBooster> provider6, Provider<AnimationSession> provider7, Provider<TaskViewInteraction> provider8, Provider<RecentInteraction> provider9, Provider<HoneySpaceUtility> provider10, Provider<RefreshRateSource> provider11, Provider<MinusOnePageSource> provider12, Provider<GestureHintHelper> provider13, Provider<KeyInjector> provider14, Provider<Vibrator> provider15, Provider<SettledListener> provider16, Provider<d> provider17) {
        return new GestureInputHandler_MembersInjector(provider, provider2, provider3, provider4, provider5, provider6, provider7, provider8, provider9, provider10, provider11, provider12, provider13, provider14, provider15, provider16, provider17);
    }

    public static void injectAnimationSessionProvider(GestureInputHandler gestureInputHandler, Provider<AnimationSession> provider) {
        gestureInputHandler.animationSessionProvider = provider;
    }

    public static void injectExtraInputMonitor(GestureInputHandler gestureInputHandler, InputMonitorProxy inputMonitorProxy) {
        gestureInputHandler.extraInputMonitor = inputMonitorProxy;
    }

    public static void injectGestureHintHelper(GestureInputHandler gestureInputHandler, GestureHintHelper gestureHintHelper) {
        gestureInputHandler.gestureHintHelper = gestureHintHelper;
    }

    public static void injectInputConsumerFactory(GestureInputHandler gestureInputHandler, InputConsumerFactory inputConsumerFactory) {
        gestureInputHandler.inputConsumerFactory = inputConsumerFactory;
    }

    public static void injectInputMonitor(GestureInputHandler gestureInputHandler, InputMonitorProxy inputMonitorProxy) {
        gestureInputHandler.inputMonitor = inputMonitorProxy;
    }

    public static void injectKeyInjector(GestureInputHandler gestureInputHandler, KeyInjector keyInjector) {
        gestureInputHandler.keyInjector = keyInjector;
    }

    public static void injectMinusOnePageSource(GestureInputHandler gestureInputHandler, MinusOnePageSource minusOnePageSource) {
        gestureInputHandler.minusOnePageSource = minusOnePageSource;
    }

    public static void injectRecentInteractionProvider(GestureInputHandler gestureInputHandler, Provider<RecentInteraction> provider) {
        gestureInputHandler.recentInteractionProvider = provider;
    }

    public static void injectRecentTasks(GestureInputHandler gestureInputHandler, d dVar) {
        gestureInputHandler.recentTasks = dVar;
    }

    public static void injectRefreshRateSource(GestureInputHandler gestureInputHandler, RefreshRateSource refreshRateSource) {
        gestureInputHandler.refreshRateSource = refreshRateSource;
    }

    public static void injectSettledListener(GestureInputHandler gestureInputHandler, SettledListener settledListener) {
        gestureInputHandler.settledListener = settledListener;
    }

    public static void injectSpaceUtilityProvider(GestureInputHandler gestureInputHandler, Provider<HoneySpaceUtility> provider) {
        gestureInputHandler.spaceUtilityProvider = provider;
    }

    public static void injectSystemUiProxy(GestureInputHandler gestureInputHandler, SystemUiProxy systemUiProxy) {
        gestureInputHandler.systemUiProxy = systemUiProxy;
    }

    public static void injectSystemUiRepository(GestureInputHandler gestureInputHandler, SystemUiRepository systemUiRepository) {
        gestureInputHandler.systemUiRepository = systemUiRepository;
    }

    public static void injectTaskBooster(GestureInputHandler gestureInputHandler, TaskBooster taskBooster) {
        gestureInputHandler.taskBooster = taskBooster;
    }

    public static void injectTaskViewInteraction(GestureInputHandler gestureInputHandler, TaskViewInteraction taskViewInteraction) {
        gestureInputHandler.taskViewInteraction = taskViewInteraction;
    }

    public static void injectVibrator(GestureInputHandler gestureInputHandler, Vibrator vibrator) {
        gestureInputHandler.vibrator = vibrator;
    }

    @Override // dagger.MembersInjector
    public void injectMembers(GestureInputHandler gestureInputHandler) {
        injectInputMonitor(gestureInputHandler, this.inputMonitorProvider.get());
        injectExtraInputMonitor(gestureInputHandler, this.extraInputMonitorProvider.get());
        injectInputConsumerFactory(gestureInputHandler, this.inputConsumerFactoryProvider.get());
        injectSystemUiProxy(gestureInputHandler, this.systemUiProxyProvider.get());
        injectSystemUiRepository(gestureInputHandler, this.systemUiRepositoryProvider.get());
        injectTaskBooster(gestureInputHandler, this.taskBoosterProvider.get());
        injectAnimationSessionProvider(gestureInputHandler, this.animationSessionProvider);
        injectTaskViewInteraction(gestureInputHandler, this.taskViewInteractionProvider.get());
        injectRecentInteractionProvider(gestureInputHandler, this.recentInteractionProvider);
        injectSpaceUtilityProvider(gestureInputHandler, this.spaceUtilityProvider);
        injectRefreshRateSource(gestureInputHandler, this.refreshRateSourceProvider.get());
        injectMinusOnePageSource(gestureInputHandler, this.minusOnePageSourceProvider.get());
        injectGestureHintHelper(gestureInputHandler, this.gestureHintHelperProvider.get());
        injectKeyInjector(gestureInputHandler, this.keyInjectorProvider.get());
        injectVibrator(gestureInputHandler, this.vibratorProvider.get());
        injectSettledListener(gestureInputHandler, this.settledListenerProvider.get());
        injectRecentTasks(gestureInputHandler, this.recentTasksProvider.get());
    }
}
