package xf;

import android.view.ViewGroup;
import androidx.fragment.app.y;
import com.honeyspace.sdk.Honey;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25648e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f25649h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Honey f25650i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ p f25651j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f25652k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ String f25653l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f25654m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(Honey honey, p pVar, List list, String str, ViewGroup viewGroup, Continuation continuation) {
        super(2, continuation);
        this.f25650i = honey;
        this.f25651j = pVar;
        this.f25652k = list;
        this.f25653l = str;
        this.f25654m = viewGroup;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f25650i, this.f25651j, this.f25652k, this.f25653l, this.f25654m, continuation);
        fVar.f25649h = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        StateFlow<Boolean> drawingFinishingState;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25648e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f25649h;
            Honey honey = this.f25650i;
            if (honey == null || (drawingFinishingState = honey.getDrawingFinishingState()) == null) {
                return mm.n.f17980a;
            }
            gf.l lVar = new gf.l(this.f25651j, this.f25652k, coroutineScope, this.f25653l, this.f25654m, 2);
            this.f25648e = 1;
            if (drawingFinishingState.collect(lVar, this) == coroutine_suspended) {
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
