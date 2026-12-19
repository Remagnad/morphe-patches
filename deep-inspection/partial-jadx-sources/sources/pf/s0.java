package pf;

import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20254e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20255h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(WorkspaceViewModel workspaceViewModel, lf.i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f20254e = workspaceViewModel;
        this.f20255h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s0(this.f20254e, this.f20255h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s0 s0Var = (s0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        s0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        StringBuilder sb2 = new StringBuilder("createStackedWidget targetItem=");
        lf.i0 i0Var = this.f20255h;
        sb2.append(i0Var);
        String string = sb2.toString();
        WorkspaceViewModel workspaceViewModel = this.f20254e;
        LogTagBuildersKt.info(workspaceViewModel, string);
        int iQ = ((jf.q) workspaceViewModel.f7588j).q();
        lf.g0 g0Var = new lf.g0(iQ, i0Var.getSpanX(), i0Var.getSpanY(), i0Var.c(), i0Var.d(), i0Var.e(), 0, 704);
        LogTagBuildersKt.info(workspaceViewModel, "insertStackedWidget stackedWidget=" + g0Var);
        mf.b bVar = workspaceViewModel.f7588j;
        ((jf.q) bVar).v(g0Var);
        ((jf.q) bVar).E(i0Var, iQ, 0, ContainerType.STACK_WIDGET);
        ObservableArrayList observableArrayList = workspaceViewModel.f7578e0;
        observableArrayList.remove(i0Var);
        observableArrayList.add(g0Var);
        return mm.n.f17980a;
    }
}
