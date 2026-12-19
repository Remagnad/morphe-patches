package hc;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v1 extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ List f13521e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ int f13522h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ x1 f13523i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v1(x1 x1Var, Continuation continuation) {
        super(3, continuation);
        this.f13523i = x1Var;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        int iIntValue = ((Number) obj2).intValue();
        v1 v1Var = new v1(this.f13523i, (Continuation) obj3);
        v1Var.f13521e = (List) obj;
        v1Var.f13522h = iIntValue;
        mm.n nVar = mm.n.f17980a;
        v1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = this.f13521e;
        int i6 = this.f13522h;
        if (i6 > 0) {
            List listSubList = list.subList(i6, list.size());
            u1 u1Var = (u1) this.f13523i.f13556k.getValue();
            u1Var.getClass();
            gi.k.m(listSubList, "itemList");
            u1Var.f13510m.b(listSubList);
        }
        return mm.n.f17980a;
    }
}
