package of;

import android.util.SparseIntArray;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19215e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19215e = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o4(this.f19215e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o4 o4Var = (o4) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        o4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModelH = this.f19215e.h();
        SparseIntArray sparseIntArrayN = ((jf.q) workspaceFastRecyclerViewModelH.f7539h).n();
        LogTagBuildersKt.info(workspaceFastRecyclerViewModelH, "refreshDefaultRank, defaultPageId = " + workspaceFastRecyclerViewModelH.f7543l);
        Integer numValueOf = Integer.valueOf(sparseIntArrayN.indexOfValue(workspaceFastRecyclerViewModelH.f7543l));
        if (!(numValueOf.intValue() != -1)) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            int iKeyAt = sparseIntArrayN.keyAt(numValueOf.intValue());
            LogTagBuildersKt.info(workspaceFastRecyclerViewModelH, "refreshDefaultRank = " + iKeyAt);
            workspaceFastRecyclerViewModelH.e(iKeyAt);
            numValueOf.intValue();
        } else {
            Integer numValueOf2 = Integer.valueOf(((jf.q) workspaceFastRecyclerViewModelH.f7539h).s(workspaceFastRecyclerViewModelH.getDefaultRank().getValue().intValue(), false));
            Integer num = numValueOf2.intValue() != -1 ? numValueOf2 : null;
            if (num != null) {
                int iIntValue = num.intValue();
                LogTagBuildersKt.info(workspaceFastRecyclerViewModelH, "updateDefaultPageWithAdjacentPage, defaultPageId = " + iIntValue);
                workspaceFastRecyclerViewModelH.f7543l = iIntValue;
                num.intValue();
            } else {
                workspaceFastRecyclerViewModelH.e(workspaceFastRecyclerViewModelH.getDefaultRank().getValue().intValue() - 1);
            }
        }
        return mm.n.f17980a;
    }
}
