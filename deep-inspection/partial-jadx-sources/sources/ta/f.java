package ta;

import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f22959e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppscreenViewModel f22960h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(AppscreenViewModel appscreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f22960h = appscreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f22960h, continuation);
        fVar.f22959e = ((Boolean) obj).booleanValue();
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f22959e;
        AppscreenViewModel appscreenViewModel = this.f22960h;
        appscreenViewModel.getClass();
        appscreenViewModel.f6730m.setValue(Boxing.boxBoolean(!z2));
        return mm.n.f17980a;
    }
}
