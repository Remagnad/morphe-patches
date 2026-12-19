package l8;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.RectF;
import android.os.Message;
import android.view.Display;
import android.view.KeyboardShortcutGroup;
import android.view.KeyboardShortcutInfo;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.window.PictureInPictureSurfaceTransaction;
import androidx.activity.i;
import androidx.fragment.app.y;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.transition.RecentsAnimation;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.ShellTransitionManager;
import com.honeyspace.transition.floating.FloatingIconView;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import h8.y2;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class g implements HoneySystemController, LogTag {

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public CommonSettingsDataSource commonSettingsDataSource;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> componentManager;

    @Inject
    public CoroutineDispatcher defaultDispatcher;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f16757e;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f16758h;

    @Inject
    public HoneyScreenManager honeyScreenManager;

    @Inject
    public y2 honeySpaceManagerContainer;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Job f16759i;

    @Inject
    public CoroutineDispatcher immediateDispatcher;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public HoneySystemController.HoneyActivityData f16760j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public WeakReference f16761k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public um.a f16762l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public um.e f16763m;

    @Inject
    public CoroutineDispatcher mainDispatcher;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Job f16764n;

    @Inject
    public HoneySpaceInfo spaceInfo;

    @Inject
    public CoroutineScope spaceScope;

    @Inject
    public ShellTransitionManager transitionManager;

    @Inject
    public g(@ApplicationContext Context context) {
        k.m(context, "context");
        this.f16757e = "HoneySystemControllerImpl";
    }

    public final Activity a() {
        WeakReference<Activity> activity;
        Activity activity2;
        HoneySystemController.HoneyActivityData honeyActivityData = this.f16760j;
        if (honeyActivityData != null && (activity = honeyActivityData.getActivity()) != null && (activity2 = activity.get()) != null) {
            return activity2;
        }
        WeakReference weakReference = this.f16761k;
        return weakReference != null ? (i) weakReference.get() : null;
    }

    public final ShellTransitionManager b() {
        ShellTransitionManager shellTransitionManager = this.transitionManager;
        if (shellTransitionManager != null) {
            return shellTransitionManager;
        }
        k.Z("transitionManager");
        throw null;
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void cancelTrim() {
        LogTagBuildersKt.info(this, "cancelTrim");
        Job job = this.f16764n;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void clear(Context context) {
        WeakReference<Activity> activity;
        WeakReference<Activity> activity2;
        k.m(context, "uiContext");
        Activity activity3 = context instanceof Activity ? (Activity) context : null;
        if (activity3 != null) {
            HoneySystemController.HoneyActivityData honeyActivityData = this.f16760j;
            if (!k.d((honeyActivityData == null || (activity2 = honeyActivityData.getActivity()) == null) ? null : activity2.get(), activity3)) {
                LogTagBuildersKt.warn(this, "already changed activity data: " + activity3);
                if (k.d(this.f16761k, activity3)) {
                    this.f16761k = null;
                    return;
                }
                return;
            }
        }
        LogTagBuildersKt.info(this, "clear");
        ShellTransitionManager shellTransitionManagerB = b();
        HoneySystemController.HoneyActivityData honeyActivityData2 = this.f16760j;
        shellTransitionManagerB.unregisterRemoteTransitions((honeyActivityData2 == null || (activity = honeyActivityData2.getActivity()) == null) ? null : activity.get());
        b().resetStartingWindowListener();
        Job job = this.f16759i;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        CoroutineScope coroutineScope = this.spaceScope;
        if (coroutineScope == null) {
            k.Z("spaceScope");
            throw null;
        }
        CoroutineDispatcher coroutineDispatcher = this.immediateDispatcher;
        if (coroutineDispatcher != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new d(this, context, null), 2, null);
        } else {
            k.Z("immediateDispatcher");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void enableInputConsumer() {
        b().enableInputConsumer();
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void finishGestureTransition(boolean z2, boolean z3) {
        setWillFinishToHome(z2);
        b().finishGestureTransition(z2, z3);
        um.e eVar = this.f16763m;
        if (eVar != null) {
            eVar.invoke(Boolean.FALSE, Boolean.valueOf(z2));
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void finishRunningTransition(HoneySystemController.RunningTransition runningTransition) {
        k.m(runningTransition, "transition");
        b().finishRunningTransition(runningTransition);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final HoneySystemController.HoneyActivityData getActivityData() {
        return this.f16760j;
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final View getCurrentRecentTarget() {
        i iVar;
        Window window;
        WeakReference weakReference = this.f16761k;
        if (weakReference == null || (iVar = (i) weakReference.get()) == null || (window = iVar.getWindow()) == null) {
            return null;
        }
        return window.getDecorView();
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final View getCurrentRootTarget() {
        Window window;
        Activity activityA = a();
        if (activityA == null || (window = activityA.getWindow()) == null) {
            return null;
        }
        return window.getDecorView();
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final PictureInPictureSurfaceTransaction getPipTransaction() {
        return b().getPipTransaction();
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final ThumbnailData getScreenshotTask(int i6) {
        return b().getScreenshotTask(i6);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16757e;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.sdk.HoneySystemController
    public final void init(Context context, Window window) {
        HoneySystemController.HoneyActivityData honeyActivityData;
        Lifecycle lifecycle;
        Lifecycle.State currentState;
        WeakReference<Activity> activity;
        k.m(context, "context");
        k.m(window, "window");
        LogTagBuildersKt.info(this, "init");
        Activity activity2 = context instanceof Activity ? (Activity) context : null;
        if (activity2 == null) {
            throw new IllegalStateException("Invalid Activity".toString());
        }
        HoneySystemController.HoneyActivityData honeyActivityData2 = this.f16760j;
        if (k.d((honeyActivityData2 == null || (activity = honeyActivityData2.getActivity()) == null) ? null : activity.get(), activity2)) {
            throw new ExceptionInInitializerError("already activity was set");
        }
        Display display = context.getDisplay();
        final int i6 = 0;
        this.f16758h = display != null ? display.getDisplayId() : 0;
        LifecycleOwner lifecycleOwner = context instanceof LifecycleOwner ? (LifecycleOwner) context : null;
        final int i10 = 1;
        if ((lifecycleOwner == null || (lifecycle = lifecycleOwner.getLifecycle()) == null || (currentState = lifecycle.getCurrentState()) == null || !currentState.isAtLeast(Lifecycle.State.STARTED)) ? false : true) {
            y2 y2Var = this.honeySpaceManagerContainer;
            if (y2Var == null) {
                k.Z("honeySpaceManagerContainer");
                throw null;
            }
            Display display2 = context.getDisplay();
            WeakReference weakReference = (WeakReference) y2Var.f12912t.get(Integer.valueOf(display2 != null ? display2.getDisplayId() : 0));
            honeyActivityData = weakReference != null ? (HoneySystemController.HoneyActivityData) weakReference.get() : null;
        } else {
            androidx.activity.result.c cVar = (androidx.activity.result.c) activity2;
            androidx.activity.result.d dVarRegisterForActivityResult = cVar.registerForActivityResult(new c.c(), new androidx.activity.result.b(this) { // from class: l8.b

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ g f16747h;

                {
                    this.f16747h = this;
                }

                @Override // androidx.activity.result.b
                public final void b(Object obj) {
                    int i11 = i6;
                    g gVar = this.f16747h;
                    switch (i11) {
                        case 0:
                            androidx.activity.result.a aVar = (androidx.activity.result.a) obj;
                            k.m(gVar, "this$0");
                            LogTagBuildersKt.info(gVar, "Activity Result: code = " + aVar.f672e);
                            y2 y2Var2 = gVar.honeySpaceManagerContainer;
                            if (y2Var2 != null) {
                                y2Var2.getHoneySystemController(gVar.f16758h).onActivityResult(aVar);
                                return;
                            } else {
                                k.Z("honeySpaceManagerContainer");
                                throw null;
                            }
                        default:
                            Map<String, Boolean> map = (Map) obj;
                            k.m(gVar, "this$0");
                            LogTagBuildersKt.info(gVar, "Permission Result");
                            y2 y2Var3 = gVar.honeySpaceManagerContainer;
                            if (y2Var3 == null) {
                                k.Z("honeySpaceManagerContainer");
                                throw null;
                            }
                            HoneySystemController honeySystemController = y2Var3.getHoneySystemController(gVar.f16758h);
                            k.l(map, "it");
                            honeySystemController.onPermissionResult(map);
                            return;
                    }
                }
            });
            k.l(dVarRegisterForActivityResult, "activity as ActivityResu…it)\n                    }");
            androidx.activity.result.d dVarRegisterForActivityResult2 = cVar.registerForActivityResult(new c.b(), new androidx.activity.result.b(this) { // from class: l8.b

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ g f16747h;

                {
                    this.f16747h = this;
                }

                @Override // androidx.activity.result.b
                public final void b(Object obj) {
                    int i11 = i10;
                    g gVar = this.f16747h;
                    switch (i11) {
                        case 0:
                            androidx.activity.result.a aVar = (androidx.activity.result.a) obj;
                            k.m(gVar, "this$0");
                            LogTagBuildersKt.info(gVar, "Activity Result: code = " + aVar.f672e);
                            y2 y2Var2 = gVar.honeySpaceManagerContainer;
                            if (y2Var2 != null) {
                                y2Var2.getHoneySystemController(gVar.f16758h).onActivityResult(aVar);
                                return;
                            } else {
                                k.Z("honeySpaceManagerContainer");
                                throw null;
                            }
                        default:
                            Map<String, Boolean> map = (Map) obj;
                            k.m(gVar, "this$0");
                            LogTagBuildersKt.info(gVar, "Permission Result");
                            y2 y2Var3 = gVar.honeySpaceManagerContainer;
                            if (y2Var3 == null) {
                                k.Z("honeySpaceManagerContainer");
                                throw null;
                            }
                            HoneySystemController honeySystemController = y2Var3.getHoneySystemController(gVar.f16758h);
                            k.l(map, "it");
                            honeySystemController.onPermissionResult(map);
                            return;
                    }
                }
            });
            k.l(dVarRegisterForActivityResult2, "activity as ActivityResu…it)\n                    }");
            honeyActivityData = new HoneySystemController.HoneyActivityData(new WeakReference(activity2), dVarRegisterForActivityResult, null, dVarRegisterForActivityResult2, null, false, 52, null);
        }
        this.f16760j = honeyActivityData;
        if (honeyActivityData != null) {
            y2 y2Var2 = this.honeySpaceManagerContainer;
            if (y2Var2 == null) {
                k.Z("honeySpaceManagerContainer");
                throw null;
            }
            Display display3 = context.getDisplay();
            y2Var2.f12912t.put(Integer.valueOf(display3 != null ? display3.getDisplayId() : 0), new WeakReference(honeyActivityData));
        }
        HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
        if (honeySpaceInfo == null) {
            k.Z("spaceInfo");
            throw null;
        }
        if (!honeySpaceInfo.isDexSpace()) {
            GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                k.Z("globalSettingsDataSource");
                throw null;
            }
            Flow flowOnEach = FlowKt.onEach(globalSettingsDataSource.get(CommonSettingsDataSource.Constants.INSTANCE.getKEY_GLOBAL_SETTING_PORTRAIT_MODE()), new e(this, null));
            CoroutineScope coroutineScope = this.spaceScope;
            if (coroutineScope == null) {
                k.Z("spaceScope");
                throw null;
            }
            this.f16759i = FlowKt.launchIn(flowOnEach, coroutineScope);
        }
        b().registerRemoteTransitions(activity2, ShellTransition.Type.APP_CLOSE);
        b().registerRemoteTransitions(activity2, ShellTransition.Type.RECENTS_CLOSE_REGISTER);
        FloatingIconView.Companion companion = FloatingIconView.Companion;
        Context homeContext = ContextExtensionKt.getHomeContext(context);
        View decorView = window.getDecorView();
        k.k(decorView, "null cannot be cast to non-null type android.view.ViewGroup");
        companion.preLoadIconView(homeContext, (ViewGroup) decorView);
        HoneyScreenManager honeyScreenManager = this.honeyScreenManager;
        if (honeyScreenManager != null) {
            honeyScreenManager.setDimAndBlurAnimEnabled(b().getTransitionParams().getAppTransitionDimAndBlurEnabled());
        } else {
            k.Z("honeyScreenManager");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final boolean isLauncherVisible() {
        Lifecycle lifecycle;
        Lifecycle.State currentState;
        WeakReference<Activity> activity;
        HoneySystemController.HoneyActivityData honeyActivityData = this.f16760j;
        Activity activity2 = (honeyActivityData == null || (activity = honeyActivityData.getActivity()) == null) ? null : activity.get();
        i iVar = activity2 instanceof i ? (i) activity2 : null;
        return (iVar != null && (lifecycle = iVar.getLifecycle()) != null && (currentState = lifecycle.getCurrentState()) != null && currentState.isAtLeast(Lifecycle.State.STARTED)) && !isRunning(HoneySystemController.RunningTransition.APP_LAUNCH);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final boolean isOpenTransitionOnGoing() {
        return b().isOpenTransitionOnGoing();
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final boolean isRecentsActivityStarted() {
        i iVar;
        Lifecycle lifecycle;
        Lifecycle.State currentState;
        WeakReference weakReference = this.f16761k;
        return (weakReference == null || (iVar = (i) weakReference.get()) == null || (lifecycle = iVar.getLifecycle()) == null || (currentState = lifecycle.getCurrentState()) == null || !currentState.isAtLeast(Lifecycle.State.STARTED)) ? false : true;
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final boolean isRecentsVisible() {
        i iVar;
        Lifecycle lifecycle;
        Lifecycle.State currentState;
        WeakReference weakReference = this.f16761k;
        return (weakReference != null && (iVar = (i) weakReference.get()) != null && (lifecycle = iVar.getLifecycle()) != null && (currentState = lifecycle.getCurrentState()) != null && currentState.isAtLeast(Lifecycle.State.STARTED)) && !isRunning(HoneySystemController.RunningTransition.APP_LAUNCH);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final boolean isRunning(HoneySystemController.RunningTransition runningTransition) {
        k.m(runningTransition, "transition");
        int i6 = c.f16748a[runningTransition.ordinal()];
        if (i6 == 1) {
            return b().isRunningGestureTransition();
        }
        if (i6 == 2) {
            return b().isRunningAppLaunchTransition();
        }
        if (i6 == 3) {
            return b().isRunningTaskLaunchTransition();
        }
        if (i6 == 4) {
            return b().isRunningCloseTransition();
        }
        if (i6 == 5) {
            return b().isRunningContentsAnimator();
        }
        throw new y();
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final ActivityOptions makeShellTransitionOptions(ShellTransition.Info info) {
        k.m(info, "info");
        return b().getActivityLaunchOptions(info).getOptions();
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void onActivityResult(androidx.activity.result.a aVar) {
        um.c intentCallback;
        HoneySystemController.HoneyActivityData honeyActivityData = this.f16760j;
        if (honeyActivityData == null || (intentCallback = honeyActivityData.getIntentCallback()) == null) {
            return;
        }
        intentCallback.invoke(aVar);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void onPermissionResult(Map map) {
        um.c permissionCallback;
        k.m(map, "result");
        HoneySystemController.HoneyActivityData honeyActivityData = this.f16760j;
        if (honeyActivityData == null || (permissionCallback = honeyActivityData.getPermissionCallback()) == null) {
            return;
        }
        permissionCallback.invoke(map);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final List onProvideKeyboardShortcuts(Context context, int i6, List list) {
        k.m(context, "context");
        HoneyScreenManager honeyScreenManager = this.honeyScreenManager;
        if (honeyScreenManager == null) {
            k.Z("honeyScreenManager");
            throw null;
        }
        if (honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.HOME) {
            HoneySpaceInfo honeySpaceInfo = this.spaceInfo;
            if (honeySpaceInfo == null) {
                k.Z("spaceInfo");
                throw null;
            }
            if (!honeySpaceInfo.isHomeOnlySpace()) {
                ArrayList arrayList = new ArrayList();
                arrayList.add(new KeyboardShortcutInfo(context.getString(R.string.all_apps_button_label), 29, 2));
                if (!arrayList.isEmpty()) {
                    k.j(list);
                    list.add(new KeyboardShortcutGroup(context.getString(R.string.home_screen), arrayList));
                }
            }
        }
        return list;
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final boolean possibleHomeQuickSwitch() {
        HoneyScreenManager honeyScreenManager = this.honeyScreenManager;
        if (honeyScreenManager != null) {
            return honeyScreenManager.isNormalHomescreen();
        }
        k.Z("honeyScreenManager");
        throw null;
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void requestPermissions(String[] strArr, um.c cVar) {
        k.m(strArr, "permissions");
        k.m(cVar, "resultCallback");
        HoneySystemController.HoneyActivityData honeyActivityData = this.f16760j;
        if (honeyActivityData != null) {
            honeyActivityData.getPermissionLauncher().a(strArr);
            honeyActivityData.setPermissionCallback(cVar);
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void runTheRest(Runnable runnable) {
        k.m(runnable, "rest");
        LogTagBuildersKt.info(this, "runTheRest");
        b().runTheRest(runnable);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void runTrim(Activity activity, int i6) {
        k.m(activity, "activity");
        CoroutineScope coroutineScope = this.spaceScope;
        if (coroutineScope == null) {
            k.Z("spaceScope");
            throw null;
        }
        CoroutineDispatcher coroutineDispatcher = this.defaultDispatcher;
        if (coroutineDispatcher != null) {
            this.f16764n = BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new f(this, activity, i6, null), 2, null);
        } else {
            k.Z("defaultDispatcher");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void setCancelAnimationDelegate() {
        b().setCancelAnimationDelegate();
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void setCloseFloatingTaskbar(um.a aVar) {
        k.m(aVar, "action");
        this.f16762l = aVar;
        HoneyScreenManager honeyScreenManager = this.honeyScreenManager;
        if (honeyScreenManager != null) {
            honeyScreenManager.setCloseFloatingTaskbar(aVar);
        } else {
            k.Z("honeyScreenManager");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void setFinishTaskTransaction(int i6, PictureInPictureSurfaceTransaction pictureInPictureSurfaceTransaction, SurfaceControl surfaceControl) {
        k.m(pictureInPictureSurfaceTransaction, "finishTransaction");
        b().setFinishTaskTransaction(i6, pictureInPictureSurfaceTransaction, surfaceControl);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void setGestureTransitionCallback(um.e eVar) {
        k.m(eVar, "action");
        this.f16763m = eVar;
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void setRecentWallpaper(Bitmap bitmap) {
        i iVar;
        k.m(bitmap, "wallpaper");
        WeakReference weakReference = this.f16761k;
        if (weakReference == null || (iVar = (i) weakReference.get()) == null) {
            return;
        }
        BackgroundManager backgroundManager = this.backgroundManager;
        if (backgroundManager != null) {
            backgroundManager.wallpaperShowAndFadeout(iVar, bitmap);
        } else {
            k.Z("backgroundManager");
            throw null;
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void setRecentsActivity(Activity activity) {
        k.m(activity, "recents");
        this.f16761k = new WeakReference((i) activity);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void setWillFinishToHome(boolean z2) {
        b().setWillFinishToHome(z2);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final boolean shouldShowRequestPermissionRationale(Activity activity, String str) {
        k.m(activity, "activity");
        k.m(str, "permission");
        Object obj = n0.g.f17990a;
        return n0.c.c(activity, str);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startActivity(Intent intent, um.c cVar) {
        androidx.activity.result.d intentLauncher;
        WeakReference<Activity> activity;
        Activity activity2;
        um.a aVar;
        k.m(intent, "intent");
        LogTagBuildersKt.info(this, "startActivity");
        ComponentName component = intent.getComponent();
        if (k.d(component != null ? component.getClassName() : null, "com.android.quickstep.RecentsActivity") && (aVar = this.f16762l) != null) {
            aVar.mo181invoke();
        }
        if (cVar == null) {
            HoneySystemController.HoneyActivityData honeyActivityData = this.f16760j;
            if (honeyActivityData == null || (activity = honeyActivityData.getActivity()) == null || (activity2 = activity.get()) == null) {
                return;
            }
            activity2.startActivity(intent);
            return;
        }
        HoneySystemController.HoneyActivityData honeyActivityData2 = this.f16760j;
        if (honeyActivityData2 != null) {
            honeyActivityData2.setIntentCallback(cVar);
        }
        HoneySystemController.HoneyActivityData honeyActivityData3 = this.f16760j;
        if (honeyActivityData3 == null || (intentLauncher = honeyActivityData3.getIntentLauncher()) == null) {
            return;
        }
        intentLauncher.a(intent);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final boolean startActivityFromRecents(Task.TaskKey taskKey, ActivityOptions activityOptions) {
        k.m(taskKey, "key");
        k.m(activityOptions, "activityOptions");
        return b().startActivityFromRecents(taskKey, activityOptions);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startCloseRecents(ShellTransition.Info info) {
        k.m(info, "info");
        b().startCloseRecents(info);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startCloseTransition(boolean z2, ComponentName componentName, boolean z3, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, float f10, RectF rectF2, Runnable runnable) {
        Activity activityA;
        um.a aVar = this.f16762l;
        if (aVar != null) {
            aVar.mo181invoke();
        }
        ShellTransitionManager shellTransitionManagerB = b();
        if (z2) {
            activityA = a();
        } else {
            WeakReference weakReference = this.f16761k;
            activityA = weakReference != null ? (i) weakReference.get() : null;
        }
        shellTransitionManagerB.startCloseTransition(componentName, z3, activityA, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, rectF, f10, rectF2, runnable);
        um.e eVar = this.f16763m;
        if (eVar != null) {
            eVar.invoke(Boolean.TRUE, Boolean.valueOf(z3));
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startGestureTransition(boolean z2, boolean z3, Intent intent, RecentsAnimation recentsAnimation, boolean z9) {
        WeakReference<Activity> activity;
        Activity activity2;
        Resources resources;
        Configuration configuration;
        k.m(intent, "intent");
        k.m(recentsAnimation, "listener");
        HoneySystemController.HoneyActivityData honeyActivityData = this.f16760j;
        b().startGestureTransition(z2, z3, (honeyActivityData == null || (activity = honeyActivityData.getActivity()) == null || (activity2 = activity.get()) == null || (resources = activity2.getResources()) == null || (configuration = resources.getConfiguration()) == null) ? -1 : configuration.orientation, intent, recentsAnimation, z9);
        um.e eVar = this.f16763m;
        if (eVar != null) {
            eVar.invoke(Boolean.TRUE, Boolean.FALSE);
        }
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startHomeQuickSwitchAnimation(float f10, boolean z2) {
        b().startHomeQuickSwitchAnimation(f10, z2);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startPairActivity(Message message, PairAppsItem pairAppsItem, View view) {
        k.m(message, "message");
        k.m(pairAppsItem, ParserConstants.TAG_ITEM);
        k.m(view, "view");
        b().startPairActivity(message, pairAppsItem, view);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startPipTransition(boolean z2, Map map, um.c cVar) {
        Activity activityA;
        k.m(map, "transitionInfo");
        k.m(cVar, "endCallback");
        ShellTransitionManager shellTransitionManagerB = b();
        if (z2) {
            activityA = a();
        } else {
            WeakReference weakReference = this.f16761k;
            activityA = weakReference != null ? (i) weakReference.get() : null;
        }
        shellTransitionManagerB.startPipTransition(map, activityA, cVar);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startShellTransition(ShellTransition.Info info) {
        k.m(info, "info");
        ShellTransitionManager.startShellTransition$default(b(), info, false, 2, null);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startShellTransitionForShortcut(ShellTransition.Info info, ShortcutItem shortcutItem, boolean z2) {
        k.m(info, "info");
        k.m(shortcutItem, ParserConstants.TAG_ITEM);
        ShellTransitionManager.startShellTransitionForShortcut$default(b(), info, shortcutItem, z2, false, 8, null);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startSplitTask(ShellTransition.TaskInfo taskInfo) {
        k.m(taskInfo, "info");
        b().startSplitTask(taskInfo);
    }

    @Override // com.honeyspace.sdk.HoneySystemController
    public final void startSplitTaskWithoutAnimation(int i6) {
        b().startSplitTaskWithoutAnimation(i6);
    }
}
