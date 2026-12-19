package com.honeyspace.gesture.repository.navigation;

import androidx.fragment.app.y;
import com.honeyspace.common.utils.NavStarSource;
import com.honeyspace.common.utils.NavigationSizeSource;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.sdk.NavigationModeSource;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class NavigationRepository {
    private NaviMode _currentMode;
    private final NavigationModeSource naviModeSource;
    private final NavigationSizeSource naviSizeSource;
    private final StateFlow<Boolean> transparentHint;

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.navigation.NavigationRepository$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.navigation.NavigationRepository$1", f = "NavigationRepository.kt", i = {}, l = {27}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return NavigationRepository.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                StateFlow<NaviMode> mode = NavigationRepository.this.naviModeSource.getMode();
                final NavigationRepository navigationRepository = NavigationRepository.this;
                FlowCollector<? super NaviMode> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.repository.navigation.NavigationRepository.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((NaviMode) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(NaviMode naviMode, Continuation<? super n> continuation) {
                        navigationRepository._currentMode = naviMode;
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (mode.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public NavigationRepository(CoroutineScope coroutineScope, NavigationModeSource navigationModeSource, NavigationSizeSource navigationSizeSource, NavStarSource navStarSource) {
        k.m(coroutineScope, "scope");
        k.m(navigationModeSource, "naviModeSource");
        k.m(navigationSizeSource, "naviSizeSource");
        k.m(navStarSource, "navStarSource");
        this.naviModeSource = navigationModeSource;
        this.naviSizeSource = navigationSizeSource;
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
        this.transparentHint = FlowKt.stateIn(FlowKt.flow(new NavigationRepository$special$$inlined$transform$1(navStarSource.getFlags(), null)), coroutineScope, SharingStarted.Companion.WhileSubscribed$default(SharingStarted.Companion, 0L, 0L, 3, null), Boolean.FALSE);
        this._currentMode = NaviMode.THREE_BUTTON;
    }

    public final boolean gestureHintEnabled() {
        return this.naviSizeSource.gestureHintEnabled();
    }

    public final NaviMode getCurrentMode() {
        return this._currentMode;
    }

    public final StateFlow<Boolean> getHint() {
        return this.naviSizeSource.getGestureHint();
    }

    public final StateFlow<NaviMode> getMode() {
        return this.naviModeSource.getMode();
    }

    public final StateFlow<Integer> getSize() {
        return this.naviSizeSource.getInfo();
    }

    public final StateFlow<Boolean> getTransparentHint() {
        return this.transparentHint;
    }

    public final void loadNaviMode() {
        this.naviModeSource.updateNaviMode();
    }

    public final void loadNaviSize() {
        this.naviSizeSource.updateNaviSize();
    }
}
