package com.honeyspace.gesture.datasource;

import android.content.Context;
import androidx.fragment.app.y;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySpaceManager;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class LauncherStateSource implements LogTag {
    private final MutableStateFlow<Boolean> _showing;
    private final Context context;
    private final CoroutineScope scope;
    private final StateFlow<Boolean> showing;
    private final String tag;
    private final UserUnlockSource userUnlockSource;

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.LauncherStateSource$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.datasource.LauncherStateSource$1", f = "LauncherStateSource.kt", i = {}, l = {50, 43}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LauncherStateSource.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                throw new y();
            }
            uh.a.l0(obj);
            StateFlow<Boolean> userUnlocked = LauncherStateSource.this.userUnlockSource.getUserUnlocked();
            LauncherStateSource$1$invokeSuspend$$inlined$awaitUserUnlocked$1 launcherStateSource$1$invokeSuspend$$inlined$awaitUserUnlocked$1 = new LauncherStateSource$1$invokeSuspend$$inlined$awaitUserUnlocked$1(null);
            this.label = 1;
            if (FlowKt.first(userUnlocked, launcherStateSource$1$invokeSuspend$$inlined$awaitUserUnlocked$1, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            MutableStateFlow launcherShowing = LauncherStateSource.this.getLauncherShowing();
            if (launcherShowing == null) {
                return n.f17980a;
            }
            final LauncherStateSource launcherStateSource = LauncherStateSource.this;
            FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.datasource.LauncherStateSource.1.1
                @Override // kotlinx.coroutines.flow.FlowCollector
                public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                    return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                }

                public final Object emit(boolean z2, Continuation<? super n> continuation) {
                    Object objEmit = launcherStateSource._showing.emit(Boxing.boxBoolean(z2), continuation);
                    return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : n.f17980a;
                }
            };
            this.label = 2;
            if (launcherShowing.collect(flowCollector, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public LauncherStateSource(@ApplicationContext Context context, CoroutineScope coroutineScope, UserUnlockSource userUnlockSource) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(userUnlockSource, "userUnlockSource");
        this.context = context;
        this.scope = coroutineScope;
        this.userUnlockSource = userUnlockSource;
        this.tag = "LauncherStateSource";
        MutableStateFlow<Boolean> MutableStateFlow = StateFlowKt.MutableStateFlow(Boolean.FALSE);
        this._showing = MutableStateFlow;
        this.showing = FlowKt.asStateFlow(MutableStateFlow);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
    }

    private final HoneySpaceManager getHoneySpaceManager() {
        return HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MutableStateFlow<Boolean> getLauncherShowing() {
        return HoneySharedDataKt.getState(getHoneySpaceManager().getHoneySharedData(), "LauncherShowing");
    }

    public final StateFlow<Boolean> getShowing() {
        return this.showing;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
