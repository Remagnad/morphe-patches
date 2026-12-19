package of;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19206e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19206e = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n3(this.f19206e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n3 n3Var = (n3) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        n3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WorkspaceViewModel workspaceViewModelK = this.f19206e.k();
        synchronized (workspaceViewModelK.Y1) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.i2(workspaceViewModelK, null), 3, null);
        }
        return mm.n.f17980a;
    }
}
