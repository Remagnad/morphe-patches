package com.honeyspace.transition.remote;

import android.view.SurfaceControl;
import android.window.PictureInPictureSurfaceTransaction;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.shared.system.RecentsAnimationControllerCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.RecentScreen;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class RecentsAnimationController implements LogTag {
    public static final Companion Companion = new Companion(null);
    public static final long SINGLE_FRAME_MS = 8;
    private final boolean byKey;
    private final RecentsAnimationControllerCompat controller;
    private final boolean homeIsOnTop;
    private final boolean isRecentsStarted;
    private final CoroutineScope scope;
    private final HoneyScreenManager screenMgr;
    private final String tag;
    private final CoroutineDispatcher transitionDispatcher;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.remote.RecentsAnimationController$enableInputConsumer$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.remote.RecentsAnimationController$enableInputConsumer$1", f = "RecentsAnimationController.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentsAnimationController.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            LogTagBuildersKt.info(RecentsAnimationController.this, "enableInputConsumer");
            RecentsAnimationController.this.controller.setInputConsumerEnabled(true);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.remote.RecentsAnimationController$finish$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.remote.RecentsAnimationController$finish$1", f = "RecentsAnimationController.kt", i = {}, l = {59}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02381 extends SuspendLambda implements e {
        final /* synthetic */ boolean $sendUserLeaveHint;
        final /* synthetic */ boolean $toHome;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.transition.remote.RecentsAnimationController$finish$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.transition.remote.RecentsAnimationController$finish$1$1", f = "RecentsAnimationController.kt", i = {}, l = {60}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00531 extends SuspendLambda implements e {
            int label;
            final /* synthetic */ RecentsAnimationController this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00531(RecentsAnimationController recentsAnimationController, Continuation<? super C00531> continuation) {
                super(2, continuation);
                this.this$0 = recentsAnimationController;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00531(this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    a.l0(obj);
                    this.label = 1;
                    if (DelayKt.delay(8L, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                if (!this.this$0.isRecentsStarted) {
                    LogTagBuildersKt.info(this.this$0, "finish, goToNormal");
                    this.this$0.screenMgr.gotoScreen(HomeScreen.Normal.INSTANCE);
                } else if (!this.this$0.homeIsOnTop || this.this$0.screenMgr.getCurrentHoneyScreen() != HoneyScreen.Name.RECENTS) {
                    ContentsAnimation.DefaultImpls.updateBackground$default(this.this$0.screenMgr, RecentScreen.Normal.INSTANCE, false, 2, null);
                }
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00531) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02381(boolean z2, boolean z3, Continuation<? super C02381> continuation) {
            super(2, continuation);
            this.$toHome = z2;
            this.$sendUserLeaveHint = z3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentsAnimationController.this.new C02381(this.$toHome, this.$sendUserLeaveHint, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                RecentsAnimationController.this.controller.finish(this.$toHome, this.$sendUserLeaveHint);
                MainCoroutineDispatcher main = Dispatchers.getMain();
                C00531 c00531 = new C00531(RecentsAnimationController.this, null);
                this.label = 1;
                if (BuildersKt.withContext(main, c00531, this) == coroutine_suspended) {
                    return coroutine_suspended;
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
            return ((C02381) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.remote.RecentsAnimationController$setWillFinishToHome$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.remote.RecentsAnimationController$setWillFinishToHome$1", f = "RecentsAnimationController.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02391 extends SuspendLambda implements e {
        final /* synthetic */ boolean $willFinishToHome;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02391(boolean z2, Continuation<? super C02391> continuation) {
            super(2, continuation);
            this.$willFinishToHome = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentsAnimationController.this.new C02391(this.$willFinishToHome, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            RecentsAnimationController.this.controller.setWillFinishToHome(this.$willFinishToHome);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02391) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public RecentsAnimationController(boolean z2, boolean z3, boolean z9, HoneyScreenManager honeyScreenManager, RecentsAnimationControllerCompat recentsAnimationControllerCompat, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(honeyScreenManager, "screenMgr");
        k.m(recentsAnimationControllerCompat, "controller");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "transitionDispatcher");
        this.byKey = z2;
        this.homeIsOnTop = z3;
        this.isRecentsStarted = z9;
        this.screenMgr = honeyScreenManager;
        this.controller = recentsAnimationControllerCompat;
        this.scope = coroutineScope;
        this.transitionDispatcher = coroutineDispatcher;
        this.tag = "RecentsAnimationController";
    }

    private final boolean getNeedRecentTransitionState() {
        return (this.homeIsOnTop || this.byKey) ? false : true;
    }

    public final void cancel() {
        LogTagBuildersKt.info(this, SharedDataConstants.CANCEL_GRID_CHANGE);
        if (!this.isRecentsStarted) {
            this.screenMgr.gotoScreen(HomeScreen.Normal.INSTANCE);
        } else if (getNeedRecentTransitionState()) {
            ContentsAnimation.DefaultImpls.updateBackground$default(this.screenMgr, RecentScreen.Normal.INSTANCE, false, 2, null);
        }
    }

    public final void enableInputConsumer() {
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new AnonymousClass1(null), 2, null);
    }

    public final void finish(boolean z2, boolean z3) {
        LogTagBuildersKt.info(this, "finish, toHome = " + z2 + ", sendUserLeaveHint = " + z3);
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new C02381(z2, z3, null), 2, null);
    }

    public final ThumbnailData getScreenshotTask(int i6) {
        LogTagBuildersKt.info(this, "getScreenshotTask, taskId = " + i6);
        ThumbnailData thumbnailDataScreenshotTask = this.controller.screenshotTask(i6);
        k.l(thumbnailDataScreenshotTask, "controller.screenshotTask(taskId)");
        return thumbnailDataScreenshotTask;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void setFinishTaskTransaction(int i6, PictureInPictureSurfaceTransaction pictureInPictureSurfaceTransaction, SurfaceControl surfaceControl) {
        k.m(pictureInPictureSurfaceTransaction, "finishTransaction");
        LogTagBuildersKt.info(this, "setFinishTaskTransaction, taskId = " + i6);
        this.controller.setFinishTaskTransaction(i6, pictureInPictureSurfaceTransaction, surfaceControl);
    }

    public final void setWillFinishToHome(boolean z2) {
        LogTagBuildersKt.info(this, "setWillFinishToHome " + z2);
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new C02391(z2, null), 2, null);
    }

    public final void start() {
        LogTagBuildersKt.info(this, "start, isRecentsStarted: " + this.isRecentsStarted);
        if (!this.isRecentsStarted) {
            this.screenMgr.gotoScreen(HomeScreen.Transition.INSTANCE);
        } else if (getNeedRecentTransitionState()) {
            ContentsAnimation.DefaultImpls.updateBackground$default(this.screenMgr, RecentScreen.Transition.INSTANCE, false, 2, null);
        }
    }
}
