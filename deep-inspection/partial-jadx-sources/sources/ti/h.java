package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f23133e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23134h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f23135i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f23136j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f23137k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ w f23138l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ ui.i f23139m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(int i6, int i10, kotlin.jvm.internal.x xVar, w wVar, ui.i iVar, Continuation continuation) {
        super(1, continuation);
        this.f23135i = i6;
        this.f23136j = i10;
        this.f23137k = xVar;
        this.f23138l = wVar;
        this.f23139m = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new h(this.f23135i, this.f23136j, this.f23137k, this.f23138l, this.f23139m, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((h) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:26:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:28:0x00b7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:29:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:32:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:33:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:36:0x00ce A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:39:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:41:0x00e7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:42:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:44:0x00f9 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:47:0x0109 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:50:0x010e  */
    /* JADX WARN: Code duplicated, block: B:52:0x0121 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:55:0x0130 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:58:0x0135  */
    /* JADX WARN: Code duplicated, block: B:60:0x014a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:63:0x0155 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objG;
        kotlin.jvm.internal.x xVar;
        Object objC;
        Object objA;
        ui.i iVar;
        ui.i iVar2;
        int i6;
        ui.b bVar;
        ui.b bVar2;
        Object objC2;
        ui.i iVar3;
        ui.b bVar3;
        ui.i iVar4;
        ui.b bVar4;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f23134h;
        int i11 = this.f23135i;
        ui.i iVar5 = this.f23139m;
        int i12 = this.f23136j;
        kotlin.jvm.internal.x xVar2 = this.f23137k;
        w wVar = this.f23138l;
        switch (i10) {
            case 0:
                uh.a.l0(obj);
                int i13 = (i11 == -1 || i11 > i12) ? i12 : i12 - 1;
                ui.b bVar5 = wVar.f23222e;
                ui.i iVar6 = new ui.i(0, 2, i13, (String) null, 0, (String) null, 0, 0, (String) null, 1011);
                this.f23133e = xVar2;
                this.f23134h = 1;
                objG = ((ui.h) bVar5).g(iVar6, this);
                if (objG == coroutine_suspended) {
                    return coroutine_suspended;
                }
                xVar = xVar2;
                xVar.f16617e = (int) ((Number) objG).longValue();
                if (iVar5 != null) {
                    ui.b bVar6 = wVar.f23222e;
                    this.f23133e = null;
                    this.f23134h = 6;
                    objC = ((ui.h) bVar6).c(i11, this);
                    if (objC == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iVar3 = (ui.i) objC;
                    if (iVar3 != null) {
                        iVar3.f24126d = 1;
                        iVar3.f24124b = xVar2.f16617e;
                        bVar3 = wVar.f23222e;
                        this.f23134h = 7;
                        if (((ui.h) bVar3).h(iVar3, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    ui.b bVar7 = wVar.f23222e;
                    this.f23134h = 8;
                    objC2 = ((ui.h) bVar7).c(i12, this);
                    if (objC2 == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iVar4 = (ui.i) objC2;
                    if (iVar4 != null) {
                        iVar4.f24126d = 0;
                        iVar4.f24124b = xVar2.f16617e;
                        bVar4 = wVar.f23222e;
                        this.f23134h = 9;
                        if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    this.f23134h = 10;
                    if (w.a(wVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    return mm.n.f17980a;
                }
                ui.b bVar8 = wVar.f23222e;
                int i14 = iVar5.f24123a;
                this.f23133e = iVar5;
                this.f23134h = 2;
                objA = ((ui.h) bVar8).a(i14, this);
                if (objA == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar = iVar5;
                iVar2 = (ui.i) objA;
                if (iVar2 != null) {
                    i6 = iVar2.f24124b;
                } else {
                    i6 = -1;
                }
                iVar.f24124b = i6;
                this.f23133e = null;
                this.f23134h = 3;
                if (w.b(wVar, iVar5, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar5.f24126d = 1;
                if (iVar5.f24124b == -1) {
                    iVar5.f24124b = xVar2.f16617e;
                    bVar2 = wVar.f23222e;
                    this.f23134h = 4;
                    if (((ui.h) bVar2).g(iVar5, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    iVar5.f24124b = xVar2.f16617e;
                    bVar = wVar.f23222e;
                    this.f23134h = 5;
                    if (((ui.h) bVar).h(iVar5, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                ui.b bVar9 = wVar.f23222e;
                this.f23134h = 8;
                objC2 = ((ui.h) bVar9).c(i12, this);
                if (objC2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar4 = (ui.i) objC2;
                if (iVar4 != null) {
                    iVar4.f24126d = 0;
                    iVar4.f24124b = xVar2.f16617e;
                    bVar4 = wVar.f23222e;
                    this.f23134h = 9;
                    if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                this.f23134h = 10;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 1:
                kotlin.jvm.internal.x xVar3 = (kotlin.jvm.internal.x) this.f23133e;
                uh.a.l0(obj);
                xVar = xVar3;
                objG = obj;
                xVar.f16617e = (int) ((Number) objG).longValue();
                if (iVar5 != null) {
                    ui.b bVar10 = wVar.f23222e;
                    this.f23133e = null;
                    this.f23134h = 6;
                    objC = ((ui.h) bVar10).c(i11, this);
                    if (objC == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iVar3 = (ui.i) objC;
                    if (iVar3 != null) {
                        iVar3.f24126d = 1;
                        iVar3.f24124b = xVar2.f16617e;
                        bVar3 = wVar.f23222e;
                        this.f23134h = 7;
                        if (((ui.h) bVar3).h(iVar3, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    ui.b bVar11 = wVar.f23222e;
                    this.f23134h = 8;
                    objC2 = ((ui.h) bVar11).c(i12, this);
                    if (objC2 == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iVar4 = (ui.i) objC2;
                    if (iVar4 != null) {
                        iVar4.f24126d = 0;
                        iVar4.f24124b = xVar2.f16617e;
                        bVar4 = wVar.f23222e;
                        this.f23134h = 9;
                        if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    this.f23134h = 10;
                    if (w.a(wVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    return mm.n.f17980a;
                }
                ui.b bVar12 = wVar.f23222e;
                int i15 = iVar5.f24123a;
                this.f23133e = iVar5;
                this.f23134h = 2;
                objA = ((ui.h) bVar12).a(i15, this);
                if (objA == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar = iVar5;
                iVar2 = (ui.i) objA;
                if (iVar2 != null) {
                    i6 = iVar2.f24124b;
                } else {
                    i6 = -1;
                }
                iVar.f24124b = i6;
                this.f23133e = null;
                this.f23134h = 3;
                if (w.b(wVar, iVar5, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar5.f24126d = 1;
                if (iVar5.f24124b == -1) {
                    iVar5.f24124b = xVar2.f16617e;
                    bVar2 = wVar.f23222e;
                    this.f23134h = 4;
                    if (((ui.h) bVar2).g(iVar5, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    iVar5.f24124b = xVar2.f16617e;
                    bVar = wVar.f23222e;
                    this.f23134h = 5;
                    if (((ui.h) bVar).h(iVar5, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                ui.b bVar13 = wVar.f23222e;
                this.f23134h = 8;
                objC2 = ((ui.h) bVar13).c(i12, this);
                if (objC2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar4 = (ui.i) objC2;
                if (iVar4 != null) {
                    iVar4.f24126d = 0;
                    iVar4.f24124b = xVar2.f16617e;
                    bVar4 = wVar.f23222e;
                    this.f23134h = 9;
                    if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                this.f23134h = 10;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 2:
                ui.i iVar7 = (ui.i) this.f23133e;
                uh.a.l0(obj);
                iVar = iVar7;
                objA = obj;
                iVar2 = (ui.i) objA;
                if (iVar2 != null) {
                    i6 = iVar2.f24124b;
                } else {
                    i6 = -1;
                }
                iVar.f24124b = i6;
                this.f23133e = null;
                this.f23134h = 3;
                if (w.b(wVar, iVar5, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar5.f24126d = 1;
                if (iVar5.f24124b == -1) {
                    iVar5.f24124b = xVar2.f16617e;
                    bVar2 = wVar.f23222e;
                    this.f23134h = 4;
                    if (((ui.h) bVar2).g(iVar5, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    iVar5.f24124b = xVar2.f16617e;
                    bVar = wVar.f23222e;
                    this.f23134h = 5;
                    if (((ui.h) bVar).h(iVar5, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                ui.b bVar14 = wVar.f23222e;
                this.f23134h = 8;
                objC2 = ((ui.h) bVar14).c(i12, this);
                if (objC2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar4 = (ui.i) objC2;
                if (iVar4 != null) {
                    iVar4.f24126d = 0;
                    iVar4.f24124b = xVar2.f16617e;
                    bVar4 = wVar.f23222e;
                    this.f23134h = 9;
                    if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                this.f23134h = 10;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 3:
                uh.a.l0(obj);
                iVar5.f24126d = 1;
                if (iVar5.f24124b == -1) {
                    iVar5.f24124b = xVar2.f16617e;
                    bVar2 = wVar.f23222e;
                    this.f23134h = 4;
                    if (((ui.h) bVar2).g(iVar5, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    iVar5.f24124b = xVar2.f16617e;
                    bVar = wVar.f23222e;
                    this.f23134h = 5;
                    if (((ui.h) bVar).h(iVar5, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                ui.b bVar15 = wVar.f23222e;
                this.f23134h = 8;
                objC2 = ((ui.h) bVar15).c(i12, this);
                if (objC2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar4 = (ui.i) objC2;
                if (iVar4 != null) {
                    iVar4.f24126d = 0;
                    iVar4.f24124b = xVar2.f16617e;
                    bVar4 = wVar.f23222e;
                    this.f23134h = 9;
                    if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                this.f23134h = 10;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 4:
            case 5:
            case 7:
                uh.a.l0(obj);
                ui.b bVar16 = wVar.f23222e;
                this.f23134h = 8;
                objC2 = ((ui.h) bVar16).c(i12, this);
                if (objC2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar4 = (ui.i) objC2;
                if (iVar4 != null) {
                    iVar4.f24126d = 0;
                    iVar4.f24124b = xVar2.f16617e;
                    bVar4 = wVar.f23222e;
                    this.f23134h = 9;
                    if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                this.f23134h = 10;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 6:
                uh.a.l0(obj);
                objC = obj;
                iVar3 = (ui.i) objC;
                if (iVar3 != null) {
                    iVar3.f24126d = 1;
                    iVar3.f24124b = xVar2.f16617e;
                    bVar3 = wVar.f23222e;
                    this.f23134h = 7;
                    if (((ui.h) bVar3).h(iVar3, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                ui.b bVar17 = wVar.f23222e;
                this.f23134h = 8;
                objC2 = ((ui.h) bVar17).c(i12, this);
                if (objC2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar4 = (ui.i) objC2;
                if (iVar4 != null) {
                    iVar4.f24126d = 0;
                    iVar4.f24124b = xVar2.f16617e;
                    bVar4 = wVar.f23222e;
                    this.f23134h = 9;
                    if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                this.f23134h = 10;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 8:
                uh.a.l0(obj);
                objC2 = obj;
                iVar4 = (ui.i) objC2;
                if (iVar4 != null) {
                    iVar4.f24126d = 0;
                    iVar4.f24124b = xVar2.f16617e;
                    bVar4 = wVar.f23222e;
                    this.f23134h = 9;
                    if (((ui.h) bVar4).h(iVar4, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                this.f23134h = 10;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 9:
                uh.a.l0(obj);
                this.f23134h = 10;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return mm.n.f17980a;
            case 10:
                uh.a.l0(obj);
                return mm.n.f17980a;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
