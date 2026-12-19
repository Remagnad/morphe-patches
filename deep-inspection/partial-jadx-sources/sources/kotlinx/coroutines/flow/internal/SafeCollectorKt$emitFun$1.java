package kotlinx.coroutines.flow.internal;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendFunction;
import kotlin.jvm.internal.j;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import um.f;

/* JADX INFO: loaded from: classes2.dex */
public /* synthetic */ class SafeCollectorKt$emitFun$1 extends j implements f, SuspendFunction {
    public static final SafeCollectorKt$emitFun$1 INSTANCE = new SafeCollectorKt$emitFun$1();

    public SafeCollectorKt$emitFun$1() {
        super(3, FlowCollector.class, "emit", "emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;");
    }

    @Override // um.f
    public final Object invoke(FlowCollector<Object> flowCollector, Object obj, Continuation<? super n> continuation) {
        return flowCollector.emit(obj, continuation);
    }
}
