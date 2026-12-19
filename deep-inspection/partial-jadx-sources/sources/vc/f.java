package vc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f24450e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f24451h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(i iVar, Continuation continuation) {
        super(2, continuation);
        this.f24451h = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f24451h, continuation);
        fVar.f24450e = ((Boolean) obj).booleanValue();
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f24450e;
        String type = HoneyType.SUGGESTED_APPS.getType();
        i iVar = this.f24451h;
        LogTagBuildersKt.info(iVar, "suggestedApps: " + z2 + ", hasChild: " + iVar.hasChild(type));
        i.a(iVar);
        return n.f17980a;
    }
}
