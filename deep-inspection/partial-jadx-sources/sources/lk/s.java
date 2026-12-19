package lk;

import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.ComponentKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ComponentKey f17259e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ t f17260h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(ComponentKey componentKey, t tVar, Continuation continuation) {
        super(2, continuation);
        this.f17259e = componentKey;
        this.f17260h = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s(this.f17259e, this.f17260h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s sVar = (s) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        sVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ComponentKey componentKey = this.f17259e;
        String packageName = componentKey.getComponentName().getPackageName();
        gi.k.l(packageName, "component.componentName.packageName");
        ((mk.b) this.f17260h.f17262h).b(gi.k.d(packageName, "com.samsung.knox.securefolder") ? UserHandle.semGetMyUserId() : componentKey.getUserId(), packageName);
        return mm.n.f17980a;
    }
}
