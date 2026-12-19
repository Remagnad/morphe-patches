package t4;

import androidx.fragment.app.y;
import com.android.launcher3.SearchIndexProvider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import q8.k;

/* JADX INFO: loaded from: classes.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22755e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchIndexProvider f22756h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(SearchIndexProvider searchIndexProvider, Continuation continuation) {
        super(2, continuation);
        this.f22756h = searchIndexProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f22756h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22755e;
        if (i6 == 0) {
            uh.a.l0(obj);
            SearchIndexProvider searchIndexProvider = this.f22756h;
            StateFlow stateFlow = ((k) searchIndexProvider.f4828p.getValue()).f20835l;
            q4.e eVar = new q4.e(2, searchIndexProvider);
            this.f22755e = 1;
            if (stateFlow.collect(eVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}
