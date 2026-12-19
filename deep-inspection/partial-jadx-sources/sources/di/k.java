package di;

import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Iterator f8920e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f8921h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f8922i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ List f8923j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f8924k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Map f8925l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ List f8926m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(l lVar, List list, List list2, Map map, List list3, Continuation continuation) {
        super(2, continuation);
        this.f8922i = lVar;
        this.f8923j = list;
        this.f8924k = list2;
        this.f8925l = map;
        this.f8926m = list3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f8922i, this.f8923j, this.f8924k, this.f8925l, this.f8926m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x005d  */
    /* JADX WARN: Code duplicated, block: B:31:0x008e  */
    /* JADX WARN: Code duplicated, block: B:41:0x00a8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x00a7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x0099 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:0x00b6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x0088 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x0088 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:51:0x0081 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:? A[LOOP:1: B:23:0x0057->B:53:?, LOOP_END, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Iterator it;
        Iterator it2;
        w wVar;
        ui.i iVarA;
        List list;
        ui.i iVar;
        w wVar2;
        int i6;
        w wVar3;
        int i10;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = this.f8921h;
        l lVar = this.f8922i;
        if (i11 != 0) {
            if (i11 == 1) {
                uh.a.l0(obj);
            } else if (i11 == 2) {
                uh.a.l0(obj);
                it = this.f8924k.iterator();
                while (it.hasNext()) {
                    h hVar = (h) it.next();
                    wVar = lVar.f8927e;
                    iVarA = l.a(hVar);
                    list = (List) this.f8925l.get(Boxing.boxInt(hVar.f8895a));
                    this.f8920e = it;
                    this.f8921h = 3;
                    if (wVar.p(iVarA, list, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                it2 = this.f8926m.iterator();
            } else if (i11 == 3) {
                it = this.f8920e;
                uh.a.l0(obj);
                while (it.hasNext()) {
                    h hVar2 = (h) it.next();
                    wVar = lVar.f8927e;
                    iVarA = l.a(hVar2);
                    list = (List) this.f8925l.get(Boxing.boxInt(hVar2.f8895a));
                    this.f8920e = it;
                    this.f8921h = 3;
                    if (wVar.p(iVarA, list, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                it2 = this.f8926m.iterator();
            } else {
                if (i11 != 4 && i11 != 5) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it2 = this.f8920e;
                uh.a.l0(obj);
            }
            while (it2.hasNext()) {
                iVar = (ui.i) it2.next();
                if (iVar.f24124b == -1) {
                    wVar2 = lVar.f8927e;
                    i6 = iVar.f24123a;
                    this.f8920e = it2;
                    this.f8921h = 4;
                    if (wVar2.h(i6, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    wVar3 = lVar.f8927e;
                    i10 = iVar.f24123a;
                    this.f8920e = it2;
                    this.f8921h = 5;
                    if (wVar3.i(i10, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        w wVar4 = lVar.f8927e;
        this.f8921h = 1;
        if (wVar4.g(this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        w wVar5 = lVar.f8927e;
        this.f8921h = 2;
        if (wVar5.o(this.f8923j, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        it = this.f8924k.iterator();
        while (it.hasNext()) {
            h hVar3 = (h) it.next();
            wVar = lVar.f8927e;
            iVarA = l.a(hVar3);
            list = (List) this.f8925l.get(Boxing.boxInt(hVar3.f8895a));
            this.f8920e = it;
            this.f8921h = 3;
            if (wVar.p(iVarA, list, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        it2 = this.f8926m.iterator();
        while (it2.hasNext()) {
            iVar = (ui.i) it2.next();
            if (iVar.f24124b == -1) {
                wVar2 = lVar.f8927e;
                i6 = iVar.f24123a;
                this.f8920e = it2;
                this.f8921h = 4;
                if (wVar2.h(i6, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                wVar3 = lVar.f8927e;
                i10 = iVar.f24123a;
                this.f8920e = it2;
                this.f8921h = 5;
                if (wVar3.i(i10, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
        return mm.n.f17980a;
    }
}
