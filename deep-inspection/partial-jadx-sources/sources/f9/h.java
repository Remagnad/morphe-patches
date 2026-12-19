package f9;

import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Mutex f10546e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public j f10547h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ComponentKey f10548i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public long f10549j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10550k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ j f10551l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ ComponentKey f10552m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ long f10553n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(j jVar, ComponentKey componentKey, long j10, Continuation continuation) {
        super(2, continuation);
        this.f10551l = jVar;
        this.f10552m = componentKey;
        this.f10553n = j10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f10551l, this.f10552m, this.f10553n, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x009c A[Catch: all -> 0x0019, TRY_LEAVE, TryCatch #1 {all -> 0x0019, blocks: (B:7:0x0014, B:21:0x0092, B:23:0x009c), top: B:33:0x0014 }] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        j jVar;
        Mutex mutex;
        ComponentKey componentKey;
        long j10;
        Throwable th2;
        j jVar2;
        Mutex mutex2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10550k;
        try {
            if (i6 == 0) {
                uh.a.l0(obj);
                jVar = this.f10551l;
                mutex = jVar.f10578e;
                this.f10546e = mutex;
                this.f10547h = jVar;
                componentKey = this.f10552m;
                this.f10548i = componentKey;
                j10 = this.f10553n;
                this.f10549j = j10;
                this.f10550k = 1;
                if (mutex.lock(null, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    jVar2 = this.f10547h;
                    mutex2 = this.f10546e;
                    try {
                        uh.a.l0(obj);
                        if (jVar2.f10579f.size() >= jVar2.f10577d) {
                            jVar2.f10580g.clear();
                            jVar2.f10574a.getSharedPreferences(jVar2.f10576c, 0).edit().clear();
                        }
                        mutex2.unlock(null);
                        return mm.n.f17980a;
                    } catch (Throwable th3) {
                        th2 = th3;
                        mutex = mutex2;
                        mutex.unlock(null);
                        throw th2;
                    }
                }
                j10 = this.f10549j;
                componentKey = this.f10548i;
                j jVar3 = this.f10547h;
                mutex = this.f10546e;
                uh.a.l0(obj);
                jVar = jVar3;
            }
            jVar.f10579f.add(0, new mm.f(componentKey, Boxing.boxLong(j10)));
            ArrayList arrayListX0 = nm.m.X0(nm.m.a1(jVar.f10579f));
            List listSubList = arrayListX0.subList(0, Math.min(arrayListX0.size(), jVar.f10577d));
            gi.k.m(listSubList, "<set-?>");
            jVar.f10579f = listSubList;
            j.a(jVar, componentKey, j10);
            MutableSharedFlow mutableSharedFlow = jVar.f10581h;
            List list = jVar.f10579f;
            this.f10546e = mutex;
            this.f10547h = jVar;
            this.f10548i = null;
            this.f10550k = 2;
            if (mutableSharedFlow.emit(list, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            jVar2 = jVar;
            mutex2 = mutex;
            if (jVar2.f10579f.size() >= jVar2.f10577d) {
                jVar2.f10580g.clear();
                jVar2.f10574a.getSharedPreferences(jVar2.f10576c, 0).edit().clear();
            }
            mutex2.unlock(null);
            return mm.n.f17980a;
        } catch (Throwable th4) {
            th2 = th4;
            mutex.unlock(null);
            throw th2;
        }
    }
}
