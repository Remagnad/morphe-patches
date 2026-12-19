package com.honeyspace.ui.common;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.app.Notification;
import android.content.Context;
import android.content.pm.ShortcutInfo;
import android.graphics.PointF;
import android.os.UserHandle;
import android.os.UserManager;
import android.service.notification.StatusBarNotification;
import android.view.Display;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.plugin.PluginContextWrapper;
import com.honeyspace.common.ui.window.AlignedPanelWindow;
import com.honeyspace.common.ui.window.PanelWindow;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.DeepShortcut;
import com.honeyspace.sdk.quickoption.DragListener;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.quickoption.NotificationManager;
import com.honeyspace.ui.common.quickoption.QuickOptionAnimationCreator;
import com.honeyspace.ui.common.quickoption.QuickOptionLayoutInfo;
import com.honeyspace.ui.common.quickoption.QuickOptionLoggerHelper;
import com.honeyspace.ui.common.quickoption.QuickOptionPanelWindow;
import com.honeyspace.ui.common.quickoption.QuickOptionPopup;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.EditLockPopup;
import com.honeyspace.ui.common.util.PopupAnchorInfoUtils;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CancellationException;
import java.util.stream.Stream;
import java.util.stream.StreamSupport;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.MainCoroutineDispatcher;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import nm.o;
import u4.o0;
import u4.p0;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class QuickOptionUtilImpl implements QuickOptionUtil, LogTag {
    private final BackgroundUtils backgroundUtils;
    private final CommonSettingsDataSource commonSettingsDataSource;
    private QuickOptionPopup container;
    private final Context context;
    private View currentView;
    private final DisableCandidateAppCache disableCandidateAppCache;
    private final PointF downTouchPos;
    private final PointF downTouchRawPos;
    private BaseItem dragItem;
    private DragListener dragListener;
    private int dragPosition;
    private View dragView;
    private boolean fromFolder;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final HoneyScreenManager honeyScreenManager;
    private final HoneySharedData honeySharedData;
    private PointF newDownTouchPos;
    private final NotificationManager notificationManager;
    private QuickOptionPanelWindow panel;
    private HoneyPot pot;
    private final SALogging saLogging;
    private final CoroutineScope scope;
    private ViewGroup screen;
    private final ShortcutDataSource shortcutDataSource;
    private Job starDragJob;
    private final int startDragThreshold;
    private final String tag;
    private boolean touchPressed;
    private final mm.d userManager$delegate;
    private final mm.d windowBounds$delegate;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m146invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m146invoke() {
            QuickOptionUtilImpl quickOptionUtilImpl = QuickOptionUtilImpl.this;
            LogTagBuildersKt.info(quickOptionUtilImpl, "onStartDrag " + quickOptionUtilImpl.honeyScreenManager.getCurrentHoneyScreen());
            if (QuickOptionUtilImpl.this.honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.APPS || QuickOptionUtilImpl.this.honeyScreenManager.isDexAppsPanelOpen()) {
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(QuickOptionUtilImpl.this.honeyScreenManager, HomeScreen.Drag.INSTANCE, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
            }
            QuickOptionUtilImpl.this.close();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements um.a {
        public AnonymousClass2() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m147invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m147invoke() {
            QuickOptionUtilImpl.this.close();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$3, reason: invalid class name */
    public static final class AnonymousClass3 extends k implements um.a {
        public AnonymousClass3() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m148invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m148invoke() {
            QuickOptionUtilImpl.this.close();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$2, reason: invalid class name and case insensitive filesystem */
    public static final class C02492 extends k implements um.c {
        public static final C02492 INSTANCE = new C02492();

        public C02492() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(View view) {
            return Boolean.valueOf(view instanceof QuickOptionPopup);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$3, reason: invalid class name and case insensitive filesystem */
    public static final class C02503 extends k implements um.c {

        /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$3$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$3$1", f = "QuickOptionUtilImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements um.e {
            final /* synthetic */ View $it;
            int label;
            final /* synthetic */ QuickOptionUtilImpl this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(QuickOptionUtilImpl quickOptionUtilImpl, View view, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = quickOptionUtilImpl;
                this.$it = view;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.this$0, this.$it, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                QuickOptionUtilImpl quickOptionUtilImpl = this.this$0;
                View view = this.$it;
                gi.k.l(view, "it");
                quickOptionUtilImpl.animateClose(view);
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public C02503() {
            super(1);
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((View) obj);
            return n.f17980a;
        }

        public final void invoke(View view) {
            gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.QuickOptionPopup");
            QuickOptionPopup quickOptionPopup = (QuickOptionPopup) view;
            quickOptionPopup.closeKeyboard();
            quickOptionPopup.startPopupFolderTitleChangeFlow();
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new AnonymousClass1(QuickOptionUtilImpl.this, view, null), 3, null);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$4", f = "QuickOptionUtilImpl.kt", i = {}, l = {325}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass4(Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return QuickOptionUtilImpl.this.new AnonymousClass4(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(QuickOptionUtilImpl.this.honeySharedData, "CloseQuickOption");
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
                uh.a.l0(obj);
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$6, reason: invalid class name */
    public static final class AnonymousClass6 extends k implements um.c {
        public static final AnonymousClass6 INSTANCE = new AnonymousClass6();

        public AnonymousClass6() {
            super(1);
        }

        public final void invoke(StatusBarNotification statusBarNotification) {
            gi.k.m(statusBarNotification, "it");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((StatusBarNotification) obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$7, reason: invalid class name */
    public static final class AnonymousClass7 extends k implements um.a {
        public static final AnonymousClass7 INSTANCE = new AnonymousClass7();

        public AnonymousClass7() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m149invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m149invoke();
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$8, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.QuickOptionUtilImpl$closeComplete$8", f = "QuickOptionUtilImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass8 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass8(Continuation<? super AnonymousClass8> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return QuickOptionUtilImpl.this.new AnonymousClass8(continuation);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            View view = QuickOptionUtilImpl.this.dragView;
            if (view instanceof IconView) {
                View view2 = QuickOptionUtilImpl.this.dragView;
                IconView iconView = view2 instanceof IconView ? (IconView) view2 : null;
                if (iconView != null) {
                    iconView.stopBounceAnimation();
                }
            } else if (view instanceof Scrollable) {
                View view3 = QuickOptionUtilImpl.this.dragView;
                Scrollable scrollable = view3 instanceof Scrollable ? (Scrollable) view3 : null;
                if (scrollable != null) {
                    scrollable.hideIndicator();
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass8) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$getStartDragJob$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.QuickOptionUtilImpl$getStartDragJob$1", f = "QuickOptionUtilImpl.kt", i = {0}, l = {387, 396}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
    public static final class C02511 extends SuspendLambda implements um.e {
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$getStartDragJob$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.QuickOptionUtilImpl$getStartDragJob$1$1", f = "QuickOptionUtilImpl.kt", i = {}, l = {411}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00541 extends SuspendLambda implements um.e {
            int label;
            final /* synthetic */ QuickOptionUtilImpl this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00541(QuickOptionUtilImpl quickOptionUtilImpl, Continuation<? super C00541> continuation) {
                super(2, continuation);
                this.this$0 = quickOptionUtilImpl;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00541(this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                MutableLiveData<Boolean> mutableLiveDataIsLocked;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                n nVar = n.f17980a;
                if (i6 == 0) {
                    uh.a.l0(obj);
                    QuickOptionUtilImpl quickOptionUtilImpl = this.this$0;
                    quickOptionUtilImpl.startDrag(quickOptionUtilImpl.downTouchRawPos);
                    if (QuickOptionUtil.Companion.isDragging() && this.this$0.honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.APPS) {
                        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
                            BaseItem baseItem = this.this$0.dragItem;
                            FolderItem folderItem = baseItem instanceof FolderItem ? (FolderItem) baseItem : null;
                            if ((folderItem == null || (mutableLiveDataIsLocked = folderItem.isLocked()) == null) ? false : gi.k.d(mutableLiveDataIsLocked.getValue(), Boxing.boxBoolean(true))) {
                                return nVar;
                            }
                        }
                        if (this.this$0.commonSettingsDataSource.getWorkspaceLock().getValue().booleanValue()) {
                            EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
                            ViewGroup viewGroup = this.this$0.screen;
                            if (viewGroup == null) {
                                gi.k.Z(ParserConstants.ATTR_SCREEN);
                                throw null;
                            }
                            Context context = viewGroup.getContext();
                            gi.k.l(context, "screen.context");
                            ViewGroup viewGroup2 = this.this$0.screen;
                            if (viewGroup2 == null) {
                                gi.k.Z(ParserConstants.ATTR_SCREEN);
                                throw null;
                            }
                            View rootView = viewGroup2.getRootView();
                            gi.k.l(rootView, "screen.rootView");
                            EditLockPopup.createAndShow$default(editLockPopup, context, rootView, true, null, 8, null);
                        } else {
                            Integer num = (Integer) this.this$0.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getREMOVE_ANIMATIONS()).getValue();
                            if (num != null && num.intValue() == 1) {
                                this.label = 1;
                                if (DelayKt.delay(100L, this) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                        }
                    }
                    return nVar;
                }
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                View view = this.this$0.dragView;
                if (view != null) {
                    this.this$0.dragListener.onChangeTargetScreen(view);
                }
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.this$0.honeyScreenManager, HomeScreen.Drag.INSTANCE, 0.0f, true, false, false, false, false, 150L, 0.0f, 314, null);
                SALogging.insertEventLog$default(this.this$0.saLogging, this.this$0.context, this.this$0.fromFolder ? SALogging.Constants.Screen.APPS_FOLDER_SELECTED : SALogging.Constants.Screen.APPS_SELECTED, SALogging.Constants.Event.APPS_ADD_TO_HOME_LONG_PRESS, 1L, null, null, 48, null);
                return nVar;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00541) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public C02511(Continuation<? super C02511> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02511 c02511 = QuickOptionUtilImpl.this.new C02511(continuation);
            c02511.L$0 = obj;
            return c02511;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            CoroutineScope coroutineScope;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    coroutineScope = (CoroutineScope) this.L$0;
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            coroutineScope = (CoroutineScope) this.L$0;
            long j10 = QuickOptionUtilImpl.this.honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.APPS ? 1000L : 1500L;
            this.L$0 = coroutineScope;
            this.label = 1;
            if (DelayKt.delay(j10, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            if (CoroutineScopeKt.isActive(coroutineScope)) {
                QuickOptionUtilImpl.this.starDragJob = null;
                MainCoroutineDispatcher main = Dispatchers.getMain();
                C00541 c00541 = new C00541(QuickOptionUtilImpl.this, null);
                this.L$0 = null;
                this.label = 2;
                if (BuildersKt.withContext(main, c00541, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02511) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$showForIcon$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.QuickOptionUtilImpl$showForIcon$1", f = "QuickOptionUtilImpl.kt", i = {}, l = {222}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02531 extends SuspendLambda implements um.e {
        int label;

        public C02531(Continuation<? super C02531> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return QuickOptionUtilImpl.this.new C02531(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(QuickOptionUtilImpl.this.honeySharedData, "OpenQuickOption");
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
                uh.a.l0(obj);
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02531) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$showForIconOnHoneyPot$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02541 extends k implements um.a {
        public C02541() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m150invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m150invoke() {
            QuickOptionUtilImpl.this.close();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.QuickOptionUtilImpl$showForIconOnTopmost$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02551 extends k implements um.a {
        public C02551() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m151invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m151invoke() {
            QuickOptionUtilImpl.this.closeComplete();
        }
    }

    @Inject
    public QuickOptionUtilImpl(DisableCandidateAppCache disableCandidateAppCache, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, GlobalSettingsDataSource globalSettingsDataSource, BackgroundUtils backgroundUtils, ShortcutDataSource shortcutDataSource, DeepShortcut deepShortcut, NotificationManager notificationManager, CoroutineScope coroutineScope, @ApplicationContext Context context, CommonSettingsDataSource commonSettingsDataSource, SALogging sALogging) {
        gi.k.m(disableCandidateAppCache, "disableCandidateAppCache");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(backgroundUtils, "backgroundUtils");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(deepShortcut, "deepShortcut");
        gi.k.m(notificationManager, "notificationManager");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(context, "context");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(sALogging, "saLogging");
        this.disableCandidateAppCache = disableCandidateAppCache;
        this.honeySharedData = honeySharedData;
        this.honeyScreenManager = honeyScreenManager;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.backgroundUtils = backgroundUtils;
        this.shortcutDataSource = shortcutDataSource;
        this.notificationManager = notificationManager;
        this.scope = coroutineScope;
        this.context = context;
        this.commonSettingsDataSource = commonSettingsDataSource;
        this.saLogging = sALogging;
        this.tag = "QuickOptionUtil";
        this.downTouchPos = new PointF();
        this.downTouchRawPos = new PointF();
        this.dragListener = new DragListener() { // from class: com.honeyspace.ui.common.QuickOptionUtilImpl$dragListener$1
            @Override // com.honeyspace.sdk.quickoption.DragListener
            public void onChangeTargetScreen(View view) {
                DragListener.DefaultImpls.onChangeTargetScreen(this, view);
            }

            @Override // com.honeyspace.sdk.quickoption.DragListener
            public boolean startDrag(BaseItem baseItem, View view, int i6, PointF pointF) {
                return DragListener.DefaultImpls.startDrag(this, baseItem, view, i6, pointF);
            }
        };
        this.newDownTouchPos = new PointF();
        this.startDragThreshold = context.getResources().getDimensionPixelSize(R.dimen.app_widget_start_drag_threshold);
        this.userManager$delegate = gi.k.G(new QuickOptionUtilImpl$userManager$2(this));
        this.windowBounds$delegate = gi.k.G(new QuickOptionUtilImpl$windowBounds$2(this));
        deepShortcut.onStartDrag(new AnonymousClass1());
        deepShortcut.onStartClick(new AnonymousClass2());
        notificationManager.onExecuteNotification(new AnonymousClass3());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void animateClose(final View view) {
        AnimatorSet animatorSetCreateCloseAnimation = QuickOptionAnimationCreator.INSTANCE.createCloseAnimation(view);
        animatorSetCreateCloseAnimation.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.QuickOptionUtilImpl.animateClose.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animation");
                ViewGroup viewGroup = QuickOptionUtilImpl.this.screen;
                if (viewGroup != null) {
                    viewGroup.removeView(view);
                } else {
                    gi.k.Z(ParserConstants.ATTR_SCREEN);
                    throw null;
                }
            }
        });
        animatorSetCreateCloseAnimation.start();
    }

    private final void clearStarDragJob() {
        Job job = this.starDragJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.starDragJob = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closeComplete() {
        CoroutineScope viewScope;
        CoroutineScope honeyPotScope;
        ViewGroup viewGroup = this.screen;
        if (viewGroup != null) {
            Stream stream = StreamSupport.stream(new z4.a(5, k9.a.B(viewGroup)), 16, false);
            gi.k.l(stream, "stream({ Spliterators.sp…literator.ORDERED, false)");
            stream.filter(new o0(25, C02492.INSTANCE)).forEach(new p0(3, new C02503()));
            HoneyPot honeyPot = this.pot;
            if (honeyPot != null && (honeyPotScope = honeyPot.getHoneyPotScope()) != null) {
                BuildersKt__Builders_commonKt.launch$default(honeyPotScope, null, null, new AnonymousClass4(null), 3, null);
            }
        }
        HoneyPot honeyPot2 = this.pot;
        if (honeyPot2 != null) {
            SALogging.insertEventLog$default(this.saLogging, this.context, QuickOptionLoggerHelper.INSTANCE.getScreenIdForQuickOptions(honeyPot2), SALogging.Constants.Event.CLOSE_QUICK_OPTIONS, 0L, null, null, 56, null);
        }
        this.pot = null;
        this.container = null;
        this.notificationManager.onUpdateQuickOptionPopup(AnonymousClass6.INSTANCE);
        this.notificationManager.onExecuteNotification(AnonymousClass7.INSTANCE);
        QuickOptionUtil.Companion.setState(-1);
        View view = this.dragView;
        if (view != null && (viewScope = ViewExtensionKt.getViewScope(view)) != null) {
            BuildersKt__Builders_commonKt.launch$default(viewScope, null, null, new AnonymousClass8(null), 3, null);
        }
        if (ModelFeature.Companion.isFoldModel()) {
            QuickOptionLayoutInfo.Companion.updateInstance(this.context);
        }
        QuickOptionPanelWindow quickOptionPanelWindow = this.panel;
        if (quickOptionPanelWindow != null) {
            quickOptionPanelWindow.completeFolderTitleEdit();
        }
        QuickOptionPanelWindow quickOptionPanelWindow2 = this.panel;
        if (quickOptionPanelWindow2 != null) {
            quickOptionPanelWindow2.destroy();
        }
        this.panel = null;
        View view2 = this.currentView;
        if (view2 != null) {
            view2.requestFocus();
        }
        LogTagBuildersKt.info(this, "quick option HIDE_STATE");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean closeComplete$lambda$1(um.c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void closeComplete$lambda$2(um.c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        cVar.invoke(obj);
    }

    private final String getClassName(PopupAnchorInfo popupAnchorInfo) {
        String className = PopupAnchorInfoUtils.getComponentName$default(PopupAnchorInfoUtils.INSTANCE, popupAnchorInfo, false, 2, null).getClassName();
        gi.k.l(className, "PopupAnchorInfoUtils.get…onentName(this).className");
        return className;
    }

    private final List<ShortcutInfo> getDeepShortcutList(PopupAnchorInfo popupAnchorInfo) {
        return (popupAnchorInfo.isWidgetItem() || popupAnchorInfo.isStackedWidgetItem() || getUserManager().isQuietModeEnabled(getUserHandle(popupAnchorInfo))) ? o.f18313e : this.shortcutDataSource.getShortcutList(getPackageName(popupAnchorInfo), getUserHandle(popupAnchorInfo), 9, getClassName(popupAnchorInfo));
    }

    private final List<StatusBarNotification> getNotification(PopupAnchorInfo popupAnchorInfo) {
        Notification notification;
        boolean z2 = false;
        if (true != (isNotificationPreviewEnabled() && isNotificationBadgingEnabled() && popupAnchorInfo.isDeepShortcutItem())) {
            if (isNotificationPreviewEnabled() && isNotificationBadgingEnabled()) {
                z2 = true;
            }
            return true == z2 ? this.notificationManager.getActiveNotification(getPackageName(popupAnchorInfo)) : o.f18313e;
        }
        List<StatusBarNotification> activeNotification = this.notificationManager.getActiveNotification(getPackageName(popupAnchorInfo));
        ArrayList arrayList = new ArrayList();
        for (Object obj : activeNotification) {
            StatusBarNotification statusBarNotification = (StatusBarNotification) obj;
            if (gi.k.d((statusBarNotification == null || (notification = statusBarNotification.getNotification()) == null) ? null : notification.getShortcutId(), popupAnchorInfo.getShortcutId())) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    private final String getPackageName(PopupAnchorInfo popupAnchorInfo) {
        String packageName = PopupAnchorInfoUtils.getComponentName$default(PopupAnchorInfoUtils.INSTANCE, popupAnchorInfo, false, 2, null).getPackageName();
        gi.k.l(packageName, "PopupAnchorInfoUtils.get…entName(this).packageName");
        return packageName;
    }

    private final Job getStartDragJob() {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02511(null), 3, null);
    }

    private final UserHandle getUserHandle(PopupAnchorInfo popupAnchorInfo) {
        return PopupAnchorInfoUtils.getUserHandle$default(PopupAnchorInfoUtils.INSTANCE, popupAnchorInfo, false, 2, null);
    }

    private final UserManager getUserManager() {
        return (UserManager) this.userManager$delegate.getValue();
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.windowBounds$delegate.getValue();
    }

    private final boolean isNotificationBadgingEnabled() {
        Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getBADGE_ENABLE()).getValue();
        return num == null || num.intValue() != 0;
    }

    private final boolean isNotificationPreviewEnabled() {
        Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getNOTIFICATION_PREVIEW()).getValue();
        return num == null || num.intValue() != 0;
    }

    private final void removeDragListener() {
        this.dragListener = new DragListener() { // from class: com.honeyspace.ui.common.QuickOptionUtilImpl.removeDragListener.1
            @Override // com.honeyspace.sdk.quickoption.DragListener
            public void onChangeTargetScreen(View view) {
                DragListener.DefaultImpls.onChangeTargetScreen(this, view);
            }

            @Override // com.honeyspace.sdk.quickoption.DragListener
            public boolean startDrag(BaseItem baseItem, View view, int i6, PointF pointF) {
                return DragListener.DefaultImpls.startDrag(this, baseItem, view, i6, pointF);
            }
        };
    }

    private final void setTouchPoint(PointF pointF) {
        this.newDownTouchPos = pointF;
    }

    private final void showForIconOnHoneyPot(PopupAnchorInfo popupAnchorInfo, View view, HoneyPot honeyPot, String str, boolean z2) {
        closeComplete();
        View view2 = honeyPot.getRoot().getView();
        gi.k.k(view2, "null cannot be cast to non-null type android.view.ViewGroup");
        this.screen = (ViewGroup) view2;
        LayoutInflater layoutInflaterFrom = honeyPot.getContext() instanceof PluginContextWrapper ? LayoutInflater.from(ContextExtensionKt.getHomeContext(honeyPot.getContext())) : honeyPot.getLayoutInflater();
        int i6 = R.layout.popup_container;
        ViewGroup viewGroup = this.screen;
        if (viewGroup == null) {
            gi.k.Z(ParserConstants.ATTR_SCREEN);
            throw null;
        }
        View viewInflate = layoutInflaterFrom.inflate(i6, viewGroup, false);
        gi.k.k(viewInflate, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.QuickOptionPopup");
        QuickOptionPopup quickOptionPopup = (QuickOptionPopup) viewInflate;
        this.container = quickOptionPopup;
        quickOptionPopup.inject(honeyPot);
        QuickOptionPopup quickOptionPopup2 = this.container;
        if (quickOptionPopup2 != null) {
            ViewGroup viewGroup2 = this.screen;
            if (viewGroup2 == null) {
                gi.k.Z(ParserConstants.ATTR_SCREEN);
                throw null;
            }
            quickOptionPopup2.populateAndShow(popupAnchorInfo, view, viewGroup2, honeyPot, new C02541(), this.disableCandidateAppCache, this.honeySharedData, this.scope, str, getDeepShortcutList(popupAnchorInfo), getNotification(popupAnchorInfo), z2, this, this.notificationManager, this.globalSettingsDataSource, this.backgroundUtils);
        }
        QuickOptionPopup quickOptionPopup3 = this.container;
        if (quickOptionPopup3 != null) {
            quickOptionPopup3.requestFocus();
        }
        this.currentView = view;
        QuickOptionUtil.Companion.setState(0);
        LogTagBuildersKt.info(this, "quick option PRE_DRAG");
    }

    public static /* synthetic */ void showForIconOnHoneyPot$default(QuickOptionUtilImpl quickOptionUtilImpl, PopupAnchorInfo popupAnchorInfo, View view, HoneyPot honeyPot, String str, boolean z2, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            str = null;
        }
        quickOptionUtilImpl.showForIconOnHoneyPot(popupAnchorInfo, view, honeyPot, str, z2);
    }

    private final void showForIconOnTopmost(PopupAnchorInfo popupAnchorInfo, View view, HoneyPot honeyPot, String str, AlignedPanelWindow.Align align) {
        LogTagBuildersKt.info(this, "showForIconOnTopmost");
        closeComplete();
        View view2 = honeyPot.getRoot().getView();
        gi.k.k(view2, "null cannot be cast to non-null type android.view.ViewGroup");
        this.screen = (ViewGroup) view2;
        Context context = this.context;
        Display display = honeyPot.getContext().getDisplay();
        if (display == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        Context contextCreateWindowContext = context.createWindowContext(display, PanelWindow.DEFAULT_TYPE, null);
        gi.k.l(contextCreateWindowContext, "context.createWindowCont…       null\n            )");
        HoneySharedData honeySharedData = this.honeySharedData;
        DisableCandidateAppCache disableCandidateAppCache = this.disableCandidateAppCache;
        CoroutineScope coroutineScope = this.scope;
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        BackgroundUtils backgroundUtils = this.backgroundUtils;
        ViewGroup viewGroup = this.screen;
        if (viewGroup == null) {
            gi.k.Z(ParserConstants.ATTR_SCREEN);
            throw null;
        }
        QuickOptionPanelWindow quickOptionPanelWindow = new QuickOptionPanelWindow(contextCreateWindowContext, honeySharedData, disableCandidateAppCache, align, coroutineScope, globalSettingsDataSource, backgroundUtils, viewGroup, this.notificationManager);
        this.panel = quickOptionPanelWindow;
        quickOptionPanelWindow.setOutsideTouchHandler(new C02551());
        QuickOptionPanelWindow quickOptionPanelWindow2 = this.panel;
        if (quickOptionPanelWindow2 != null) {
            quickOptionPanelWindow2.setInfo(new QuickOptionPanelWindow.QuickOptionInfo(str, honeyPot, popupAnchorInfo, view, getDeepShortcutList(popupAnchorInfo), getNotification(popupAnchorInfo)));
        }
        QuickOptionPanelWindow quickOptionPanelWindow3 = this.panel;
        if (quickOptionPanelWindow3 != null) {
            quickOptionPanelWindow3.create();
        }
        QuickOptionPanelWindow quickOptionPanelWindow4 = this.panel;
        if (quickOptionPanelWindow4 != null) {
            quickOptionPanelWindow4.attach();
        }
        QuickOptionUtil.Companion.setState(1);
        this.currentView = view;
    }

    public static /* synthetic */ void showForIconOnTopmost$default(QuickOptionUtilImpl quickOptionUtilImpl, PopupAnchorInfo popupAnchorInfo, View view, HoneyPot honeyPot, String str, AlignedPanelWindow.Align align, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            str = null;
        }
        String str2 = str;
        if ((i6 & 16) != 0) {
            align = AlignedPanelWindow.Align.CENTER_TOP;
        }
        quickOptionUtilImpl.showForIconOnTopmost(popupAnchorInfo, view, honeyPot, str2, align);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:20:0x0043  */
    public final void startDrag(PointF pointF) {
        View view;
        boolean z2;
        PopupAnchorInfo originalItemInfo;
        LogTagBuildersKt.info(this, "PanelWindow - close due to startDrag");
        EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
        if (editLockPopup.isShown()) {
            removeDragListener();
            closeComplete();
            return;
        }
        BaseItem baseItem = this.dragItem;
        if (baseItem != null && (view = this.dragView) != null) {
            if (this.commonSettingsDataSource.getWorkspaceLock().getValue().booleanValue()) {
                QuickOptionPopup quickOptionPopup = this.container;
                if ((quickOptionPopup == null || (originalItemInfo = quickOptionPopup.getOriginalItemInfo()) == null) ? false : originalItemInfo.isAppListItem()) {
                    z2 = false;
                } else {
                    z2 = true;
                }
            } else {
                z2 = false;
            }
            if (z2) {
                ViewGroup viewGroup = this.screen;
                if (viewGroup == null) {
                    gi.k.Z(ParserConstants.ATTR_SCREEN);
                    throw null;
                }
                Context context = viewGroup.getContext();
                gi.k.l(context, "screen.context");
                ViewGroup viewGroup2 = this.screen;
                if (viewGroup2 == null) {
                    gi.k.Z(ParserConstants.ATTR_SCREEN);
                    throw null;
                }
                View rootView = viewGroup2.getRootView();
                gi.k.l(rootView, "screen.rootView");
                EditLockPopup.createAndShow$default(editLockPopup, context, rootView, false, baseItem, 4, null);
                QuickOptionUtil.Companion.setDragging(false);
                closeComplete();
                return;
            }
            QuickOptionUtil.Companion.setDragging(this.dragListener.startDrag(baseItem, view, this.dragPosition, pointF));
        }
        removeDragListener();
        closeComplete();
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public void close() {
        LogTagBuildersKt.info(this, "PanelWindow - close()");
        clearStarDragJob();
        closeComplete();
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public void closeDockedTaskBarQuickOption() {
        QuickOptionPanelWindow quickOptionPanelWindow = this.panel;
        if (quickOptionPanelWindow != null) {
            quickOptionPanelWindow.destroy();
        }
        this.panel = null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public PointF getTouchPoint() {
        return this.newDownTouchPos;
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public boolean handleKeyEvent(KeyEvent keyEvent) {
        if (keyEvent != null && keyEvent.getKeyCode() == 66 && keyEvent.getAction() == 1) {
            QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
            if (companion.getState() == -1) {
                LogTagBuildersKt.info(this, "quick option HIDE_STATE");
                return false;
            }
            PointF pointF = this.downTouchPos;
            pointF.x = 0.0f;
            pointF.y = 0.0f;
            PointF pointF2 = this.downTouchRawPos;
            pointF2.x = 0.0f;
            pointF2.y = 0.0f;
            if (companion.getState() == 0) {
                LogTagBuildersKt.info(this, "quick option SHOW_STATE");
                companion.setState(1);
                clearStarDragJob();
            }
            KeyEvent.Callback callback = this.dragView;
            boolean z2 = callback instanceof IconView;
            if (z2) {
                IconView iconView = z2 ? (IconView) callback : null;
                if (iconView != null && !iconView.isRunningBounceAnimation()) {
                    iconView.startBounceAnimation(true);
                }
            } else if (callback instanceof Scrollable) {
                gi.k.k(callback, "null cannot be cast to non-null type com.honeyspace.ui.common.Scrollable");
                ((Scrollable) callback).showIndicator();
            }
        }
        return false;
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public boolean handleTouchEvent(MotionEvent motionEvent, boolean z2) {
        if (motionEvent == null) {
            return false;
        }
        int actionIndex = motionEvent.getActionIndex();
        float x2 = motionEvent.getX(actionIndex);
        float y2 = motionEvent.getY(actionIndex);
        QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
        int state = companion.getState();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            int state2 = companion.getState();
            float rawY = motionEvent.getRawY();
            float rawX = motionEvent.getRawX();
            int i6 = getWindowBounds().getScreenSizeInGesture().y;
            QuickOptionPopup quickOptionPopup = this.container;
            LogTagBuildersKt.info(this, "QuickOption Touch_Event state = " + state2 + ", eventY = " + rawY + ", eventX =" + rawX + " window Bounds = " + i6 + " containerTouch = " + (quickOptionPopup != null ? Boolean.valueOf(quickOptionPopup.containsTouch((int) x2, (int) y2)) : null));
            if ((companion.getState() == 1 || companion.getState() == 0) && motionEvent.getRawY() < getWindowBounds().getScreenSizeInGesture().y) {
                QuickOptionPopup quickOptionPopup2 = this.container;
                if (!(quickOptionPopup2 != null && quickOptionPopup2.containsTouch((int) x2, (int) y2)) || this.panel != null) {
                    LogTagBuildersKt.info(this, "PanelWindow - close due to ACTION_DOWN");
                    closeComplete();
                    removeDragListener();
                    return true;
                }
            }
            PointF pointF = this.downTouchPos;
            pointF.x = x2;
            pointF.y = y2;
            setTouchPoint(pointF);
            this.touchPressed = true;
            this.downTouchRawPos.x = motionEvent.getRawX();
            this.downTouchRawPos.y = motionEvent.getRawY();
            resetDrag();
        } else if (actionMasked == 1) {
            this.touchPressed = false;
            if (companion.getState() == -1) {
                return false;
            }
            PointF pointF2 = this.downTouchPos;
            pointF2.x = 0.0f;
            pointF2.y = 0.0f;
            PointF pointF3 = this.downTouchRawPos;
            pointF3.x = 0.0f;
            pointF3.y = 0.0f;
            if (companion.getState() == 0) {
                LogTagBuildersKt.info(this, "quick option SHOW_STATE");
                companion.setState(1);
                clearStarDragJob();
            }
            KeyEvent.Callback callback = this.dragView;
            if (callback instanceof IconView) {
                gi.k.k(callback, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                if (!((IconView) callback).isRunningBounceAnimation() && z2) {
                    View view = this.dragView;
                    gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                    ((IconView) view).startBounceAnimation(true);
                }
            } else if (callback instanceof Scrollable) {
                gi.k.k(callback, "null cannot be cast to non-null type com.honeyspace.ui.common.Scrollable");
                ((Scrollable) callback).showIndicator();
            }
            if (state == 0 && companion.getState() == 1) {
                QuickOptionPopup quickOptionPopup3 = this.container;
                if (!(quickOptionPopup3 != null && quickOptionPopup3.containsTouch((int) x2, (int) y2))) {
                    return true;
                }
            }
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                this.touchPressed = false;
            }
        } else {
            if (companion.getState() == -1) {
                return false;
            }
            int iHypot = (int) Math.hypot(this.downTouchPos.x - motionEvent.getX(actionIndex), this.downTouchPos.y - motionEvent.getY(actionIndex));
            if (companion.getState() == 0 && iHypot > this.startDragThreshold) {
                startDrag(this.downTouchRawPos);
                clearStarDragJob();
            }
        }
        return false;
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public boolean isQuickOptionWindowOpen() {
        return this.panel != null;
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public void resetDrag() {
        LogTagBuildersKt.info(this, "resetDrag");
        QuickOptionUtil.Companion.setDragging(false);
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public void setDragListener(DragListener dragListener, BaseItem baseItem, View view, int i6) {
        gi.k.m(dragListener, "listener");
        gi.k.m(baseItem, "iconItem");
        gi.k.m(view, "view");
        this.dragListener = dragListener;
        this.dragItem = baseItem;
        this.dragView = view;
        this.dragPosition = i6;
        if (this.touchPressed) {
            this.starDragJob = getStartDragJob();
        }
    }

    @Override // com.honeyspace.sdk.quickoption.QuickOptionUtil
    public void showForIcon(PopupAnchorInfo popupAnchorInfo, View view, Honey honey, String str, boolean z2, boolean z3) {
        gi.k.m(popupAnchorInfo, "itemInfo");
        gi.k.m(view, "itemView");
        gi.k.m(honey, "honeyPot");
        if (popupAnchorInfo.isAppOverlayWindow()) {
            showForIconOnTopmost$default(this, popupAnchorInfo, view, (HoneyPot) honey, str, null, 16, null);
        } else {
            showForIconOnHoneyPot(popupAnchorInfo, view, (HoneyPot) honey, str, z2);
        }
        HoneyPot honeyPot = (HoneyPot) honey;
        this.pot = honeyPot;
        CoroutineScope honeyPotScope = honeyPot.getHoneyPotScope();
        if (honeyPotScope != null) {
            BuildersKt__Builders_commonKt.launch$default(honeyPotScope, null, null, new C02531(null), 3, null);
        }
        this.fromFolder = z3;
    }
}
