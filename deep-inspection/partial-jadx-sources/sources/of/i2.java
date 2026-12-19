package of;

import android.view.View;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class i2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public n2 f19100e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WorkspaceCellLayout f19101h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View f19102i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public lf.i0 f19103j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f19104k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ n2 f19105l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ View f19106m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ View f19107n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19108o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i2(n2 n2Var, View view, View view2, WorkspaceCellLayout workspaceCellLayout, Continuation continuation) {
        super(2, continuation);
        this.f19105l = n2Var;
        this.f19106m = view;
        this.f19107n = view2;
        this.f19108o = workspaceCellLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i2(this.f19105l, this.f19106m, this.f19107n, this.f19108o, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        View view;
        Object next;
        lf.i0 i0Var;
        View view2;
        WorkspaceCellLayout workspaceCellLayout;
        n2 n2Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19104k;
        if (i6 == 0) {
            uh.a.l0(obj);
            n2 n2Var2 = this.f19105l;
            Iterator it = n2Var2.A.iterator();
            do {
                boolean zHasNext = it.hasNext();
                view = this.f19106m;
                if (!zHasNext) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((lf.i0) next).getItem().getId() == ((SearchableView) view).getItemId()));
            lf.i0 i0Var2 = (lf.i0) next;
            if (i0Var2 != null) {
                int itemId = ((SearchableView) this.f19107n).getItemId();
                this.f19100e = n2Var2;
                WorkspaceCellLayout workspaceCellLayout2 = this.f19108o;
                this.f19101h = workspaceCellLayout2;
                this.f19102i = view;
                this.f19103j = i0Var2;
                this.f19104k = 1;
                Object objB = n2Var2.f19187e.B(itemId, this);
                if (objB == coroutine_suspended) {
                    return coroutine_suspended;
                }
                i0Var = i0Var2;
                view2 = view;
                workspaceCellLayout = workspaceCellLayout2;
                obj = objB;
                n2Var = n2Var2;
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        i0Var = this.f19103j;
        View view3 = this.f19102i;
        WorkspaceCellLayout workspaceCellLayout3 = this.f19101h;
        n2Var = this.f19100e;
        uh.a.l0(obj);
        view2 = view3;
        workspaceCellLayout = workspaceCellLayout3;
        lf.i0 i0Var3 = (lf.i0) obj;
        if (i0Var3 != null) {
            n2Var.f19187e.C(uh.a.P(i0Var3.getItem(), i0Var.getItem()));
            workspaceCellLayout.E(view2);
        }
        return mm.n.f17980a;
    }
}
