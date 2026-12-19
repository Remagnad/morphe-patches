package gf;

import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f f12139e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f12140h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f12141i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f12142j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f12143k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ f f12144l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(int i6, f fVar, Continuation continuation) {
        super(2, continuation);
        this.f12143k = i6;
        this.f12144l = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f12143k, this.f12144l, continuation);
        dVar.f12142j = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Iterator it;
        f fVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12141i;
        if (i6 == 0) {
            uh.a.l0(obj);
            flowCollector = (FlowCollector) this.f12142j;
            it = k9.c.X0(0, this.f12143k).iterator();
            fVar = this.f12144l;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f12140h;
            fVar = this.f12139e;
            flowCollector = (FlowCollector) this.f12142j;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            ((nm.t) it).a();
            fVar.getClass();
            int i10 = ef.k.f9782p;
            ef.k kVar = (ef.k) ViewDataBinding.inflateInternal(fVar.f12149b, R.layout.list_expand_cell, null, false, DataBindingUtil.getDefaultComponent());
            gi.k.l(kVar, "inflate(inflate, null, false)");
            this.f12142j = flowCollector;
            this.f12139e = fVar;
            this.f12140h = it;
            this.f12141i = 1;
            if (flowCollector.emit(kVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
