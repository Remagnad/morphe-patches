package of;

import android.content.ComponentName;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19057e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n2 f19058h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f19059i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f2(n2 n2Var, lf.i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f19058h = n2Var;
        this.f19059i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f2(this.f19058h, this.f19059i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19057e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f19058h.f19202v, "PredictionSuggestedAppsLaunch");
            if (event != null) {
                BaseItem item = this.f19059i.getItem();
                gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                ComponentName componentName = ((AppItem) item).getComponent().getComponentName();
                this.f19057e = 1;
                if (event.emit(componentName, this) == coroutine_suspended) {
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
