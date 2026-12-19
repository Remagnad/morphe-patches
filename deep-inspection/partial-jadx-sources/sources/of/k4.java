package of;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b5 f19141e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f19142h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f19143i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f19144j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ b5 f19145k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19145k = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k4 k4Var = new k4(this.f19145k, continuation);
        k4Var.f19144j = obj;
        return k4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k4) create((lf.i0) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        b5 b5Var;
        Object next;
        View view;
        lf.i0 i0Var;
        View view2;
        HoneyPot honeyPot;
        HoneyData honeyData;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19143i;
        if (i6 == 0) {
            uh.a.l0(obj);
            lf.i0 i0Var2 = (lf.i0) this.f19144j;
            b5Var = this.f19145k;
            Iterator<T> it = b5Var.getHoneys().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                Honey honey = (Honey) next;
                honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
            } while (!((honeyPot == null || (honeyData = honeyPot.getHoneyData()) == null || honeyData.getId() != i0Var2.getItem().getId()) ? false : true));
            Honey honey2 = (Honey) next;
            if (honey2 != null && (view = honey2.getView()) != null) {
                LogTagBuildersKt.info(b5Var, "open created folder id: " + i0Var2.getItem().getId());
                this.f19144j = i0Var2;
                this.f19141e = b5Var;
                this.f19142h = view;
                this.f19143i = 1;
                if (DelayKt.delay(350L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                i0Var = i0Var2;
                view2 = view;
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        view2 = this.f19142h;
        b5Var = this.f19141e;
        i0Var = (lf.i0) this.f19144j;
        uh.a.l0(obj);
        WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        workspaceFastRecyclerView.snapToPage(b5Var.k().Z(i0Var.c()), 0);
        view2.post(new ka.y0(view2, 4));
        return mm.n.f17980a;
    }
}
