package hc;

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
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13208e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h0 f13209h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f13210i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f13211j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Bundle f13212k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(h0 h0Var, View view, boolean z2, Bundle bundle, Continuation continuation) {
        super(2, continuation);
        this.f13209h = h0Var;
        this.f13210i = view;
        this.f13211j = z2;
        this.f13212k = bundle;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b0(this.f13209h, this.f13210i, this.f13211j, this.f13212k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        View view;
        Object next;
        MutableSharedFlow event;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13208e;
        if (i6 == 0) {
            uh.a.l0(obj);
            h0 h0Var = this.f13209h;
            Iterator it = h0Var.f13301h.P.iterator();
            do {
                boolean zHasNext = it.hasNext();
                view = this.f13210i;
                if (!zHasNext) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((fc.i) next).b().getId() == ((SearchableView) view).getItemId()));
            if (((fc.i) next) != null && (event = HoneySharedDataKt.getEvent(h0Var.f13303j, "UniversalMoveItem")) != null) {
                mm.f fVar = new mm.f(new AccessibilityMoveItemData(this.f13211j, MoveItemFrom.HOTSEAT, view), this.f13212k);
                this.f13208e = 1;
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
