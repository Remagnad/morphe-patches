package l2;

import android.graphics.drawable.Drawable;
import bn.o;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.l;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Flow {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ o[] f16673i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final androidx.picker.features.observable.e f16674e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Flow f16675h;

    static {
        l lVar = new l(b.class, ParserConstants.ATTR_ICON);
        a0.f16605a.getClass();
        f16673i = new o[]{lVar};
    }

    public b(androidx.picker.features.observable.e eVar, Flow flow) {
        k.m(flow, "defaultIconFlow");
        this.f16674e = eVar;
        this.f16675h = flow;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x006a  */
    /* JADX WARN: Code duplicated, block: B:26:0x007f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.Flow
    public final Object collect(FlowCollector flowCollector, Continuation continuation) {
        a aVar;
        androidx.picker.features.observable.e eVar;
        n nVar;
        Flow flow;
        k2.d dVar;
        if (continuation instanceof a) {
            aVar = (a) continuation;
            int i6 = aVar.f16672l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                aVar.f16672l = i6 - Integer.MIN_VALUE;
            } else {
                aVar = new a(this, continuation);
            }
        } else {
            aVar = new a(this, continuation);
        }
        Object obj = aVar.f16670j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = aVar.f16672l;
        n nVar2 = n.f17980a;
        int i11 = 1;
        if (i10 != 0) {
            if (i10 == 1) {
                androidx.picker.features.observable.e eVar2 = aVar.f16669i;
                flowCollector = aVar.f16668h;
                b bVar = aVar.f16667e;
                uh.a.l0(obj);
                eVar = eVar2;
                this = bVar;
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar2;
        }
        uh.a.l0(obj);
        o oVar = f16673i[0];
        eVar = this.f16674e;
        Drawable drawable = (Drawable) eVar.a(oVar);
        if (drawable != null) {
            aVar.f16667e = this;
            aVar.f16668h = flowCollector;
            aVar.f16669i = eVar;
            aVar.f16672l = 1;
            if (flowCollector.emit(drawable, aVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            nVar = null;
        }
        if (nVar == null) {
            flow = this.f16675h;
            dVar = new k2.d(i11, flowCollector, eVar);
            aVar.f16667e = null;
            aVar.f16668h = null;
            aVar.f16669i = null;
            aVar.f16672l = 2;
            if (flow.collect(dVar, aVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar2;
        nVar = nVar2;
        if (nVar == null) {
            flow = this.f16675h;
            dVar = new k2.d(i11, flowCollector, eVar);
            aVar.f16667e = null;
            aVar.f16668h = null;
            aVar.f16669i = null;
            aVar.f16672l = 2;
            if (flow.collect(dVar, aVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar2;
    }
}
