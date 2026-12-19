package of;

import android.widget.Toast;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19183e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f19184h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19185i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(WorkspaceCellLayout workspaceCellLayout, Continuation continuation) {
        super(2, continuation);
        this.f19185i = workspaceCellLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n0 n0Var = new n0(this.f19185i, continuation);
        n0Var.f19184h = obj;
        return n0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19183e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f19184h;
            this.f19184h = coroutineScope2;
            this.f19183e = 1;
            if (DelayKt.delay(800L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f19184h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            WorkspaceCellLayout workspaceCellLayout = this.f19185i;
            String quantityString = workspaceCellLayout.getContext().getResources().getQuantityString(R.plurals.cannot_add_to_stacked_widget, 7, Boxing.boxInt(7));
            gi.k.l(quantityString, "context.resources.getQua…_ITEM_COUNT\n            )");
            Toast.makeText(workspaceCellLayout.getContext(), quantityString, 0).show();
        }
        return mm.n.f17980a;
    }
}
