package ca;

import com.honeyspace.search.ui.setting.SearchLocationSettingActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4333e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchLocationSettingActivity f4334h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(SearchLocationSettingActivity searchLocationSettingActivity, Continuation continuation) {
        super(2, continuation);
        this.f4334h = searchLocationSettingActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f4334h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f4333e;
        if (i6 == 0) {
            uh.a.l0(obj);
            SearchLocationSettingActivity searchLocationSettingActivity = this.f4334h;
            f9.s sVar = searchLocationSettingActivity.foldStateManager;
            if (sVar == null) {
                gi.k.Z("foldStateManager");
                throw null;
            }
            Flow flowDrop = FlowKt.drop(sVar.f10700d, 1);
            q4.e eVar = new q4.e(12, searchLocationSettingActivity);
            this.f4333e = 1;
            if (flowDrop.collect(eVar, this) == coroutine_suspended) {
                return coroutine_suspended;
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
