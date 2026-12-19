package ue;

import com.android.systemui.shared.recents.model.Task;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ um.e f23926e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f23927h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f23928i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n1(um.e eVar, List list, List list2, Continuation continuation) {
        super(2, continuation);
        this.f23926e = eVar;
        this.f23927h = list;
        this.f23928i = list2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n1(this.f23926e, this.f23927h, this.f23928i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n1 n1Var = (n1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        n1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        List list = this.f23927h;
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Boxing.boxInt(((Task) it.next()).key.f4893id));
        }
        this.f23926e.invoke(arrayList, this.f23928i);
        return mm.n.f17980a;
    }
}
