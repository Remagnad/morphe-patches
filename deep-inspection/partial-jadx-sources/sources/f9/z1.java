package f9;

import android.util.Log;
import java.util.Collection;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class z1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10809e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f10810h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ b2 f10811i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z1(b2 b2Var, Continuation continuation) {
        super(2, continuation);
        this.f10811i = b2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        z1 z1Var = new z1(this.f10811i, continuation);
        z1Var.f10810h = obj;
        return z1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z1) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10809e;
        mm.n nVar = mm.n.f17980a;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            }
            if (i6 == 2) {
                uh.a.l0(obj);
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        ProducerScope producerScope = (ProducerScope) this.f10810h;
        b2 b2Var = this.f10811i;
        b2Var.f10447i = producerScope;
        AtomicBoolean atomicBoolean = b2Var.f10446h;
        boolean z2 = atomicBoolean.get();
        Collection collection = b2Var.f10443e;
        String str = "getRecommendations: " + z2 + " " + collection.size() + " " + collection;
        String str2 = b2Var.f10442d;
        Log.i(str2, str);
        if (!atomicBoolean.get()) {
            gi.k.l(collection, "mItems");
            if (!(!collection.isEmpty())) {
                android.support.v4.media.r rVar = b2Var.f10445g;
                Log.i(str2, "connectMediaBrowser: " + (rVar != null ? Boolean.valueOf(rVar.a()) : null));
                try {
                    android.support.v4.media.r rVar2 = b2Var.f10445g;
                    if (rVar2 != null && !rVar2.a()) {
                        Log.d("MediaBrowserCompat", "Connecting to a MediaBrowserService.");
                        rVar2.f594a.f568b.connect();
                    }
                } catch (Exception unused) {
                }
                g1.y yVar = new g1.y(27, b2Var);
                this.f10809e = 2;
                return ProduceKt.awaitClose(producerScope, yVar, this) == coroutine_suspended ? coroutine_suspended : nVar;
            }
        }
        gi.k.l(collection, "mItems");
        producerScope.mo204trySendJP2dKIU(nm.m.W0(collection));
        y1 y1Var = y1.f10786h;
        this.f10809e = 1;
        return ProduceKt.awaitClose(producerScope, y1Var, this) == coroutine_suspended ? coroutine_suspended : nVar;
    }
}
