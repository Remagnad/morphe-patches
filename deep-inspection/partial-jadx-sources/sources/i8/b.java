package i8;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f14117e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f14118h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(g gVar, Continuation continuation) {
        super(2, continuation);
        this.f14118h = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f14118h, continuation);
        bVar.f14117e = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f14117e;
        g gVar = this.f14118h;
        LogTagBuildersKt.info(gVar, "initReduceTransparency: " + num);
        boolean z3 = false;
        if (num != null && num.intValue() == 1) {
            Iterator it = gVar.f14141u.values().iterator();
            while (true) {
                if (!it.hasNext()) {
                    z2 = false;
                    break;
                }
                if (((Boolean) it.next()).booleanValue()) {
                    z2 = true;
                    break;
                }
            }
            if (z2) {
                gVar.updateEffectByReduceTransparency();
            } else {
                z3 = true;
            }
            gVar.f14142v = z3;
        } else {
            gVar.f14142v = false;
        }
        return mm.n.f17980a;
    }
}
