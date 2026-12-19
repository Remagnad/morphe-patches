package hj;

import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.x1;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f13782e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ej.a f13783h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ z f13784i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ r0 f13785j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(ej.a aVar, z zVar, r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f13783h = aVar;
        this.f13784i = zVar;
        this.f13785j = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p pVar = new p(this.f13783h, this.f13784i, this.f13785j, continuation);
        pVar.f13782e = ((Number) obj).intValue();
        return pVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f13782e;
        ej.a aVar = this.f13783h;
        x1 layoutManager = aVar.f9854m.getLayoutManager();
        gi.k.k(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
        int i10 = ((GridLayoutManager) layoutManager).M;
        mm.n nVar = mm.n.f17980a;
        if (i10 == i6) {
            return nVar;
        }
        String strL = android.support.v4.media.e.l("change column count : ", i6);
        z zVar = this.f13784i;
        LogTagBuildersKt.info(zVar, strL);
        z.e(zVar, false);
        x1 layoutManager2 = aVar.f9858q.getLayoutManager();
        gi.k.k(layoutManager2, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
        ((GridLayoutManager) layoutManager2).w1(i6);
        x1 layoutManager3 = aVar.f9854m.getLayoutManager();
        gi.k.k(layoutManager3, "null cannot be cast to non-null type androidx.recyclerview.widget.GridLayoutManager");
        ((GridLayoutManager) layoutManager3).w1(i6);
        List list = (List) zVar.f13824h.L.getValue();
        if (!list.isEmpty()) {
            k9.c.U0(this.f13785j, list, i6);
        }
        zVar.j(i6, !zVar.f13826j);
        return nVar;
    }
}
