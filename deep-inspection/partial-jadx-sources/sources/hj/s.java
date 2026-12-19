package hj;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import of.f1;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13805e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13806h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13806h = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s(this.f13806h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13805e;
        z zVar = this.f13806h;
        if (i6 == 0) {
            uh.a.l0(obj);
            m0 m0Var = zVar.f13837u;
            if (m0Var == null) {
                gi.k.Z("favoriteAdapter");
                throw null;
            }
            LogTagBuildersKt.info(m0Var, "removeDummyItem");
            List list = m0Var.f3493e.f3232f;
            gi.k.l(list, "currentList");
            ArrayList arrayListX0 = nm.m.X0(list);
            arrayListX0.removeIf(new bf.c(4, f1.B));
            int i10 = 0;
            for (Object obj2 : arrayListX0) {
                int i11 = i10 + 1;
                if (i10 < 0) {
                    uh.a.k0();
                    throw null;
                }
                ((AppsEdgeItem) obj2).setPosition(i10);
                i10 = i11;
            }
            m0Var.b(arrayListX0);
            this.f13805e = 1;
            if (DelayKt.delay(300L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        z.e(zVar, false);
        return mm.n.f17980a;
    }
}
