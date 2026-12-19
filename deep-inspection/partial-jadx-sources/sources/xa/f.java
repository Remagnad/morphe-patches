package xa;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25262e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f25263h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(l lVar, Continuation continuation) {
        super(2, continuation);
        this.f25263h = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f25263h, continuation);
        fVar.f25262e = obj;
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((String) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f25262e;
        l lVar = this.f25263h;
        va.a aVar = lVar.f25278l;
        if (aVar == null) {
            gi.k.Z("appsPickerContainerViewBinding");
            throw null;
        }
        aVar.f24390m.u(str, true);
        va.a aVar2 = lVar.f25278l;
        if (aVar2 != null) {
            aVar2.f24392o.setVisibility(8);
            return n.f17980a;
        }
        gi.k.Z("appsPickerContainerViewBinding");
        throw null;
    }
}
