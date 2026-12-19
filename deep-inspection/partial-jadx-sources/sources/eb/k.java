package eb;

import android.view.View;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9421e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9422h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ cb.n f9423i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(o0 o0Var, cb.n nVar, Continuation continuation) {
        super(2, continuation);
        this.f9422h = o0Var;
        this.f9423i = nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f9422h, this.f9423i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        OpenFolderFRView openFolderFRView;
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9421e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f9421e = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        o0 o0Var = this.f9422h;
        int i10 = o0Var.n().E * o0Var.n().F;
        cb.n nVar = this.f9423i;
        mm.n nVar2 = null;
        o0.x(o0Var, nVar.e() / i10, null, false, 14);
        w2 w2VarP = o0Var.p();
        int id2 = nVar.d().getId();
        u1 u1Var = w2VarP.f9613h;
        View viewFindViewById = (u1Var == null || (openFolderFRView = u1Var.getOpenFolderFRView()) == null || (adapter = openFolderFRView.getAdapter()) == null) ? null : adapter.findViewById(id2, openFolderFRView.getCurrentPage());
        IconView iconView = viewFindViewById instanceof IconView ? (IconView) viewFindViewById : null;
        mm.n nVar3 = mm.n.f17980a;
        if (iconView != null) {
            iconView.startBounceAnimation(false);
            o0Var.n().f13062c0 = nVar.d().getId();
            nVar2 = nVar3;
        }
        if (nVar2 == null) {
            o0Var.n().x0();
        }
        return nVar3;
    }
}
