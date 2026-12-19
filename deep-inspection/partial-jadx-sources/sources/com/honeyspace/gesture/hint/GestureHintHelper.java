package com.honeyspace.gesture.hint;

import android.content.Context;
import android.graphics.PointF;
import android.view.MotionEvent;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class GestureHintHelper implements LogTag {
    public static final long ASSISTANT_TIME_OUT_MS = 500;
    public static final Companion Companion = new Companion(null);
    private static final int HINT_DISPLACEMENT_MIN = 2;
    public static final int TYPE_BACK = 2;
    public static final int TYPE_HOME = 1;
    public static final int TYPE_NONE = -1;
    public static final int TYPE_RECENT = 0;
    private final Context context;
    private final CoroutineDispatcher defaultDispatcher;
    private final CoroutineDispatcher dispatcher;
    private final PointF downPos;
    private int lastDisplacementY;
    private final CoroutineScope scope;

    @Inject
    public SystemUiProxy systemUiProxy;
    private final String tag;
    private final UserUnlockSource userUnlockSource;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.hint.GestureHintHelper$moveDistance$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.hint.GestureHintHelper$moveDistance$1", f = "GestureHintHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ int $displacementX;
        final /* synthetic */ int $displacementY;
        final /* synthetic */ int $id;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(int i6, int i10, int i11, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$id = i6;
            this.$displacementX = i10;
            this.$displacementY = i11;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureHintHelper.this.new AnonymousClass1(this.$id, this.$displacementX, this.$displacementY, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            GestureHintHelper.this.getSystemUiProxy().moveHintDistance(this.$id, this.$displacementX, this.$displacementY, 0L);
            TaskbarController taskbarController = GestureHintHelper.this.getTaskbarController();
            if (taskbarController != null) {
                taskbarController.moveHintDistance(this.$id, this.$displacementX, this.$displacementY, 0);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.hint.GestureHintHelper$onMotionEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.hint.GestureHintHelper$onMotionEvent$1", f = "GestureHintHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01541 extends SuspendLambda implements e {
        final /* synthetic */ int $id;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01541(int i6, Continuation<? super C01541> continuation) {
            super(2, continuation);
            this.$id = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureHintHelper.this.new C01541(this.$id, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            GestureHintHelper.this.getSystemUiProxy().startHintVI(this.$id);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01541) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.hint.GestureHintHelper$onMotionEvent$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.hint.GestureHintHelper$onMotionEvent$2", f = "GestureHintHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureHintHelper.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            GestureHintHelper.this.getSystemUiProxy().resetHintVI();
            TaskbarController taskbarController = GestureHintHelper.this.getTaskbarController();
            if (taskbarController != null) {
                taskbarController.resetHintVI();
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public GestureHintHelper(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, UserUnlockSource userUnlockSource) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(userUnlockSource, "userUnlockSource");
        this.context = context;
        this.scope = coroutineScope;
        this.defaultDispatcher = coroutineDispatcher;
        this.userUnlockSource = userUnlockSource;
        this.tag = "GestureHintHelper";
        this.dispatcher = coroutineDispatcher.limitedParallelism(1);
        this.downPos = new PointF(0.0f, 0.0f);
    }

    private final int getDisplacementY(MotionEvent motionEvent) {
        int y2 = (int) (motionEvent.getY() - this.downPos.y);
        int i6 = this.lastDisplacementY - 2;
        if (y2 > i6) {
            y2 = i6;
        }
        this.lastDisplacementY = y2;
        return y2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final TaskbarController getTaskbarController() {
        if (this.userUnlockSource.getUserUnlocked().getValue().booleanValue()) {
            return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility().getTaskBarController(0);
        }
        return null;
    }

    private final void moveDistance(int i6, MotionEvent motionEvent) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new AnonymousClass1(i6, (int) (motionEvent.getX() - this.downPos.x), getDisplacementY(motionEvent), null), 2, null);
    }

    public final Context getContext() {
        return this.context;
    }

    public final CoroutineDispatcher getDefaultDispatcher() {
        return this.defaultDispatcher;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    public final SystemUiProxy getSystemUiProxy() {
        SystemUiProxy systemUiProxy = this.systemUiProxy;
        if (systemUiProxy != null) {
            return systemUiProxy;
        }
        k.Z("systemUiProxy");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void onMotionEvent(int i6, MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        if (i6 == -1) {
            return;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.downPos.set(motionEvent.getX(), motionEvent.getY());
            this.lastDisplacementY = 0;
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01541(i6, null), 2, null);
            return;
        }
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                moveDistance(i6, motionEvent);
                return;
            } else if (actionMasked != 3) {
                return;
            }
        }
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new AnonymousClass2(null), 2, null);
    }

    public final void setSystemUiProxy(SystemUiProxy systemUiProxy) {
        k.m(systemUiProxy, "<set-?>");
        this.systemUiProxy = systemUiProxy;
    }
}
