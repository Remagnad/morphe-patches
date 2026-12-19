package q4;

import com.android.homescreen.settings.MinusOnePageSettingActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20522e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOnePageSettingActivity f20523h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(MinusOnePageSettingActivity minusOnePageSettingActivity, Continuation continuation) {
        super(2, continuation);
        this.f20523h = minusOnePageSettingActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f20523h, continuation);
        e0Var.f20522e = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e0 e0Var = (e0) create((String) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f20522e;
        int i6 = MinusOnePageSettingActivity.f4798u;
        this.f20523h.l(str);
        return mm.n.f17980a;
    }
}
