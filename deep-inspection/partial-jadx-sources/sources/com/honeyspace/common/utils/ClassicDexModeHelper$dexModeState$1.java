package com.honeyspace.common.utils;

import com.samsung.android.desktopmode.SemDesktopModeManager;
import com.samsung.android.desktopmode.SemDesktopModeState;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.common.utils.ClassicDexModeHelper$dexModeState$1", f = "ClassicDexModeHelper.kt", i = {}, l = {73}, m = "invokeSuspend", n = {}, s = {})
public final class ClassicDexModeHelper$dexModeState$1 extends SuspendLambda implements e {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ ClassicDexModeHelper this$0;

    /* JADX INFO: renamed from: com.honeyspace.common.utils.ClassicDexModeHelper$dexModeState$1$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        final /* synthetic */ SemDesktopModeManager.DesktopModeListener $listener;
        final /* synthetic */ ClassicDexModeHelper this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(ClassicDexModeHelper classicDexModeHelper, SemDesktopModeManager.DesktopModeListener desktopModeListener) {
            super(0);
            this.this$0 = classicDexModeHelper;
            this.$listener = desktopModeListener;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m63invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m63invoke() {
            SemDesktopModeManager desktopModeManager = this.this$0.getDesktopModeManager();
            if (desktopModeManager != null) {
                desktopModeManager.unregisterListener(this.$listener);
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ClassicDexModeHelper$dexModeState$1(ClassicDexModeHelper classicDexModeHelper, Continuation<? super ClassicDexModeHelper$dexModeState$1> continuation) {
        super(2, continuation);
        this.this$0 = classicDexModeHelper;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invokeSuspend$lambda$0(ProducerScope producerScope, ClassicDexModeHelper classicDexModeHelper, SemDesktopModeState semDesktopModeState) {
        int i6 = semDesktopModeState.enabled;
        if (i6 == 1) {
            producerScope.mo204trySendJP2dKIU(new ClassicDexModeHelper.Mode.EXITING(classicDexModeHelper.toDeXMode(semDesktopModeState.getDisplayType())));
            return;
        }
        if (i6 == 2) {
            producerScope.mo204trySendJP2dKIU(ClassicDexModeHelper.Mode.NONE.INSTANCE);
        } else if (i6 == 3) {
            producerScope.mo204trySendJP2dKIU(new ClassicDexModeHelper.Mode.ENTERING(classicDexModeHelper.toDeXMode(semDesktopModeState.getDisplayType())));
        } else {
            if (i6 != 4) {
                return;
            }
            producerScope.mo204trySendJP2dKIU(classicDexModeHelper.toDeXMode(semDesktopModeState.getDisplayType()));
        }
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        ClassicDexModeHelper$dexModeState$1 classicDexModeHelper$dexModeState$1 = new ClassicDexModeHelper$dexModeState$1(this.this$0, continuation);
        classicDexModeHelper$dexModeState$1.L$0 = obj;
        return classicDexModeHelper$dexModeState$1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            final ProducerScope producerScope = (ProducerScope) this.L$0;
            final ClassicDexModeHelper classicDexModeHelper = this.this$0;
            SemDesktopModeManager.DesktopModeListener desktopModeListener = new SemDesktopModeManager.DesktopModeListener() { // from class: com.honeyspace.common.utils.a
                public final void onDesktopModeStateChanged(SemDesktopModeState semDesktopModeState) {
                    ClassicDexModeHelper$dexModeState$1.invokeSuspend$lambda$0(producerScope, classicDexModeHelper, semDesktopModeState);
                }
            };
            SemDesktopModeManager desktopModeManager = classicDexModeHelper.getDesktopModeManager();
            if (desktopModeManager != null) {
                desktopModeManager.registerListener(desktopModeListener);
            }
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, desktopModeListener);
            this.label = 1;
            if (ProduceKt.awaitClose(producerScope, anonymousClass1, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(ProducerScope<? super ClassicDexModeHelper.Mode> producerScope, Continuation<? super n> continuation) {
        return ((ClassicDexModeHelper$dexModeState$1) create(producerScope, continuation)).invokeSuspend(n.f17980a);
    }
}
