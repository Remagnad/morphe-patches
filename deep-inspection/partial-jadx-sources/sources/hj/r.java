package hj;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m0 f13794e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f13795h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ z f13796i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13796i = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f13796i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        m0 m0Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13795h;
        z zVar = this.f13796i;
        if (i6 == 0) {
            uh.a.l0(obj);
            m0 m0Var2 = zVar.f13837u;
            if (m0Var2 == null) {
                gi.k.Z("favoriteAdapter");
                throw null;
            }
            AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
            this.f13794e = m0Var2;
            this.f13795h = 1;
            Object objB = ((dj.y) appsEdgeViewModel.f7768h).b(this);
            if (objB == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = objB;
            m0Var = m0Var2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            m0Var = this.f13794e;
            uh.a.l0(obj);
        }
        AppsEdgeItem appsEdgeItem = (AppsEdgeItem) obj;
        m0Var.getClass();
        gi.k.m(appsEdgeItem, ParserConstants.TAG_ITEM);
        LogTagBuildersKt.info(m0Var, "addItem : item=" + appsEdgeItem);
        List list = m0Var.f3493e.f3232f;
        gi.k.l(list, "currentList");
        ArrayList arrayListX0 = nm.m.X0(list);
        arrayListX0.add(appsEdgeItem);
        int i10 = 0;
        for (Object obj2 : arrayListX0) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            ((AppsEdgeItem) obj2).setPosition(i10);
            i10 = i11;
        }
        m0Var.b(arrayListX0);
        z.e(zVar, true);
        return mm.n.f17980a;
    }
}
