package lj;

import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f17126e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17127h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ m f17128i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f17129j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(m mVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f17128i = mVar;
        this.f17129j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f17128i, this.f17129j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        m mVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17127h;
        int i10 = this.f17129j;
        m mVar2 = this.f17128i;
        if (i6 != 0) {
            if (i6 == 1) {
                mVar = this.f17126e;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mVar2.f17187p;
        }
        uh.a.l0(obj);
        w wVar = mVar2.f17181j;
        this.f17126e = mVar2;
        this.f17127h = 1;
        obj = wVar.m(i10, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        mVar = mVar2;
        Iterable iterable = (Iterable) obj;
        ArrayList arrayList = new ArrayList(cn.n.u0(iterable, 10));
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            arrayList.add(((Item) it.next()).getComponentKey());
        }
        m.c(mVar, arrayList, false);
        w wVar2 = mVar2.f17181j;
        this.f17126e = null;
        this.f17127h = 2;
        if (wVar2.h(i10, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mVar2.f17187p;
    }
}
