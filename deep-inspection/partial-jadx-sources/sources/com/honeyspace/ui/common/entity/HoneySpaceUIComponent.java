package com.honeyspace.ui.common.entity;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.Message;
import android.os.Process;
import android.os.StrictMode;
import android.os.UserHandle;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.Toast;
import com.android.systemui.shared.launcher.ActivityManagerCompat;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.boost.DvfsManager;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.honeyspace.common.reflection.ContextReflection;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.FinderScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.KeyEventActionReceiver;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.LocateAppEventData;
import com.honeyspace.sdk.source.entity.LocateWidgetData;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.bnr.RestoredAppLauncher;
import com.honeyspace.ui.common.dialog.DeletePageDialog;
import com.honeyspace.ui.common.dialog.RemovePairAppsDialog;
import com.honeyspace.ui.common.folderlock.LockConfirmDialog;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.pai.AutoInstallsLayout;
import com.honeyspace.ui.common.quickoption.DeleteFolderDialog;
import com.honeyspace.ui.common.quickoption.DeleteStackedWidgetDialog;
import com.honeyspace.ui.common.util.PackageUtils;
import dagger.hilt.EntryPoints;
import java.io.PrintWriter;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.h;
import mm.n;
import nm.m;
import r9.o;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public abstract class HoneySpaceUIComponent extends ViewModelOwnerHoneySpace implements LogTag {
    private static final String APP_SEARCH = "AppSearch";
    public static final Companion Companion = new Companion(null);
    private static final String ENTER_APPS_SCREEN_GRID = "extra_enter_apps_screen_grid";
    private static final String ENTER_HIDE_APPS = "extra_enter_hide_apps";
    private static final String ENTER_HOME_SCREEN_GRID = "extra_enter_home_screen_grid";
    private static final String ENTER_MINUS_ONE_EDIT_PAGE = "extra_enter_minus_one_edit_page";
    public static final String ENTER_SEARCH_SCREEN = "extra_enter_search_screen";
    private static final String EXTRA_CLOSE_ALL_OPEN_VIEWS = "extra_close_all_open_views";
    private static final String EXTRA_LAUNCHER_ACTION = "sec.android.intent.extra.LAUNCHER_ACTION";
    private static final String FROM_HOME_KEY = "android.intent.extra.FROM_HOME_KEY";
    private static final long GO_TO_WORKSPACE_TAB_DELAY_DURATION_MS = 1000;
    private static final String INTENT_EXTRA_KEY_SEARCH_WIDGET_ITEM = "search_widget_item";
    private static final String KEY_SEARCH_WIDGET_ITEM = "query";
    private static final String KEY_SFINDER_SEARCH_WIDGET_ITEM = "sfinder_search_widget_item";
    private static final String KEY_SFINDER_SEARCH_WIDGET_USER = "sfinder_search_widget_user";
    private static final String KEY_TIPS_SEARCH_WIDGET_ITEM = "tips_search_widget_item";
    private static final String LAUNCHER_ACTION_ALL_APPS = "com.android.launcher2.ALL_APPS";
    private static final String STARTED_FROM_SETTINGS = "activity_started_from_settings";
    private static final String WINDOW_BOUNDS_UPDATE_CHECKER_MESSAGE_FOR_LISTENER = "onApplyWindowInsets";

    @Inject
    public AutoInstallsLayout autoInstallsLayout;

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public BroadcastDispatcher broadcastDispatcher;

    @Inject
    public ExecutorCoroutineDispatcher dbDispatcher;

    @Inject
    public DeviceStatusSource deviceStatusSource;

    @Inject
    public DvfsManager dvfsManager;

    @Inject
    public FolderStyle folderStyle;

    @Inject
    public HoneyActionController honeyActionController;

    @Inject
    public HoneyDataSource honeyDataSource;

    @Inject
    public HoneyFactory honeyFactory;

    @Inject
    public HoneyScreenManager honeyScreenManager;

    @Inject
    public HoneySharedData honeySharedData;

    @Inject
    public HoneySpaceInfo honeySpaceInfo;

    @Inject
    public CoroutineScope honeySpaceScope;

    @Inject
    public ExecutorCoroutineDispatcher honeySpaceSingleDispatcher;

    @Inject
    public HoneySystemController honeySystemController;

    @Inject
    public HoneySystemSource honeySystemSource;

    @Inject
    public ExecutorCoroutineDispatcher inflateDispatcher;
    private HoneyState lastInnerMode;

    @Inject
    public CoroutineDispatcher mainDispatcher;

    @Inject
    public OpenMarketCustomizationOperator omcOperator;

    @Inject
    public QuickOptionUtil quickOptionUtil;

    @Inject
    public RestoredAppLauncher restoredAppLauncher;

    @Inject
    public ShortcutDataSource shortcutDataSource;

    @Inject
    public HoneySystemController systemController;
    private final String tag = "HoneySpaceUIComponent";
    private final List<Honey> honeys = new ArrayList();

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[HoneyScreen.Name.values().length];
            try {
                iArr[HoneyScreen.Name.APPS.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[HoneyScreen.Name.FINDER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$closeSystemDialog$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneySpaceUIComponent$closeSystemDialog$1", f = "HoneySpaceUIComponent.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            ActivityManagerWrapper.getInstance().closeSystemWindows(ActivityManagerWrapper.CLOSE_SYSTEM_WINDOWS_REASON_HOME_KEY);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$goToWorkspaceTab$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneySpaceUIComponent$goToWorkspaceTab$1", f = "HoneySpaceUIComponent.kt", i = {}, l = {678}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02601 extends SuspendLambda implements e {
        int label;

        public C02601(Continuation<? super C02601> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HoneySpaceUIComponent.this.new C02601(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(HoneySpaceUIComponent.this.getHoneySharedData(), "GoToWorkspaceTab");
                if (event != null) {
                    this.label = 1;
                    if (event.emit(nVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02601) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$goToWorkspaceTabWithDelay$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneySpaceUIComponent$goToWorkspaceTabWithDelay$1", f = "HoneySpaceUIComponent.kt", i = {}, l = {671}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02611 extends SuspendLambda implements e {
        int label;

        public C02611(Continuation<? super C02611> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HoneySpaceUIComponent.this.new C02611(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                if (HoneySpaceUIComponent.this.getHoneyScreenManager().getScreen(HoneyScreen.Name.APPS) == null) {
                    this.label = 1;
                    if (DelayKt.delay(1000L, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            HoneySpaceUIComponent.this.goToWorkspaceTab();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02611) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$handleHoneyInnerMode$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneySpaceUIComponent$handleHoneyInnerMode$3", f = "HoneySpaceUIComponent.kt", i = {}, l = {617}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        int label;

        public AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HoneySpaceUIComponent.this.new AnonymousClass3(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(HoneySpaceUIComponent.this.getHoneySharedData(), "EnterMinusOneEditPage");
                if (event != null) {
                    this.label = 1;
                    if (event.emit(nVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$locateWidgetFromIntent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneySpaceUIComponent$locateWidgetFromIntent$1", f = "HoneySpaceUIComponent.kt", i = {}, l = {650}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02621 extends SuspendLambda implements e {
        final /* synthetic */ ComponentKey $componentKey;
        final /* synthetic */ String $text;
        int label;
        final /* synthetic */ HoneySpaceUIComponent this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02621(ComponentKey componentKey, String str, HoneySpaceUIComponent honeySpaceUIComponent, Continuation<? super C02621> continuation) {
            super(2, continuation);
            this.$componentKey = componentKey;
            this.$text = str;
            this.this$0 = honeySpaceUIComponent;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C02621(this.$componentKey, this.$text, this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                LocateWidgetData locateWidgetData = new LocateWidgetData(this.$componentKey, this.$text);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(this.this$0.getHoneySharedData(), "LocateWidget");
                if (event != null) {
                    this.label = 1;
                    if (event.emit(locateWidgetData, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02621) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$onCreate$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02631 extends k implements um.f {
        public C02631() {
            super(3);
        }

        @Override // um.f
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
            invoke((Context) obj, (Intent) obj2, obj3);
            return n.f17980a;
        }

        public final void invoke(Context context, Intent intent, Object obj) {
            gi.k.m(context, "context");
            if (intent == null) {
                intent = PackageUtils.INSTANCE.makeLaunchIntent(obj, HoneySpaceUIComponent.this.getOmcOperator(), HoneySpaceUIComponent.this.getAutoInstallsLayout(), HoneySpaceUIComponent.this.getRestoredAppLauncher(), context instanceof Activity ? (Activity) context : null);
            }
            if (intent != null) {
                HoneySpaceUIComponent honeySpaceUIComponent = HoneySpaceUIComponent.this;
                ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                Display display = context.getDisplay();
                activityOptionsMakeBasic.setLaunchDisplayId(display != null ? display.getDisplayId() : 0);
                activityOptionsMakeBasic.setPendingIntentBackgroundActivityStartMode(1);
                new ActivityOptionsReflection().setResumedAffordanceAnimation(activityOptionsMakeBasic);
                if (!(obj instanceof ShortcutItem)) {
                    if (obj instanceof AppItem) {
                        new ContextReflection().startActivityAsUser(context, intent, activityOptionsMakeBasic.toBundle(), ((AppItem) obj).getComponent().getUser());
                    }
                } else {
                    ShortcutItem shortcutItem = (ShortcutItem) obj;
                    if (shortcutItem.isDeepShortcut()) {
                        honeySpaceUIComponent.startShortcutNoAnim(context, shortcutItem);
                    } else {
                        context.startActivity(intent, activityOptionsMakeBasic.toBundle());
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$onCreate$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements e {
        public AnonymousClass2() {
            super(2);
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke(obj, (View) obj2);
            return n.f17980a;
        }

        public final void invoke(Object obj, View view) {
            gi.k.m(view, "view");
            Intent intentMakeLaunchIntent = PackageUtils.INSTANCE.makeLaunchIntent(obj, HoneySpaceUIComponent.this.getOmcOperator(), HoneySpaceUIComponent.this.getAutoInstallsLayout(), HoneySpaceUIComponent.this.getRestoredAppLauncher(), HoneySpaceUIComponent.this.getActivity(view.getContext()));
            if (intentMakeLaunchIntent != null) {
                HoneySpaceUIComponent honeySpaceUIComponent = HoneySpaceUIComponent.this;
                honeySpaceUIComponent.getDvfsManager().boostAppLaunch(intentMakeLaunchIntent);
                if (!(obj instanceof AppItem)) {
                    if (obj instanceof ShortcutItem) {
                        honeySpaceUIComponent.startShortcut((ShortcutItem) obj, view, intentMakeLaunchIntent);
                        return;
                    }
                    return;
                }
                AppItem appItem = (AppItem) obj;
                if (IconState.Companion.isPromisedState(appItem.getIconState().getValue())) {
                    intentMakeLaunchIntent.addFlags(268435456);
                    view.getContext().startActivity(intentMakeLaunchIntent);
                } else if (appItem.getIconState().getValue() == IconState.SD_CARD_UNMOUNTED) {
                    Context context = view.getContext();
                    gi.k.l(context, "view.context");
                    honeySpaceUIComponent.showAppLauncherFailedToastFromSdUnmount(context);
                } else if (JankWrapper.INSTANCE.getCurrentCuj() != JankWrapper.CUJ.APP_LAUNCH_FROM_ICON) {
                    honeySpaceUIComponent.startAppShellTransition(appItem, view, intentMakeLaunchIntent);
                }
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$onCreate$3, reason: invalid class name and case insensitive filesystem */
    public static final class C02643 extends k implements um.f {
        public C02643() {
            super(3);
        }

        @Override // um.f
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
            invoke((Message) obj, (PairAppsItem) obj2, (View) obj3);
            return n.f17980a;
        }

        public final void invoke(Message message, PairAppsItem pairAppsItem, View view) {
            gi.k.m(message, "message");
            gi.k.m(pairAppsItem, ParserConstants.TAG_ITEM);
            gi.k.m(view, "view");
            if (HoneySpaceUIComponent.this.getDeviceStatusSource().isCoverState(true) && message.getData().getInt(PairAppsItem.CHILD_COUNT, -1) > 2) {
                LogTagBuildersKt.info(HoneySpaceUIComponent.this, "triple apps is not supported in cover display");
            } else if (ActivityManagerCompat.supportsMultiWindow(view.getContext())) {
                HoneySpaceUIComponent.this.getSystemController().startPairActivity(message, pairAppsItem, view);
            } else {
                LogTagBuildersKt.info(HoneySpaceUIComponent.this, "multi window is not support");
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$onCreate$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneySpaceUIComponent$onCreate$4", f = "HoneySpaceUIComponent.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements e {
        int label;

        public AnonymousClass4(Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HoneySpaceUIComponent.this.new AnonymousClass4(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            LogTagBuildersKt.info(HoneySpaceUIComponent.this, "reset icon cache");
            HoneySpaceUIComponent.this.refresh(1);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(n nVar, Continuation<? super n> continuation) {
            return ((AnonymousClass4) create(nVar, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$onCreate$5, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneySpaceUIComponent$onCreate$5", f = "HoneySpaceUIComponent.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass5 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass5(Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass5 anonymousClass5 = HoneySpaceUIComponent.this.new AnonymousClass5(continuation);
            anonymousClass5.L$0 = obj;
            return anonymousClass5;
        }

        @Override // um.e
        public final Object invoke(Intent intent, Continuation<? super n> continuation) {
            return ((AnonymousClass5) create(intent, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            String stringExtra = ((Intent) this.L$0).getStringExtra("reason");
            LogTagBuildersKt.info(HoneySpaceUIComponent.this, "received close system dialog reason=" + stringExtra);
            if (gi.k.d(stringExtra, "recentapps") ? true : gi.k.d(stringExtra, ActivityManagerWrapper.CLOSE_SYSTEM_WINDOWS_REASON_HOME_KEY)) {
                HoneySpaceUIComponent honeySpaceUIComponent = HoneySpaceUIComponent.this;
                gi.k.l(stringExtra, "reason");
                honeySpaceUIComponent.closeHomeDialog(stringExtra);
            }
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.entity.HoneySpaceUIComponent$supportSearchAppByFinder$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.entity.HoneySpaceUIComponent$supportSearchAppByFinder$1", f = "HoneySpaceUIComponent.kt", i = {}, l = {663}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02651 extends SuspendLambda implements e {
        final /* synthetic */ ComponentName $cn;
        final /* synthetic */ UserHandle $userHandle;
        int label;
        final /* synthetic */ HoneySpaceUIComponent this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02651(UserHandle userHandle, ComponentName componentName, HoneySpaceUIComponent honeySpaceUIComponent, Continuation<? super C02651> continuation) {
            super(2, continuation);
            this.$userHandle = userHandle;
            this.$cn = componentName;
            this.this$0 = honeySpaceUIComponent;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C02651(this.$userHandle, this.$cn, this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MutableSharedFlow event;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                UserHandle userHandle = this.$userHandle;
                LocateAppEventData locateAppEventData = userHandle != null ? new LocateAppEventData(this.$cn, userHandle) : null;
                if (locateAppEventData != null && (event = HoneySharedDataKt.getEvent(this.this$0.getHoneySharedData(), "LocateApp")) != null) {
                    this.label = 1;
                    if (event.emit(locateAppEventData, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02651) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closeHomeDialog(String str) {
        if (!gi.k.d(ActivityManagerWrapper.CLOSE_SYSTEM_WINDOWS_REASON_HOME_KEY, str) && QuickOptionUtil.Companion.isShowQuickOption()) {
            getQuickOptionUtil().close();
        }
        DeleteFolderDialog.Companion.closeDialog();
        DeletePageDialog.Companion.closeDialog();
        RemovePairAppsDialog.Companion.closeDialog();
        DeleteStackedWidgetDialog.Companion.closeDialog();
    }

    private final void closeSystemDialog(Intent intent) {
        if (intent.getBooleanExtra(EXTRA_CLOSE_ALL_OPEN_VIEWS, true)) {
            BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), null, null, new AnonymousClass1(null), 3, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsets compose$lambda$9(HoneySpaceUIComponent honeySpaceUIComponent, ViewGroup viewGroup, View view, WindowInsets windowInsets) {
        gi.k.m(honeySpaceUIComponent, "this$0");
        gi.k.m(viewGroup, "$rootView");
        Context context = viewGroup.getChildAt(0).getContext();
        gi.k.l(context, "rootView.getChildAt(0).context");
        gi.k.l(windowInsets, "windowInsets");
        return honeySpaceUIComponent.onApplyWindowInsets(context, windowInsets);
    }

    public static /* synthetic */ Object compose$suspendImpl(HoneySpaceUIComponent honeySpaceUIComponent, ViewGroup viewGroup, byte[] bArr, Bundle bundle, Continuation<? super n> continuation) {
        Context context;
        FolderStyle folderStyle = honeySpaceUIComponent.getFolderStyle();
        Resources resources = viewGroup.getContext().getResources();
        gi.k.l(resources, "rootView.context.resources");
        folderStyle.initBackgroundData(resources);
        View childAt = viewGroup.getChildAt(0);
        if (childAt != null && (context = childAt.getContext()) != null) {
            honeySpaceUIComponent.getWindowBounds(context).update(context);
        }
        viewGroup.setOnApplyWindowInsetsListener(new o(2, honeySpaceUIComponent, viewGroup));
        return n.f17980a;
    }

    private final void finishRunningContentsAnim() {
        HoneySystemController honeySystemController = getHoneySystemController();
        HoneySystemController.RunningTransition runningTransition = HoneySystemController.RunningTransition.CONTENT;
        if (honeySystemController.isRunning(runningTransition)) {
            LogTagBuildersKt.info(this, "finishRunningContentsAnim");
            getHoneySystemController().finishRunningTransition(runningTransition);
        }
    }

    private final Honey getChild(HoneyScreen.Name name) {
        List<Honey> list = this.honeys;
        ArrayList<HoneyScreen> arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyScreen) {
                arrayList.add(obj);
            }
        }
        for (HoneyScreen honeyScreen : arrayList) {
            if (honeyScreen.getName() == name) {
                if (honeyScreen instanceof Honey) {
                    return (Honey) honeyScreen;
                }
                return null;
            }
        }
        return null;
    }

    private final boolean getHasActiveDialog() {
        return DeletePageDialog.Companion.isDialogActive() || DeleteFolderDialog.Companion.isDialogActive() || RemovePairAppsDialog.Companion.isDialogActive() || DeleteStackedWidgetDialog.Companion.isDialogActive() || LockConfirmDialog.Companion.isDialogActive();
    }

    private final WindowBounds getWindowBounds(Context context) {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(ContextExtensionKt.getHomeContext(context));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void goToWorkspaceTab() {
        BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), null, null, new C02601(null), 3, null);
    }

    private final Job goToWorkspaceTabWithDelay() {
        return BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), null, null, new C02611(null), 3, null);
    }

    private final boolean handleHoneyInnerMode(Intent intent) {
        if (intent.getBooleanExtra(ENTER_SEARCH_SCREEN, false)) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode enter search");
            getHoneyScreenManager().gotoScreen(FinderScreen.Normal.INSTANCE);
            if (this.honeys.size() > 0) {
                List<Honey> list = this.honeys;
                ArrayList arrayList = new ArrayList();
                for (Object obj : list) {
                    if (obj instanceof KeyEventActionReceiver) {
                        arrayList.add(obj);
                    }
                }
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    ((KeyEventActionReceiver) it.next()).onSearchKeyClick();
                }
            }
        } else if (intent.getBooleanExtra(ENTER_HOME_SCREEN_GRID, false)) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode home grid");
            getHoneyScreenManager().gotoScreen(HomeScreen.Grid.INSTANCE);
        } else if (intent.getBooleanExtra(ENTER_APPS_SCREEN_GRID, false)) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode apps grid");
            getHoneyScreenManager().gotoScreen(AppScreen.Grid.INSTANCE);
        } else if (intent.getBooleanExtra(ENTER_HIDE_APPS, false)) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode hide grid");
            getHoneyScreenManager().gotoScreen(HomeScreen.AppPicker.INSTANCE);
        } else if (intent.hasExtra("sfinder_search_widget_item")) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode finder search widget");
            String string = intent.getStringExtra("sfinder_search_widget_item").toString();
            UserHandle userHandleMyUserHandle = (UserHandle) intent.getParcelableExtra("sfinder_search_widget_user");
            if (userHandleMyUserHandle == null) {
                userHandleMyUserHandle = Process.myUserHandle();
            }
            gi.k.l(userHandleMyUserHandle, "user");
            locateWidgetFromIntent(new ComponentKey(string, userHandleMyUserHandle), null);
        } else if (intent.hasExtra(KEY_TIPS_SEARCH_WIDGET_ITEM)) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode tips search widget");
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(intent.getStringExtra(KEY_TIPS_SEARCH_WIDGET_ITEM).toString());
            if (componentNameUnflattenFromString != null) {
                ComponentName componentName = new ComponentName(componentNameUnflattenFromString.getPackageName(), com.honeyspace.ui.common.parser.a.j(componentNameUnflattenFromString.getPackageName(), "."));
                UserHandle userHandleSemOf = UserHandle.semOf(0);
                gi.k.l(userHandleSemOf, "semOf(0)");
                locateWidgetFromIntent(new ComponentKey(componentName, userHandleSemOf), null);
            }
        } else if (intent.hasExtra(KEY_SEARCH_WIDGET_ITEM) && intent.hasExtra("search_widget_item")) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode search widget");
            locateWidgetFromIntent(null, intent.getStringExtra(KEY_SEARCH_WIDGET_ITEM));
        } else if (intent.getBooleanExtra(ENTER_MINUS_ONE_EDIT_PAGE, false)) {
            LogTagBuildersKt.info(this, "handleIntent, EnterMinusOneEditPage");
            getHoneyScreenManager().gotoScreen(HomeScreen.Edit.INSTANCE);
            BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), null, null, new AnonymousClass3(null), 3, null);
        } else if (isLaunchAllAppsAction(intent)) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode launch all apps");
            getHoneyScreenManager().gotoScreen(AppScreen.Normal.INSTANCE);
        } else if (isLaunchAllAppsWorkTabAction(intent)) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode launch work tab");
            goToWorkspaceTabWithDelay();
        } else if (supportSearchAppByFinder(intent)) {
            LogTagBuildersKt.info(this, "handleHoneyInnerMode search app");
        } else {
            if (!isAlreadyOnHomescreenNomralDuringAppTransition()) {
                return false;
            }
            LogTagBuildersKt.info(this, "handleHoneyInnerMode during app transition");
        }
        return true;
    }

    private final boolean handleKeyPolicy(Intent intent) {
        if (!intent.getBooleanExtra(FROM_HOME_KEY, false) || this.honeys.size() <= 0) {
            return false;
        }
        List<Honey> list = this.honeys;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof KeyEventActionReceiver) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((KeyEventActionReceiver) it.next()).onHomeKeyClick();
        }
        Honey child = getChild(HoneyScreen.Name.HOME);
        if (child == null) {
            return true;
        }
        if (!child.getView().hasWindowFocus() && !getHasActiveDialog()) {
            getHoneyScreenManager().gotoScreen(HomeScreen.Normal.INSTANCE);
            return true;
        }
        JankWrapper.INSTANCE.begin(child, JankWrapper.CUJ.CLOSE_ALL_APPS_TO_HOME);
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(getHoneyScreenManager(), HomeScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 300L, 1.0f, 58, null);
        return true;
    }

    private final boolean isAlreadyOnHomescreenNomralDuringAppTransition() {
        return getHoneyScreenManager().isFinalStateTo(HomeScreen.Normal.INSTANCE) && getHoneyScreenManager().isAppTransitioning();
    }

    private final boolean isDisabledShortcut(ShortcutItem shortcutItem, Context context) {
        ShortcutInfo shortcutInfo;
        ShortcutKey shortcutKey = ShortcutKey.Companion.getShortcutKey(shortcutItem.getIntent(), shortcutItem.getUser());
        if (shortcutKey == null || (shortcutInfo = getShortcutDataSource().getShortcutInfo(shortcutKey)) == null || shortcutInfo.isEnabled()) {
            return false;
        }
        CharSequence disabledMessage = shortcutInfo.getDisabledMessage();
        Toast.makeText(context, !(disabledMessage == null || disabledMessage.length() == 0) ? shortcutInfo.getDisabledMessage() : context.getResources().getString(R.string.app_disabled), 1).show();
        return true;
    }

    private final boolean isLaunchAllAppsAction(Intent intent) {
        String stringExtra = intent.getStringExtra(EXTRA_LAUNCHER_ACTION);
        LogTagBuildersKt.info(this, "isLaunchAllAppsAction() action: " + stringExtra + ", isHomeOnly: " + getHoneySpaceInfo().isHomeOnlySpace() + ", currentHoneyScreen: " + getHoneyScreenManager().getCurrentHoneyScreen());
        if (!gi.k.d(LAUNCHER_ACTION_ALL_APPS, stringExtra) || getHoneySpaceInfo().isHomeOnlySpace() || getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS) {
            return (!gi.k.d("android.intent.action.ALL_APPS", intent.getAction()) || getHoneySpaceInfo().isHomeOnlySpace() || getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS) ? false : true;
        }
        return true;
    }

    private final boolean isLaunchAllAppsWorkTabAction(Intent intent) {
        return gi.k.d("android.intent.action.SHOW_WORK_APPS", intent.getAction());
    }

    private final void locateWidgetFromIntent(ComponentKey componentKey, String str) {
        BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), null, null, new C02621(componentKey, str, this, null), 3, null);
    }

    private final ShellTransition.Info makeShellTransitionInfo(ShortcutItem shortcutItem, View view, Intent intent) {
        ShellTransition.Info icon = new ShellTransition.Info(shortcutItem.getId()).setType(ShellTransition.Type.APP_LAUNCH).setTargetView(view).setIcon(shortcutItem.getIcon().getValue());
        IconStyle value = shortcutItem.getStyle().getValue();
        return icon.setIconSize(value != null ? value.getIconSize() : 0).setIntent(intent).setUser(shortcutItem.getUser());
    }

    private final WindowInsets onApplyWindowInsets(Context context, WindowInsets windowInsets) throws IllegalAccessException, InvocationTargetException {
        WindowBounds windowBounds = getWindowBounds(context);
        if (windowBounds.needToUpdate(context, windowInsets, WindowInsets.Type.systemBars(), windowBounds.getInsets(), WINDOW_BOUNDS_UPDATE_CHECKER_MESSAGE_FOR_LISTENER)) {
            windowBounds.update(context, windowInsets);
            List<Honey> list = this.honeys;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                if (obj instanceof HoneyPot) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                ((HoneyPot) it.next()).onUpdateWindowBounds();
            }
        }
        return windowInsets;
    }

    private final void setLastInnerMode() {
        if (getHoneyScreenManager().isOpenFolderMode()) {
            this.lastInnerMode = null;
            return;
        }
        HoneyScreen screen = getHoneyScreenManager().getScreen(getHoneyScreenManager().getCurrentHoneyScreen());
        HoneyState currentHoneyState = screen != null ? screen.getCurrentHoneyState() : null;
        if (getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS) {
            currentHoneyState = gi.k.d(currentHoneyState, AppScreen.Grid.INSTANCE) ? null : AppScreen.Normal.INSTANCE;
        }
        this.lastInnerMode = currentHoneyState;
        LogTagBuildersKt.info(this, "setLastInnerMode = " + currentHoneyState);
    }

    private final void showAppLauncherFailedToast(Context context) {
        Toast.makeText(context, R.string.app_disabled, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showAppLauncherFailedToastFromSdUnmount(Context context) {
        Toast.makeText(context, R.string.app_not_available, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startAppShellTransition(AppItem appItem, View view, Intent intent) {
        HoneySystemController systemController = getSystemController();
        ShellTransition.Info icon = new ShellTransition.Info(appItem.getId()).setType(ShellTransition.Type.APP_LAUNCH).setTargetView(view).setIcon(appItem.getIcon().getValue());
        IconStyle value = appItem.getStyle().getValue();
        systemController.startShellTransition(icon.setIconSize(value != null ? value.getIconSize() : 0).setIntent(intent).setUser(appItem.getComponent().getUser()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startShortcut(ShortcutItem shortcutItem, View view, Intent intent) {
        Object objN;
        if (IconState.Companion.isPromisedState(shortcutItem.getIconState().getValue())) {
            return;
        }
        Context context = view.getContext();
        gi.k.l(context, "view.context");
        if (isDisabledShortcut(shortcutItem, context)) {
            return;
        }
        StrictMode.VmPolicy vmPolicy = StrictMode.getVmPolicy();
        try {
            StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().detectAll().penaltyLog().build());
            if (shortcutItem.isDeepShortcut()) {
                LogTagBuildersKt.info(this, "launch deep shortcut " + shortcutItem.getIntent().getComponent());
                if (shortcutItem.getIconState().getValue() == IconState.USER_LOCKED) {
                    Context context2 = view.getContext();
                    gi.k.l(context2, "view.context");
                    showAppLauncherFailedToast(context2);
                } else {
                    HoneySystemController.DefaultImpls.startShellTransitionForShortcut$default(getSystemController(), makeShellTransitionInfo(shortcutItem, view, intent), shortcutItem, false, 4, null);
                }
            } else {
                LogTagBuildersKt.info(this, "launch legacy shortcut " + shortcutItem.getIntent().getComponent());
                try {
                    getSystemController().startShellTransitionForShortcut(makeShellTransitionInfo(shortcutItem, view, intent), shortcutItem, false);
                    objN = n.f17980a;
                } catch (Throwable th2) {
                    objN = a.n(th2);
                }
                Throwable thA = h.a(objN);
                if (thA != null) {
                    LogTagBuildersKt.info(this, "failed to launch legacy shortcut " + thA);
                }
            }
            StrictMode.setVmPolicy(vmPolicy);
        } catch (Throwable th3) {
            StrictMode.setVmPolicy(vmPolicy);
            throw th3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startShortcutNoAnim(Context context, ShortcutItem shortcutItem) {
        LogTagBuildersKt.info(this, "launch deep shortcut " + shortcutItem.getIntent().getComponent());
        try {
            if (shortcutItem.getIconState().getValue() == IconState.USER_LOCKED) {
                showAppLauncherFailedToast(context);
            } else {
                LauncherApps launcherApps = (LauncherApps) context.getSystemService(LauncherApps.class);
                String str = shortcutItem.getIntent().getPackage();
                if (str == null) {
                    str = "";
                }
                launcherApps.startShortcut(str, shortcutItem.getShortcutId(), shortcutItem.getIntent().getSourceBounds(), null, shortcutItem.getUser());
            }
        } catch (ActivityNotFoundException e3) {
            LogTagBuildersKt.info(this, "fail to start deep shortcut - " + e3);
        } catch (IllegalStateException e10) {
            LogTagBuildersKt.info(this, "fail to start deep shortcut - " + e10);
        }
    }

    private final boolean supportSearchAppByFinder(Intent intent) {
        ComponentName componentNameUnflattenFromString;
        String stringExtra = intent.getStringExtra(APP_SEARCH);
        if (stringExtra == null || (componentNameUnflattenFromString = ComponentName.unflattenFromString(stringExtra)) == null) {
            return false;
        }
        UserHandle userHandleMyUserHandle = (UserHandle) intent.getParcelableExtra("android.intent.extra.USER");
        if (userHandleMyUserHandle == null) {
            userHandleMyUserHandle = Process.myUserHandle();
        }
        BuildersKt__Builders_commonKt.launch$default(getHoneySpaceScope(), null, null, new C02651(userHandleMyUserHandle, componentNameUnflattenFromString, this, null), 3, null);
        return true;
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public void clearHoney() {
        setLastInnerMode();
        Iterator<T> it = this.honeys.iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).onDestroy();
        }
        this.honeys.clear();
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public Object compose(ViewGroup viewGroup, byte[] bArr, Bundle bundle, Continuation<? super n> continuation) {
        return compose$suspendImpl(this, viewGroup, bArr, bundle, continuation);
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public void configurationChanged(Context context, Configuration configuration, int i6, boolean z2) {
        gi.k.m(context, "uiContext");
        gi.k.m(configuration, "newConfig");
        if (isUIModeChanged(i6)) {
            onUiModeChanged(context);
        }
        List<Honey> list = this.honeys;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyScreen) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyScreen) it.next()).configurationChanged(configuration, i6, z2);
        }
    }

    public final Honey createHoney(HoneyInfo honeyInfo, HoneyData honeyData) {
        gi.k.m(honeyInfo, "honeyInfo");
        gi.k.m(honeyData, "honeyData");
        Honey honeyCreate$default = HoneyFactory.DefaultImpls.create$default(getHoneyFactory(), honeyInfo, honeyData, null, 4, null);
        if (honeyCreate$default == null) {
            return null;
        }
        this.honeys.add(honeyCreate$default);
        return honeyCreate$default;
    }

    public void dump(String str, PrintWriter printWriter, boolean z2, List<? extends Honey> list) {
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        gi.k.m(list, "honeys");
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public void enterAnimationComplete() {
    }

    public final Activity getActivity(Context context) {
        if (context != null && (context instanceof ContextWrapper)) {
            return context instanceof Activity ? (Activity) context : getActivity(((ContextWrapper) context).getBaseContext());
        }
        return null;
    }

    public final AutoInstallsLayout getAutoInstallsLayout() {
        AutoInstallsLayout autoInstallsLayout = this.autoInstallsLayout;
        if (autoInstallsLayout != null) {
            return autoInstallsLayout;
        }
        gi.k.Z("autoInstallsLayout");
        throw null;
    }

    public final BackgroundManager getBackgroundManager() {
        BackgroundManager backgroundManager = this.backgroundManager;
        if (backgroundManager != null) {
            return backgroundManager;
        }
        gi.k.Z("backgroundManager");
        throw null;
    }

    public final BroadcastDispatcher getBroadcastDispatcher() {
        BroadcastDispatcher broadcastDispatcher = this.broadcastDispatcher;
        if (broadcastDispatcher != null) {
            return broadcastDispatcher;
        }
        gi.k.Z("broadcastDispatcher");
        throw null;
    }

    public final ExecutorCoroutineDispatcher getDbDispatcher() {
        ExecutorCoroutineDispatcher executorCoroutineDispatcher = this.dbDispatcher;
        if (executorCoroutineDispatcher != null) {
            return executorCoroutineDispatcher;
        }
        gi.k.Z("dbDispatcher");
        throw null;
    }

    public final DeviceStatusSource getDeviceStatusSource() {
        DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
        if (deviceStatusSource != null) {
            return deviceStatusSource;
        }
        gi.k.Z("deviceStatusSource");
        throw null;
    }

    public final DvfsManager getDvfsManager() {
        DvfsManager dvfsManager = this.dvfsManager;
        if (dvfsManager != null) {
            return dvfsManager;
        }
        gi.k.Z("dvfsManager");
        throw null;
    }

    public final FolderStyle getFolderStyle() {
        FolderStyle folderStyle = this.folderStyle;
        if (folderStyle != null) {
            return folderStyle;
        }
        gi.k.Z("folderStyle");
        throw null;
    }

    @Override // com.honeyspace.ui.common.entity.ViewModelOwnerHoneySpace, com.honeyspace.sdk.HoneySpace
    public View getHomeView() {
        HoneyScreenManager honeyScreenManager = getHoneyScreenManager();
        HoneyScreen.Name name = HoneyScreen.Name.HOME;
        Object screen = honeyScreenManager.getScreen(name);
        if (screen == null) {
            LogTagBuildersKt.info(this, "home screen is null while getting home preview");
            return null;
        }
        if (getHoneyScreenManager().isEditHomescreen() || (getHoneyScreenManager().getCurrentHoneyScreen() == name && getHoneyScreenManager().isOpenFolderMode())) {
            LogTagBuildersKt.info(this, "invalid state while getting home preview");
            return null;
        }
        HoneyPot honeyPot = screen instanceof HoneyPot ? (HoneyPot) screen : null;
        if (honeyPot == null) {
            return null;
        }
        if (honeyPot.getHasChangedToNormalWhileHomeIsNotShown()) {
            LogTagBuildersKt.info(this, "return null as state has changed to normal while home view is not shown");
            return null;
        }
        LogTagBuildersKt.info(this, "show current home view");
        return honeyPot.getRootView();
    }

    public final HoneyActionController getHoneyActionController() {
        HoneyActionController honeyActionController = this.honeyActionController;
        if (honeyActionController != null) {
            return honeyActionController;
        }
        gi.k.Z("honeyActionController");
        throw null;
    }

    public final HoneyDataSource getHoneyDataSource() {
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        if (honeyDataSource != null) {
            return honeyDataSource;
        }
        gi.k.Z("honeyDataSource");
        throw null;
    }

    public final HoneyFactory getHoneyFactory() {
        HoneyFactory honeyFactory = this.honeyFactory;
        if (honeyFactory != null) {
            return honeyFactory;
        }
        gi.k.Z("honeyFactory");
        throw null;
    }

    public final HoneyScreenManager getHoneyScreenManager() {
        HoneyScreenManager honeyScreenManager = this.honeyScreenManager;
        if (honeyScreenManager != null) {
            return honeyScreenManager;
        }
        gi.k.Z("honeyScreenManager");
        throw null;
    }

    public final HoneySharedData getHoneySharedData() {
        HoneySharedData honeySharedData = this.honeySharedData;
        if (honeySharedData != null) {
            return honeySharedData;
        }
        gi.k.Z("honeySharedData");
        throw null;
    }

    public final HoneySpaceInfo getHoneySpaceInfo() {
        HoneySpaceInfo honeySpaceInfo = this.honeySpaceInfo;
        if (honeySpaceInfo != null) {
            return honeySpaceInfo;
        }
        gi.k.Z("honeySpaceInfo");
        throw null;
    }

    public final CoroutineScope getHoneySpaceScope() {
        CoroutineScope coroutineScope = this.honeySpaceScope;
        if (coroutineScope != null) {
            return coroutineScope;
        }
        gi.k.Z("honeySpaceScope");
        throw null;
    }

    public final ExecutorCoroutineDispatcher getHoneySpaceSingleDispatcher() {
        ExecutorCoroutineDispatcher executorCoroutineDispatcher = this.honeySpaceSingleDispatcher;
        if (executorCoroutineDispatcher != null) {
            return executorCoroutineDispatcher;
        }
        gi.k.Z("honeySpaceSingleDispatcher");
        throw null;
    }

    public final HoneySystemController getHoneySystemController() {
        HoneySystemController honeySystemController = this.honeySystemController;
        if (honeySystemController != null) {
            return honeySystemController;
        }
        gi.k.Z("honeySystemController");
        throw null;
    }

    public final HoneySystemSource getHoneySystemSource() {
        HoneySystemSource honeySystemSource = this.honeySystemSource;
        if (honeySystemSource != null) {
            return honeySystemSource;
        }
        gi.k.Z("honeySystemSource");
        throw null;
    }

    public final List<Honey> getHoneys() {
        return this.honeys;
    }

    public final ExecutorCoroutineDispatcher getInflateDispatcher() {
        ExecutorCoroutineDispatcher executorCoroutineDispatcher = this.inflateDispatcher;
        if (executorCoroutineDispatcher != null) {
            return executorCoroutineDispatcher;
        }
        gi.k.Z("inflateDispatcher");
        throw null;
    }

    public final String getLastScreenType() {
        LogTagBuildersKt.info(this, "getLastScreenType: " + this.lastInnerMode);
        HoneyState honeyState = this.lastInnerMode;
        HoneyScreen.Name screenName = honeyState != null ? honeyState.getScreenName() : null;
        int i6 = screenName == null ? -1 : WhenMappings.$EnumSwitchMapping$0[screenName.ordinal()];
        if (i6 == 1) {
            return HoneyType.APP_SCREEN.getType();
        }
        if (i6 != 2) {
            return null;
        }
        return HoneyType.FINDER.getType();
    }

    public final CoroutineDispatcher getMainDispatcher() {
        CoroutineDispatcher coroutineDispatcher = this.mainDispatcher;
        if (coroutineDispatcher != null) {
            return coroutineDispatcher;
        }
        gi.k.Z("mainDispatcher");
        throw null;
    }

    public final OpenMarketCustomizationOperator getOmcOperator() {
        OpenMarketCustomizationOperator openMarketCustomizationOperator = this.omcOperator;
        if (openMarketCustomizationOperator != null) {
            return openMarketCustomizationOperator;
        }
        gi.k.Z("omcOperator");
        throw null;
    }

    public final QuickOptionUtil getQuickOptionUtil() {
        QuickOptionUtil quickOptionUtil = this.quickOptionUtil;
        if (quickOptionUtil != null) {
            return quickOptionUtil;
        }
        gi.k.Z("quickOptionUtil");
        throw null;
    }

    public final RestoredAppLauncher getRestoredAppLauncher() {
        RestoredAppLauncher restoredAppLauncher = this.restoredAppLauncher;
        if (restoredAppLauncher != null) {
            return restoredAppLauncher;
        }
        gi.k.Z("restoredAppLauncher");
        throw null;
    }

    public final ShortcutDataSource getShortcutDataSource() {
        ShortcutDataSource shortcutDataSource = this.shortcutDataSource;
        if (shortcutDataSource != null) {
            return shortcutDataSource;
        }
        gi.k.Z("shortcutDataSource");
        throw null;
    }

    public final HoneySystemController getSystemController() {
        HoneySystemController honeySystemController = this.systemController;
        if (honeySystemController != null) {
            return honeySystemController;
        }
        gi.k.Z("systemController");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void goToLastInnerMode() {
        HoneyState honeyState = this.lastInnerMode;
        if (honeyState != null) {
            LogTagBuildersKt.info(this, "goToLastInnerMode = " + honeyState);
            getHoneyScreenManager().gotoScreen(honeyState);
        }
        this.lastInnerMode = null;
    }

    public final boolean isUIModeChanged(int i6) {
        return (i6 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0;
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public void onActivityResult(ActivityResultInfo activityResultInfo) {
        gi.k.m(activityResultInfo, "activityResultInfo");
        List<Honey> list = this.honeys;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyScreen) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyScreen) it.next()).onActivityResult(activityResultInfo);
        }
    }

    @Override // com.honeyspace.ui.common.entity.ViewModelOwnerHoneySpace, com.honeyspace.sdk.HoneySpace
    public void onCreate() {
        getHoneyActionController().setStartActivity(new C02631());
        getHoneyActionController().setStartShellTransition(new AnonymousClass2());
        getHoneyActionController().setStartPairActivity(new C02643());
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(getHoneySystemSource().getIconSource().getIconCacheReset(), new AnonymousClass4(null)), getMainDispatcher()), getHoneySpaceScope());
        FlowKt.launchIn(FlowKt.onEach(getBroadcastDispatcher().invoke("android.intent.action.CLOSE_SYSTEM_DIALOGS"), new AnonymousClass5(null)), getHoneySpaceScope());
    }

    @Override // com.honeyspace.ui.common.entity.ViewModelOwnerHoneySpace, com.honeyspace.sdk.HoneySpace
    public void onDestroy() {
        super.onDestroy();
        clearHoney();
        CoroutineScopeKt.cancel$default(getHoneySpaceScope(), null, 1, null);
        getInflateDispatcher().close();
        getHoneySpaceSingleDispatcher().close();
        getDbDispatcher().close();
        getHoneyDataSource().close();
        finishRunningContentsAnim();
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public void onNewIntent(Intent intent) {
        if (intent != null) {
            LogTagBuildersKt.info(this, "onNewIntent() intent: " + intent);
            closeSystemDialog(intent);
            if (!handleHoneyInnerMode(intent)) {
                handleKeyPolicy(intent);
            } else if (QuickOptionUtil.Companion.isShowQuickOption()) {
                getQuickOptionUtil().close();
            }
        }
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public void onSaveInstanceState(Bundle bundle) {
        gi.k.m(bundle, "outState");
        Honey child = getChild(getHoneyScreenManager().getCurrentHoneyScreen());
        if (child != null) {
            HoneyScreen honeyScreen = child instanceof HoneyScreen ? (HoneyScreen) child : null;
            if (honeyScreen != null) {
                LogTagBuildersKt.info(this, "onSaveInstanceState honeyScreen=" + honeyScreen);
                honeyScreen.onSaveInstanceState(bundle);
            }
        }
    }

    public final void onUiModeChanged(Context context) {
        gi.k.m(context, "uiContext");
        FolderStyle folderStyle = getFolderStyle();
        Resources resources = context.getResources();
        gi.k.l(resources, "uiContext.resources");
        folderStyle.initBackgroundData(resources);
    }

    public void refresh(int i6) {
        if (i6 == 1) {
            LiveIconSupplier.Companion.clearIconMap();
        }
        List<Honey> list = this.honeys;
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).refresh(i6);
        }
    }

    public final void setAutoInstallsLayout(AutoInstallsLayout autoInstallsLayout) {
        gi.k.m(autoInstallsLayout, "<set-?>");
        this.autoInstallsLayout = autoInstallsLayout;
    }

    public final void setBackgroundManager(BackgroundManager backgroundManager) {
        gi.k.m(backgroundManager, "<set-?>");
        this.backgroundManager = backgroundManager;
    }

    public final void setBroadcastDispatcher(BroadcastDispatcher broadcastDispatcher) {
        gi.k.m(broadcastDispatcher, "<set-?>");
        this.broadcastDispatcher = broadcastDispatcher;
    }

    public final void setDbDispatcher(ExecutorCoroutineDispatcher executorCoroutineDispatcher) {
        gi.k.m(executorCoroutineDispatcher, "<set-?>");
        this.dbDispatcher = executorCoroutineDispatcher;
    }

    public final void setDeviceStatusSource(DeviceStatusSource deviceStatusSource) {
        gi.k.m(deviceStatusSource, "<set-?>");
        this.deviceStatusSource = deviceStatusSource;
    }

    public final void setDvfsManager(DvfsManager dvfsManager) {
        gi.k.m(dvfsManager, "<set-?>");
        this.dvfsManager = dvfsManager;
    }

    public final void setFolderStyle(FolderStyle folderStyle) {
        gi.k.m(folderStyle, "<set-?>");
        this.folderStyle = folderStyle;
    }

    public final void setHoneyActionController(HoneyActionController honeyActionController) {
        gi.k.m(honeyActionController, "<set-?>");
        this.honeyActionController = honeyActionController;
    }

    public final void setHoneyDataSource(HoneyDataSource honeyDataSource) {
        gi.k.m(honeyDataSource, "<set-?>");
        this.honeyDataSource = honeyDataSource;
    }

    public final void setHoneyFactory(HoneyFactory honeyFactory) {
        gi.k.m(honeyFactory, "<set-?>");
        this.honeyFactory = honeyFactory;
    }

    public final void setHoneyScreenManager(HoneyScreenManager honeyScreenManager) {
        gi.k.m(honeyScreenManager, "<set-?>");
        this.honeyScreenManager = honeyScreenManager;
    }

    public final void setHoneySharedData(HoneySharedData honeySharedData) {
        gi.k.m(honeySharedData, "<set-?>");
        this.honeySharedData = honeySharedData;
    }

    public final void setHoneySpaceInfo(HoneySpaceInfo honeySpaceInfo) {
        gi.k.m(honeySpaceInfo, "<set-?>");
        this.honeySpaceInfo = honeySpaceInfo;
    }

    public final void setHoneySpaceScope(CoroutineScope coroutineScope) {
        gi.k.m(coroutineScope, "<set-?>");
        this.honeySpaceScope = coroutineScope;
    }

    public final void setHoneySpaceSingleDispatcher(ExecutorCoroutineDispatcher executorCoroutineDispatcher) {
        gi.k.m(executorCoroutineDispatcher, "<set-?>");
        this.honeySpaceSingleDispatcher = executorCoroutineDispatcher;
    }

    public final void setHoneySystemController(HoneySystemController honeySystemController) {
        gi.k.m(honeySystemController, "<set-?>");
        this.honeySystemController = honeySystemController;
    }

    public final void setHoneySystemSource(HoneySystemSource honeySystemSource) {
        gi.k.m(honeySystemSource, "<set-?>");
        this.honeySystemSource = honeySystemSource;
    }

    public final void setInflateDispatcher(ExecutorCoroutineDispatcher executorCoroutineDispatcher) {
        gi.k.m(executorCoroutineDispatcher, "<set-?>");
        this.inflateDispatcher = executorCoroutineDispatcher;
    }

    public final void setMainDispatcher(CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(coroutineDispatcher, "<set-?>");
        this.mainDispatcher = coroutineDispatcher;
    }

    public final void setOmcOperator(OpenMarketCustomizationOperator openMarketCustomizationOperator) {
        gi.k.m(openMarketCustomizationOperator, "<set-?>");
        this.omcOperator = openMarketCustomizationOperator;
    }

    public final void setQuickOptionUtil(QuickOptionUtil quickOptionUtil) {
        gi.k.m(quickOptionUtil, "<set-?>");
        this.quickOptionUtil = quickOptionUtil;
    }

    public final void setRestoredAppLauncher(RestoredAppLauncher restoredAppLauncher) {
        gi.k.m(restoredAppLauncher, "<set-?>");
        this.restoredAppLauncher = restoredAppLauncher;
    }

    public final void setShortcutDataSource(ShortcutDataSource shortcutDataSource) {
        gi.k.m(shortcutDataSource, "<set-?>");
        this.shortcutDataSource = shortcutDataSource;
    }

    public final void setSystemController(HoneySystemController honeySystemController) {
        gi.k.m(honeySystemController, "<set-?>");
        this.systemController = honeySystemController;
    }

    @Override // com.honeyspace.sdk.HoneySpace
    public void dump(String str, PrintWriter printWriter, boolean z2) {
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        dump(str, printWriter, z2, m.W0(this.honeys));
    }
}
