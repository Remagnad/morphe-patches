package ll;

import com.android.systemui.shared.launcher.ContextUtils;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.InputConsumerController;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.samsung.android.knox.custom.CustomDeviceManager;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;
import javax.inject.Provider;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TouchInteractionService f17288e;

    public h(TouchInteractionService touchInteractionService) {
        this.f17288e = touchInteractionService;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0047  */
    /* JADX WARN: Code duplicated, block: B:16:0x004d  */
    /* JADX WARN: Code duplicated, block: B:18:0x0051  */
    /* JADX WARN: Code duplicated, block: B:20:0x0057  */
    /* JADX WARN: Code duplicated, block: B:21:0x005d  */
    /* JADX WARN: Code duplicated, block: B:23:0x006a  */
    /* JADX WARN: Code duplicated, block: B:26:0x008a  */
    /* JADX WARN: Code duplicated, block: B:28:0x0090  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        boolean proKioskState;
        TopTaskUseCase topTaskUseCase;
        ActivityManagerWrapper activityManagerWrapper;
        Provider<RoleComponentObserver> provider;
        InputConsumerController recentsAnimationInputConsumer = InputConsumerController.getRecentsAnimationInputConsumer();
        TouchInteractionService touchInteractionService = this.f17288e;
        InputConsumerProxy inputConsumerProxy = touchInteractionService.inputConsumerProxy;
        if (inputConsumerProxy == null) {
            gi.k.Z("inputConsumerProxy");
            throw null;
        }
        inputConsumerProxy.setController(recentsAnimationInputConsumer);
        recentsAnimationInputConsumer.registerInputConsumer();
        touchInteractionService.f8151m = recentsAnimationInputConsumer;
        if (Rune.Companion.getSUPPORT_EXTRA_DISPLAY()) {
            InputConsumerController recentsAnimationInputConsumer2 = InputConsumerController.getRecentsAnimationInputConsumer();
            recentsAnimationInputConsumer2.registerSubDisplayInputConsumer();
            touchInteractionService.f8154p = recentsAnimationInputConsumer2;
        }
        if (ContextUtils.getUserId(touchInteractionService) <= 0) {
            try {
                proKioskState = CustomDeviceManager.getInstance().getProKioskManager().getProKioskState();
            } catch (SecurityException unused) {
                LogTagBuildersKt.info(touchInteractionService, "isProKioskMode, SecurityException");
                proKioskState = false;
            }
            if (proKioskState) {
                LogTagBuildersKt.info(touchInteractionService, "proKioskMode enable");
            } else {
                topTaskUseCase = touchInteractionService.topTaskUseCase;
                if (topTaskUseCase != null) {
                    gi.k.Z("topTaskUseCase");
                    throw null;
                }
                if (topTaskUseCase.isIncludeDialogBeforeLauncher()) {
                    LogTagBuildersKt.info(touchInteractionService, "preloadOverview return: includeDialogBeforeLauncher");
                } else {
                    LogTagBuildersKt.info(touchInteractionService, "preloadOverview");
                    activityManagerWrapper = ActivityManagerWrapper.getInstance();
                    provider = touchInteractionService.roleComponentObserverProvider;
                    if (provider != null) {
                        gi.k.Z("roleComponentObserverProvider");
                        throw null;
                    }
                    activityManagerWrapper.startRecentsActivity(provider.get().getRecentIntent(), 0L, null, null, null);
                    touchInteractionService.b().getTaskViewInteraction().addGestureTaskOverlay();
                }
            }
            return mm.n.f17980a;
        }
        LogTagBuildersKt.info(touchInteractionService, "isProKioskMode, not default user");
        proKioskState = false;
        if (proKioskState) {
            LogTagBuildersKt.info(touchInteractionService, "proKioskMode enable");
        } else {
            topTaskUseCase = touchInteractionService.topTaskUseCase;
            if (topTaskUseCase != null) {
                gi.k.Z("topTaskUseCase");
                throw null;
            }
            if (topTaskUseCase.isIncludeDialogBeforeLauncher()) {
                LogTagBuildersKt.info(touchInteractionService, "preloadOverview return: includeDialogBeforeLauncher");
            } else {
                LogTagBuildersKt.info(touchInteractionService, "preloadOverview");
                activityManagerWrapper = ActivityManagerWrapper.getInstance();
                provider = touchInteractionService.roleComponentObserverProvider;
                if (provider != null) {
                    gi.k.Z("roleComponentObserverProvider");
                    throw null;
                }
                activityManagerWrapper.startRecentsActivity(provider.get().getRecentIntent(), 0L, null, null, null);
                touchInteractionService.b().getTaskViewInteraction().addGestureTaskOverlay();
            }
        }
        return mm.n.f17980a;
    }
}
