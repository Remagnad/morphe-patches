package fd;

import androidx.recyclerview.widget.t2;
import com.honeyspace.ui.common.FastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ v0 f11137e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11137e = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u0(this.f11137e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u0 u0Var = (u0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        u0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        v0 v0Var = this.f11137e;
        bd.c cVar = v0Var.f11150r;
        if (cVar != null) {
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = cVar.f3756h.getAdapter();
            gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter");
            ((b) adapter).f(v0Var.e().f7150x, v0Var.e().f7146s);
        }
        return mm.n.f17980a;
    }
}
