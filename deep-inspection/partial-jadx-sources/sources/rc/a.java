package rc;

import android.os.Bundle;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21604e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f21605h;

    public /* synthetic */ a(h hVar, int i6) {
        this.f21604e = i6;
        this.f21605h = hVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object a(Bundle bundle, Continuation continuation) {
        c cVar;
        MutableSharedFlow mutableSharedFlow;
        if (continuation instanceof c) {
            cVar = (c) continuation;
            int i6 = cVar.f21612j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                cVar.f21612j = i6 - Integer.MIN_VALUE;
            } else {
                cVar = new c(this, continuation);
            }
        } else {
            cVar = new c(this, continuation);
        }
        Object obj = cVar.f21610h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = cVar.f21612j;
        if (i10 != 0) {
            if (i10 == 1) {
                mutableSharedFlow = cVar.f21609e;
                uh.a.l0(obj);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        h hVar = this.f21605h;
        MutableSharedFlow mutableSharedFlow2 = hVar.f21634l;
        cVar.f21609e = mutableSharedFlow2;
        cVar.f21612j = 1;
        Object objA = h.a(hVar, bundle, cVar);
        if (objA == coroutine_suspended) {
            return coroutine_suspended;
        }
        obj = objA;
        mutableSharedFlow = mutableSharedFlow2;
        cVar.f21609e = null;
        cVar.f21612j = 2;
        if (mutableSharedFlow.emit(obj, cVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        switch (this.f21604e) {
            case 0:
                Object objEmit = this.f21605h.f21633k.emit(Boxing.boxInt(((Number) obj).intValue()), continuation);
                return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : n.f17980a;
            default:
                return a((Bundle) obj, continuation);
        }
    }
}
