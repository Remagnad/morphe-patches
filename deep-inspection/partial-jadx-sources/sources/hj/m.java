package hj;

import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeScrollView;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13762e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13763h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13763h = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f13763h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((mm.n) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AppsEdgeScrollView appsEdgeScrollView;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13762e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f13762e = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        z zVar = this.f13763h;
        ej.a aVar = zVar.f13830n;
        if (aVar != null && (appsEdgeScrollView = aVar.f9850i) != null) {
            z.a(zVar, aVar.f9854m, R.string.favorite_added);
            appsEdgeScrollView.o(130);
        }
        return mm.n.f17980a;
    }
}
