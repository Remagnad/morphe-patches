package l8;

import android.app.Activity;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemController;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16751e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f16752h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(g gVar, Continuation continuation) {
        super(2, continuation);
        this.f16752h = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f16752h, continuation);
        eVar.f16751e = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((Integer) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f16751e;
        g gVar = this.f16752h;
        LogTagBuildersKt.info(gVar, "supportLandscape = " + num);
        HoneySystemController.HoneyActivityData honeyActivityData = gVar.f16760j;
        if (honeyActivityData != null) {
            if (num != null && num.intValue() == 0) {
                Activity activity = honeyActivityData.getActivity().get();
                if (activity != null) {
                    activity.setRequestedOrientation(-1);
                }
            } else {
                Activity activity2 = honeyActivityData.getActivity().get();
                if (activity2 != null) {
                    activity2.setRequestedOrientation(5);
                }
            }
        }
        return n.f17980a;
    }
}
