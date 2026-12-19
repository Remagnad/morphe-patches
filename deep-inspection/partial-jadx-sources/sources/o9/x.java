package o9;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k0 f18745e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public g9.v f18746h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f18747i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f18748j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Map f18749k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ k0 f18750l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ g9.v f18751m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(Map map, k0 k0Var, g9.v vVar, Continuation continuation) {
        super(2, continuation);
        this.f18749k = map;
        this.f18750l = k0Var;
        this.f18751m = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x(this.f18749k, this.f18750l, this.f18751m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Iterator it;
        k0 k0Var;
        g9.v vVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18748j;
        if (i6 == 0) {
            uh.a.l0(obj);
            List list = (List) this.f18749k.get(Boxing.boxBoolean(true));
            if (list == null) {
                return null;
            }
            it = list.iterator();
            k0Var = this.f18750l;
            vVar = this.f18751m;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f18747i;
            vVar = this.f18746h;
            k0Var = this.f18745e;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            l9.a aVar = (l9.a) it.next();
            LogTagBuildersKt.info(k0Var, "primary worker query: " + aVar.f16767a.f11732e);
            this.f18745e = k0Var;
            this.f18746h = vVar;
            this.f18747i = it;
            this.f18748j = 1;
            if (k0.c(k0Var, aVar, vVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
