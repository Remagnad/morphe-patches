package com.sec.android.app.launcher.globalgesture;

import android.content.Intent;
import android.os.IBinder;
import androidx.lifecycle.LifecycleOwnerKt;
import com.android.systemui.shared.system.InputChannelCompat;
import com.android.systemui.shared.system.InputConsumerController;
import com.android.systemui.shared.system.InputMonitorCompat;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.core.repository.e1;
import com.honeyspace.gesture.GestureInputHandler;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OverviewEventSource;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.AndroidEntryPoint;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import ll.a;
import ll.f;
import ll.k;
import ll.m;
import ll.o;
import ll.s;
import ll.t;
import t8.u;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class TouchInteractionService extends a implements LogTag {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f8147q = 0;

    @Inject
    public GestureInputHandler gestureInputHandler;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    @Inject
    public InputConsumerProxy inputConsumerProxy;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f8148j = "TouchInteractionService";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public InputMonitorCompat f8149k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public InputChannelCompat.InputEventReceiver f8150l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public InputConsumerController f8151m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public InputMonitorCompat f8152n;

    @Inject
    public NavigationModeSource naviModeSource;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public InputChannelCompat.InputEventReceiver f8153o;

    @Inject
    public OverviewEventHandler overviewEventHandler;

    @Inject
    public OverviewEventSource overviewEventSource;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public InputConsumerController f8154p;

    @Inject
    public Provider<RoleComponentObserver> roleComponentObserverProvider;

    @Inject
    public u tisBinder;

    @Inject
    public TopTaskUseCase topTaskUseCase;

    @Inject
    public e1 tracker;

    @Inject
    public UserUnlockSource userUnlockSource;

    public TouchInteractionService() {
        LifecycleOwnerKt.getLifecycleScope(this).launchWhenCreated(new f(this, null));
        LifecycleOwnerKt.getLifecycleScope(this).launchWhenCreated(new k(this, null));
        LifecycleOwnerKt.getLifecycleScope(this).launchWhenCreated(new m(this, null));
        LifecycleOwnerKt.getLifecycleScope(this).launchWhenCreated(new o(this, null));
        LifecycleOwnerKt.getLifecycleScope(this).launchWhenCreated(new s(this, null));
    }

    public final void a(String str) {
        LogTagBuildersKt.info(this, "disposeEventHandlers, reason : ".concat(str));
        InputChannelCompat.InputEventReceiver inputEventReceiver = this.f8150l;
        if (inputEventReceiver != null) {
            inputEventReceiver.dispose();
        }
        InputMonitorCompat inputMonitorCompat = this.f8149k;
        if (inputMonitorCompat != null) {
            inputMonitorCompat.dispose();
        }
        InputChannelCompat.InputEventReceiver inputEventReceiver2 = this.f8153o;
        if (inputEventReceiver2 != null) {
            inputEventReceiver2.dispose();
        }
        InputMonitorCompat inputMonitorCompat2 = this.f8152n;
        if (inputMonitorCompat2 != null) {
            inputMonitorCompat2.dispose();
        }
    }

    public final GestureInputHandler b() {
        GestureInputHandler gestureInputHandler = this.gestureInputHandler;
        if (gestureInputHandler != null) {
            return gestureInputHandler;
        }
        gi.k.Z("gestureInputHandler");
        throw null;
    }

    public final TaskbarController c() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this), SingletonEntryPoint.class)).getHoneySpaceUtility().getTaskBarController(0);
    }

    public final UserUnlockSource d() {
        UserUnlockSource userUnlockSource = this.userUnlockSource;
        if (userUnlockSource != null) {
            return userUnlockSource;
        }
        gi.k.Z("userUnlockSource");
        throw null;
    }

    @Override // android.app.Service
    public final void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        gi.k.m(fileDescriptor, "fd");
        gi.k.m(printWriter, "pw");
        gi.k.m(strArr, "args");
        printWriter.println("Input state:");
        printWriter.println("  inputMonitorCompat=" + this.f8149k);
        printWriter.println("  inputEventReceiver=" + this.f8150l);
        b().dump(printWriter, strArr);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8148j;
    }

    @Override // androidx.lifecycle.LifecycleService, android.app.Service
    public final IBinder onBind(Intent intent) {
        gi.k.m(intent, "intent");
        super.onBind(intent);
        LogTagBuildersKt.info(this, "Touch service connected");
        u uVar = this.tisBinder;
        if (uVar != null) {
            return uVar;
        }
        gi.k.Z("tisBinder");
        throw null;
    }

    @Override // ll.a, androidx.lifecycle.LifecycleService, android.app.Service
    public final void onCreate() {
        super.onCreate();
        LogTagBuildersKt.info(this, "onCreate");
        b().init(LifecycleOwnerKt.getLifecycleScope(this));
    }

    @Override // androidx.lifecycle.LifecycleService, android.app.Service
    public final void onDestroy() {
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new t(this, null), 3, null);
        if (d().getUserUnlocked().getValue().booleanValue()) {
            InputConsumerController inputConsumerController = this.f8151m;
            if (inputConsumerController != null) {
                InputConsumerProxy inputConsumerProxy = this.inputConsumerProxy;
                if (inputConsumerProxy == null) {
                    gi.k.Z("inputConsumerProxy");
                    throw null;
                }
                InputConsumerController controller = inputConsumerProxy.getController();
                if (controller != null) {
                    controller.setInputListener(null);
                }
                InputConsumerProxy inputConsumerProxy2 = this.inputConsumerProxy;
                if (inputConsumerProxy2 == null) {
                    gi.k.Z("inputConsumerProxy");
                    throw null;
                }
                inputConsumerProxy2.setController(null);
                inputConsumerController.unregisterInputConsumer();
            }
            InputConsumerController inputConsumerController2 = this.f8154p;
            if (inputConsumerController2 != null) {
                inputConsumerController2.unregisterSubDisplayInputConsumer();
            }
            c().destroy();
            Provider<RoleComponentObserver> provider = this.roleComponentObserverProvider;
            if (provider == null) {
                gi.k.Z("roleComponentObserverProvider");
                throw null;
            }
            provider.get().unregisterUpdateRoleComponentsListener();
        }
        a("TouchInteractionService onDestroy()");
        u uVar = this.tisBinder;
        if (uVar == null) {
            gi.k.Z("tisBinder");
            throw null;
        }
        uVar.Y();
        super.onDestroy();
        LogTagBuildersKt.info(this, "onDestroy");
    }
}
