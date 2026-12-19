package ti;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f23165e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public w f23166h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterable f23167i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f23168j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23169k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ w f23170l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ ui.i f23171m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ List f23172n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(w wVar, ui.i iVar, List list, Continuation continuation) {
        super(1, continuation);
        this.f23170l = wVar;
        this.f23171m = iVar;
        this.f23172n = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new n(this.f23170l, this.f23171m, this.f23172n, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((n) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0051  */
    /* JADX WARN: Code duplicated, block: B:20:0x006e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:23:? A[LOOP:0: B:14:0x004b->B:23:?, LOOP_END, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        w wVar;
        Iterable iterable;
        Iterator it;
        long j10;
        ui.i iVar;
        ui.b bVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23169k;
        w wVar2 = this.f23170l;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                j10 = this.f23165e;
                it = this.f23168j;
                iterable = this.f23167i;
                wVar = this.f23166h;
                uh.a.l0(obj);
            }
            while (it.hasNext()) {
                iVar = (ui.i) it.next();
                iVar.f24124b = (int) j10;
                bVar = wVar.f23222e;
                this.f23166h = wVar;
                this.f23167i = iterable;
                this.f23168j = it;
                this.f23165e = j10;
                this.f23169k = 2;
                if (((ui.h) bVar).g(iVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return iterable;
        }
        uh.a.l0(obj);
        ui.b bVar2 = wVar2.f23222e;
        this.f23169k = 1;
        obj = ((ui.h) bVar2).g(this.f23171m, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        long jLongValue = ((Number) obj).longValue();
        List list = this.f23172n;
        wVar = wVar2;
        iterable = list;
        it = list.iterator();
        j10 = jLongValue;
        while (it.hasNext()) {
            iVar = (ui.i) it.next();
            iVar.f24124b = (int) j10;
            bVar = wVar.f23222e;
            this.f23166h = wVar;
            this.f23167i = iterable;
            this.f23168j = it;
            this.f23165e = j10;
            this.f23169k = 2;
            if (((ui.h) bVar).g(iVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return iterable;
    }
}
