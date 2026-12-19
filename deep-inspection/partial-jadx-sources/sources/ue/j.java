package ue;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o f23882e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ androidx.collection.b f23883h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(o oVar, androidx.collection.b bVar, Continuation continuation) {
        super(2, continuation);
        this.f23882e = oVar;
        this.f23883h = bVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f23882e, this.f23883h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        o oVar = this.f23882e;
        Collection<Object> collectionValues = oVar.f23934l.values();
        androidx.collection.b bVar = this.f23883h;
        if (!gi.k.d(collectionValues, bVar.values())) {
            oVar.f23934l.clear();
            for (Map.Entry entry : bVar.entrySet()) {
                Integer num = (Integer) entry.getKey();
                List list = (List) entry.getValue();
                LogTagBuildersKt.info(oVar, "Update InternalTaskLockCache (key, value) = (" + num + ", " + list + ")");
                oVar.f23934l.put(num, list);
            }
        }
        return mm.n.f17980a;
    }
}
