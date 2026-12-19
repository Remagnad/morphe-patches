package com.honeyspace.common.boost;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.os.SemDvfsManager;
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
public final class DvfsManager implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int DEFAULT_PAGE_SWIPE_MS = 10000;
    private static final String HINT_APP_LAUNCH = "APP_LAUNCH";
    private static final int HINT_APP_LAUNCH_ID = 18;
    private static final String HINT_PAGE_SWIPE = "LAUNCHER_TOUCH";
    private static final int HINT_PAGE_SWIPE_ID = 12;
    private static final String HINT_RECENTS_GESTURE_BOOSTER = "RECENTS_GESTURE_BOOSTER";
    private static final int HINT_RECENTS_GESTURE_BOOSTER_ID = 7000;
    private final SemDvfsManager appLaunchBooster;
    private long boostStart;

    @Inject
    public CustomFrequencyManager customFrequencyManager;
    private final SemDvfsManager fastRecyclerViewBooster;
    private final SemDvfsManager gestureBooster;
    private final CoroutineScope scope;
    private final String tag;
    private final CoroutineDispatcher transitionDispatcher;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.boost.DvfsManager$boostHomeGesture$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.boost.DvfsManager$boostHomeGesture$1", f = "DvfsManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DvfsManager.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            DvfsManager.this.gestureBooster.acquire();
            DvfsManager.this.getCustomFrequencyManager().enableGpisHint(true);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.boost.DvfsManager$releaseHomeGesture$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.common.boost.DvfsManager$releaseHomeGesture$1", f = "DvfsManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01361 extends SuspendLambda implements e {
        int label;

        public C01361(Continuation<? super C01361> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DvfsManager.this.new C01361(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            DvfsManager.this.gestureBooster.release();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01361) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public DvfsManager(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "transitionDispatcher");
        this.scope = coroutineScope;
        this.transitionDispatcher = coroutineDispatcher;
        this.tag = "DvfsManager";
        this.gestureBooster = createInstance(context, HINT_RECENTS_GESTURE_BOOSTER, HINT_RECENTS_GESTURE_BOOSTER_ID);
        this.appLaunchBooster = createInstance(context, HINT_APP_LAUNCH, 18);
        this.fastRecyclerViewBooster = createInstance(context, HINT_PAGE_SWIPE, 12);
    }

    private final SemDvfsManager createInstance(Context context, String str, int i6) {
        SemDvfsManager semDvfsManagerCreateInstance = SemDvfsManager.createInstance(context, str);
        semDvfsManagerCreateInstance.setHint(i6);
        return semDvfsManagerCreateInstance;
    }

    public final void boostAppLaunch(Intent intent) {
        String packageName;
        k.m(intent, "intent");
        LogTagBuildersKt.info(this, "acquireAppLaunch");
        SemDvfsManager semDvfsManager = this.appLaunchBooster;
        ComponentName component = intent.getComponent();
        if (component == null || (packageName = component.getPackageName()) == null) {
            packageName = intent.getPackage();
        }
        semDvfsManager.acquire(packageName);
    }

    public final void boostHomeGesture() {
        LogTagBuildersKt.info(this, "HOME_GESTURE_BOOSTER acquire");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new AnonymousClass1(null), 2, null);
    }

    public final void boostPageSwipe() {
        long jCurrentTimeMillis = System.currentTimeMillis() - this.boostStart;
        if (jCurrentTimeMillis > 10000) {
            LogTagBuildersKt.info(this, "boostPageSwipe takenTime: " + jCurrentTimeMillis);
            this.fastRecyclerViewBooster.acquire(DEFAULT_PAGE_SWIPE_MS);
            this.boostStart = System.currentTimeMillis();
        }
    }

    public final CustomFrequencyManager getCustomFrequencyManager() {
        CustomFrequencyManager customFrequencyManager = this.customFrequencyManager;
        if (customFrequencyManager != null) {
            return customFrequencyManager;
        }
        k.Z("customFrequencyManager");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void releaseHomeGesture() {
        LogTagBuildersKt.info(this, "HOME_GESTURE_BOOSTER release");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new C01361(null), 2, null);
    }

    public final void releasePageSwipe() {
        long jCurrentTimeMillis = System.currentTimeMillis() - this.boostStart;
        if (jCurrentTimeMillis < 10000) {
            LogTagBuildersKt.info(this, "releasePageSwipe takenTime: " + jCurrentTimeMillis);
            this.fastRecyclerViewBooster.release();
            this.boostStart = 0L;
        }
    }

    public final void setCustomFrequencyManager(CustomFrequencyManager customFrequencyManager) {
        k.m(customFrequencyManager, "<set-?>");
        this.customFrequencyManager = customFrequencyManager;
    }
}
