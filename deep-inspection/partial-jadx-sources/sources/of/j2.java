package of;

import android.graphics.Point;
import android.view.View;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class j2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19118e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n2 f19119h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f19120i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19121j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Point f19122k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j2(n2 n2Var, View view, WorkspaceCellLayout workspaceCellLayout, Point point, Continuation continuation) {
        super(2, continuation);
        this.f19119h = n2Var;
        this.f19120i = view;
        this.f19121j = workspaceCellLayout;
        this.f19122k = point;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j2(this.f19119h, this.f19120i, this.f19121j, this.f19122k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19118e;
        if (i6 == 0) {
            uh.a.l0(obj);
            WorkspaceViewModel workspaceViewModel = this.f19119h.f19187e;
            int itemId = ((SearchableView) this.f19120i).getItemId();
            this.f19118e = 1;
            obj = workspaceViewModel.B(itemId, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        lf.i0 i0Var = (lf.i0) obj;
        if (i0Var != null) {
            WorkspaceCellLayout workspaceCellLayout = this.f19121j;
            View view = this.f19120i;
            Point point = this.f19122k;
            workspaceCellLayout.x(point.x, point.y, view, i0Var.getItem(), true);
        }
        return mm.n.f17980a;
    }
}
