package of;

import android.os.Bundle;
import android.view.View;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AccessibilityMoveItemData;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import com.honeyspace.sdk.transition.SearchableView;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class k2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19136e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n2 f19137h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f19138i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f19139j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Bundle f19140k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k2(n2 n2Var, View view, boolean z2, Bundle bundle, Continuation continuation) {
        super(2, continuation);
        this.f19137h = n2Var;
        this.f19138i = view;
        this.f19139j = z2;
        this.f19140k = bundle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k2(this.f19137h, this.f19138i, this.f19139j, this.f19140k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        View view;
        Object next;
        MutableSharedFlow event;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19136e;
        if (i6 == 0) {
            uh.a.l0(obj);
            n2 n2Var = this.f19137h;
            Iterator<T> it = n2Var.f19187e.f0.iterator();
            do {
                boolean zHasNext = it.hasNext();
                view = this.f19138i;
                if (!zHasNext) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((lf.i0) next).getItem().getId() == ((SearchableView) view).getItemId()));
            if (((lf.i0) next) != null && (event = HoneySharedDataKt.getEvent(n2Var.f19202v, "UniversalMoveItem")) != null) {
                mm.f fVar = new mm.f(new AccessibilityMoveItemData(this.f19139j, MoveItemFrom.WORKSPACE, view), this.f19140k);
                this.f19136e = 1;
                if (event.emit(fVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
