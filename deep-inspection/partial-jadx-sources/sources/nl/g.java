package nl;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.internal.x;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m f18242e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f18243h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ x f18244i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ x f18245j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ CoroutineScope f18246k;

    public g(m mVar, View view, x xVar, x xVar2, CoroutineScope coroutineScope) {
        this.f18242e = mVar;
        this.f18243h = view;
        this.f18244i = xVar;
        this.f18245j = xVar2;
        this.f18246k = coroutineScope;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object a(boolean z2, Continuation continuation) {
        f fVar;
        if (continuation instanceof f) {
            fVar = (f) continuation;
            int i6 = fVar.f18241k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                fVar.f18241k = i6 - Integer.MIN_VALUE;
            } else {
                fVar = new f(this, continuation);
            }
        } else {
            fVar = new f(this, continuation);
        }
        f fVar2 = fVar;
        Object obj = fVar2.f18239i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = fVar2.f18241k;
        if (i10 != 0) {
            if (i10 == 1) {
                z2 = fVar2.f18238h;
                this = fVar2.f18237e;
                uh.a.l0(obj);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                this = fVar2.f18237e;
                uh.a.l0(obj);
            }
            CoroutineScopeKt.cancel$default(this.f18246k, null, 1, null);
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        fVar2.f18237e = this;
        fVar2.f18238h = z2;
        fVar2.f18241k = 1;
        if (DelayKt.delay(500L, fVar2) == coroutine_suspended) {
            return coroutine_suspended;
        }
        String strA = this.f18242e.c().a();
        m mVar = this.f18242e;
        LogTagBuildersKt.info(mVar, "drawAsync finished drawing = " + z2 + " path = " + strA);
        if (z2 && !mVar.f18285q) {
            p pVarC = mVar.c();
            View view = this.f18243h;
            int i11 = this.f18244i.f16617e;
            int i12 = this.f18245j.f16617e;
            fVar2.f18237e = this;
            fVar2.f18241k = 2;
            if (pVarC.d(view, strA, i11, i12, false, fVar2) == coroutine_suspended) {
                return coroutine_suspended;
            }
            CoroutineScopeKt.cancel$default(this.f18246k, null, 1, null);
        } else if (mVar.f18285q) {
            p pVarC2 = mVar.c();
            LogTagBuildersKt.info(pVarC2, "finished");
            pVarC2.f18302k = false;
            pVarC2.f18300i.put(pVarC2.f18303l, 1);
            CoroutineScopeKt.cancel$default(this.f18246k, null, 1, null);
        }
        return mm.n.f17980a;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
        return a(((Boolean) obj).booleanValue(), continuation);
    }
}
