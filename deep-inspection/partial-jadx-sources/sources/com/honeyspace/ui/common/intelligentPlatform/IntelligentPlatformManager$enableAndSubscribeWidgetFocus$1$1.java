package com.honeyspace.ui.common.intelligentPlatform;

import android.content.ComponentName;
import gg.a;
import gg.b;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1", f = "IntelligentPlatformManager.kt", i = {}, l = {45}, m = "invokeSuspend", n = {}, s = {})
public final class IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1 extends SuspendLambda implements e {
    final /* synthetic */ ArrayList<ComponentName> $componentNames;
    final /* synthetic */ a $it;
    final /* synthetic */ int $stackedWidgetId;
    int label;
    final /* synthetic */ IntelligentPlatformManager this$0;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1$1", f = "IntelligentPlatformManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ ArrayList<ComponentName> $componentNames;
        final /* synthetic */ a $it;
        final /* synthetic */ int $stackedWidgetId;
        int label;
        final /* synthetic */ IntelligentPlatformManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(a aVar, int i6, ArrayList<ComponentName> arrayList, IntelligentPlatformManager intelligentPlatformManager, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$it = aVar;
            this.$stackedWidgetId = i6;
            this.$componentNames = arrayList;
            this.this$0 = intelligentPlatformManager;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$it, this.$stackedWidgetId, this.$componentNames, this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            ((b) this.$it).b(this.$stackedWidgetId, this.$componentNames);
            this.this$0.subscribeWidgetFocus(this.$it, this.$stackedWidgetId);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1(IntelligentPlatformManager intelligentPlatformManager, a aVar, int i6, ArrayList<ComponentName> arrayList, Continuation<? super IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1> continuation) {
        super(2, continuation);
        this.this$0 = intelligentPlatformManager;
        this.$it = aVar;
        this.$stackedWidgetId = i6;
        this.$componentNames = arrayList;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1(this.this$0, this.$it, this.$stackedWidgetId, this.$componentNames, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineDispatcher coroutineDispatcher = this.this$0.defaultDispatcher;
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$it, this.$stackedWidgetId, this.$componentNames, this.this$0, null);
            this.label = 1;
            if (BuildersKt.withContext(coroutineDispatcher, anonymousClass1, this) == coroutine_suspended) {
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
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((IntelligentPlatformManager$enableAndSubscribeWidgetFocus$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
