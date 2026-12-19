package ti;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ui.i f23173e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public w f23174h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f23175i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23176j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ ui.i f23177k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ w f23178l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(w wVar, ui.i iVar, Continuation continuation) {
        super(1, continuation);
        this.f23177k = iVar;
        this.f23178l = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new o(this.f23178l, this.f23177k, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((o) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0056  */
    /* JADX WARN: Code duplicated, block: B:19:0x0059  */
    /* JADX WARN: Code duplicated, block: B:22:0x0067 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:25:0x0075 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:29:0x0083  */
    /* JADX WARN: Code duplicated, block: B:36:0x00af  */
    /* JADX WARN: Code duplicated, block: B:38:0x00c2 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:39:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:41:0x00d8 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x008f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:0x00a6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x007d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x007d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:? A[RETURN, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ui.i iVar;
        ui.i iVar2;
        int i6;
        Iterator it;
        ui.i iVar3;
        int i10;
        w wVar;
        ui.b bVar;
        Object objG;
        ui.i iVar4;
        int i11;
        ui.b bVar2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = this.f23176j;
        ui.i iVar5 = this.f23177k;
        w wVar2 = this.f23178l;
        switch (i12) {
            case 0:
                uh.a.l0(obj);
                ui.b bVar3 = wVar2.f23222e;
                int i13 = iVar5.f24123a;
                this.f23173e = iVar5;
                this.f23176j = 1;
                obj = ((ui.h) bVar3).a(i13, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar = iVar5;
                iVar2 = (ui.i) obj;
                if (iVar2 != null) {
                    i6 = iVar2.f24124b;
                } else {
                    i6 = -1;
                }
                iVar.f24124b = i6;
                this.f23173e = null;
                this.f23176j = 2;
                if (w.b(wVar2, iVar5, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                ui.b bVar4 = wVar2.f23222e;
                this.f23176j = 3;
                obj = ((ui.h) bVar4).d(this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                it = ((Iterable) obj).iterator();
                while (it.hasNext()) {
                    iVar4 = (ui.i) it.next();
                    i11 = iVar4.f24126d;
                    if (i11 >= iVar5.f24126d) {
                        iVar4.f24126d = i11 + 1;
                        bVar2 = wVar2.f23222e;
                        this.f23173e = iVar5;
                        this.f23174h = wVar2;
                        this.f23175i = it;
                        this.f23176j = 4;
                        if (((ui.h) bVar2).h(iVar4, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                iVar3 = this.f23177k;
                i10 = iVar3.f24124b;
                wVar = this.f23178l;
                if (i10 == -1) {
                    ui.b bVar5 = wVar.f23222e;
                    this.f23173e = null;
                    this.f23174h = null;
                    this.f23175i = null;
                    this.f23176j = 5;
                    objG = ((ui.h) bVar5).g(iVar3, this);
                    if (objG == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    return objG;
                }
                iVar3.f24124b = -1;
                bVar = wVar.f23222e;
                this.f23173e = null;
                this.f23174h = null;
                this.f23175i = null;
                this.f23176j = 6;
                if (((ui.h) bVar).h(iVar3, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 1:
                iVar = this.f23173e;
                uh.a.l0(obj);
                iVar2 = (ui.i) obj;
                if (iVar2 != null) {
                    i6 = iVar2.f24124b;
                } else {
                    i6 = -1;
                }
                iVar.f24124b = i6;
                this.f23173e = null;
                this.f23176j = 2;
                if (w.b(wVar2, iVar5, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                ui.b bVar6 = wVar2.f23222e;
                this.f23176j = 3;
                obj = ((ui.h) bVar6).d(this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                it = ((Iterable) obj).iterator();
                while (it.hasNext()) {
                    iVar4 = (ui.i) it.next();
                    i11 = iVar4.f24126d;
                    if (i11 >= iVar5.f24126d) {
                        iVar4.f24126d = i11 + 1;
                        bVar2 = wVar2.f23222e;
                        this.f23173e = iVar5;
                        this.f23174h = wVar2;
                        this.f23175i = it;
                        this.f23176j = 4;
                        if (((ui.h) bVar2).h(iVar4, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                iVar3 = this.f23177k;
                i10 = iVar3.f24124b;
                wVar = this.f23178l;
                if (i10 == -1) {
                    ui.b bVar7 = wVar.f23222e;
                    this.f23173e = null;
                    this.f23174h = null;
                    this.f23175i = null;
                    this.f23176j = 5;
                    objG = ((ui.h) bVar7).g(iVar3, this);
                    if (objG == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    return objG;
                }
                iVar3.f24124b = -1;
                bVar = wVar.f23222e;
                this.f23173e = null;
                this.f23174h = null;
                this.f23175i = null;
                this.f23176j = 6;
                if (((ui.h) bVar).h(iVar3, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 2:
                uh.a.l0(obj);
                ui.b bVar8 = wVar2.f23222e;
                this.f23176j = 3;
                obj = ((ui.h) bVar8).d(this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                it = ((Iterable) obj).iterator();
                while (it.hasNext()) {
                    iVar4 = (ui.i) it.next();
                    i11 = iVar4.f24126d;
                    if (i11 >= iVar5.f24126d) {
                        iVar4.f24126d = i11 + 1;
                        bVar2 = wVar2.f23222e;
                        this.f23173e = iVar5;
                        this.f23174h = wVar2;
                        this.f23175i = it;
                        this.f23176j = 4;
                        if (((ui.h) bVar2).h(iVar4, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                iVar3 = this.f23177k;
                i10 = iVar3.f24124b;
                wVar = this.f23178l;
                if (i10 == -1) {
                    ui.b bVar9 = wVar.f23222e;
                    this.f23173e = null;
                    this.f23174h = null;
                    this.f23175i = null;
                    this.f23176j = 5;
                    objG = ((ui.h) bVar9).g(iVar3, this);
                    if (objG == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    return objG;
                }
                iVar3.f24124b = -1;
                bVar = wVar.f23222e;
                this.f23173e = null;
                this.f23174h = null;
                this.f23175i = null;
                this.f23176j = 6;
                if (((ui.h) bVar).h(iVar3, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 3:
                uh.a.l0(obj);
                it = ((Iterable) obj).iterator();
                while (it.hasNext()) {
                    iVar4 = (ui.i) it.next();
                    i11 = iVar4.f24126d;
                    if (i11 >= iVar5.f24126d) {
                        iVar4.f24126d = i11 + 1;
                        bVar2 = wVar2.f23222e;
                        this.f23173e = iVar5;
                        this.f23174h = wVar2;
                        this.f23175i = it;
                        this.f23176j = 4;
                        if (((ui.h) bVar2).h(iVar4, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                iVar3 = this.f23177k;
                i10 = iVar3.f24124b;
                wVar = this.f23178l;
                if (i10 == -1) {
                    ui.b bVar10 = wVar.f23222e;
                    this.f23173e = null;
                    this.f23174h = null;
                    this.f23175i = null;
                    this.f23176j = 5;
                    objG = ((ui.h) bVar10).g(iVar3, this);
                    if (objG == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    return objG;
                }
                iVar3.f24124b = -1;
                bVar = wVar.f23222e;
                this.f23173e = null;
                this.f23174h = null;
                this.f23175i = null;
                this.f23176j = 6;
                if (((ui.h) bVar).h(iVar3, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 4:
                it = this.f23175i;
                w wVar3 = this.f23174h;
                ui.i iVar6 = this.f23173e;
                uh.a.l0(obj);
                wVar2 = wVar3;
                iVar5 = iVar6;
                while (it.hasNext()) {
                    iVar4 = (ui.i) it.next();
                    i11 = iVar4.f24126d;
                    if (i11 >= iVar5.f24126d) {
                        iVar4.f24126d = i11 + 1;
                        bVar2 = wVar2.f23222e;
                        this.f23173e = iVar5;
                        this.f23174h = wVar2;
                        this.f23175i = it;
                        this.f23176j = 4;
                        if (((ui.h) bVar2).h(iVar4, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                iVar3 = this.f23177k;
                i10 = iVar3.f24124b;
                wVar = this.f23178l;
                if (i10 == -1) {
                    ui.b bVar11 = wVar.f23222e;
                    this.f23173e = null;
                    this.f23174h = null;
                    this.f23175i = null;
                    this.f23176j = 5;
                    objG = ((ui.h) bVar11).g(iVar3, this);
                    if (objG == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    return objG;
                }
                iVar3.f24124b = -1;
                bVar = wVar.f23222e;
                this.f23173e = null;
                this.f23174h = null;
                this.f23175i = null;
                this.f23176j = 6;
                if (((ui.h) bVar).h(iVar3, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 5:
                uh.a.l0(obj);
                return obj;
            case 6:
                uh.a.l0(obj);
                return mm.n.f17980a;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
