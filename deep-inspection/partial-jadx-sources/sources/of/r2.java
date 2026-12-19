package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.FastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19246e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19247h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kf.m f19248i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r2(b5 b5Var, kf.m mVar, Continuation continuation) {
        super(2, continuation);
        this.f19247h = b5Var;
        this.f19248i = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r2 r2Var = new r2(this.f19247h, this.f19248i, continuation);
        r2Var.f19246e = ((Number) obj).intValue();
        return r2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        r2 r2Var = (r2) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        r2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        kf.k kVar;
        Integer num;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f19246e;
        b5 b5Var = this.f19247h;
        LogTagBuildersKt.info(b5Var, "WorkspacePotViewBinding.bindViews() : loadingPage = " + i6);
        if (i6 != -1) {
            kf.m mVar = this.f19248i;
            if (i6 < mVar.f16525j.getPageCount()) {
                LogTagBuildersKt.info(b5Var, "insert skip : pageCount = " + mVar.f16525j.getPageCount());
                n1 viewHolder = mVar.f16525j.getViewHolder(i6);
                if (viewHolder != null && (viewHolder instanceof r1) && (num = (kVar = ((r1) viewHolder).f19245h).f16516m) != null && num.intValue() == -1) {
                    FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = mVar.f16525j.getAdapter();
                    if (adapter != null) {
                        adapter.bindViewHolder(viewHolder, i6);
                    }
                    LogTagBuildersKt.info(b5Var, "update invalid pageId = " + kVar.f16516m);
                }
            } else {
                FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter2 = mVar.f16525j.getAdapter();
                if (adapter2 != null) {
                    adapter2.notifyPageInserted(i6);
                }
            }
        }
        return mm.n.f17980a;
    }
}
