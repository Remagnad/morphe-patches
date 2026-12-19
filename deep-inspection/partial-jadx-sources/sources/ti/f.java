package ti;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f23112e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f23113h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ui.i f23114i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ui.i f23115j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23116k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ w f23117l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ int f23118m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ ui.i f23119n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ int f23120o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(w wVar, int i6, ui.i iVar, int i10, Continuation continuation) {
        super(1, continuation);
        this.f23117l = wVar;
        this.f23118m = i6;
        this.f23119n = iVar;
        this.f23120o = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new f(this.f23117l, this.f23118m, this.f23119n, this.f23120o, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((f) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0092  */
    /* JADX WARN: Code duplicated, block: B:21:0x0096  */
    /* JADX WARN: Code duplicated, block: B:23:0x00ad A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:27:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:28:0x00ba  */
    /* JADX WARN: Code duplicated, block: B:31:0x00c3 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:32:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:34:0x00d5 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:35:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:38:0x00ee A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:39:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:42:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:44:0x0115 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x0116  */
    /* JADX WARN: Code duplicated, block: B:47:0x012f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:49:0x0132  */
    /* JADX WARN: Code duplicated, block: B:51:0x0145 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:54:0x014a  */
    /* JADX WARN: Code duplicated, block: B:56:0x0162 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:57:0x0163  */
    /* JADX WARN: Code duplicated, block: B:60:0x0182 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:64:0x0192 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:65:0x0193 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ui.i iVar;
        ui.i iVar2;
        Object objA;
        ui.i iVar3;
        w wVar;
        ui.i iVar4;
        ui.i iVar5;
        ui.i iVar6;
        int i6;
        ui.i iVar7;
        ui.i iVar8;
        ui.b bVar;
        w wVar2;
        ui.b bVar2;
        ui.i iVar9;
        Object objB;
        ui.i iVar10;
        ui.i iVar11;
        ui.b bVar3;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f23116k;
        mm.n nVar = mm.n.f17980a;
        w wVar3 = this.f23117l;
        switch (i10) {
            case 0:
                uh.a.l0(obj);
                ui.b bVar4 = wVar3.f23222e;
                this.f23116k = 1;
                obj = ((ui.h) bVar4).c(this.f23118m, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar = (ui.i) obj;
                if (iVar != null) {
                    iVar2 = this.f23119n;
                    if (iVar2 != null) {
                        ui.b bVar5 = wVar3.f23222e;
                        int i11 = iVar2.f24123a;
                        this.f23112e = iVar2;
                        this.f23113h = wVar3;
                        this.f23114i = iVar;
                        this.f23115j = iVar2;
                        this.f23116k = 2;
                        objA = ((ui.h) bVar5).a(i11, this);
                        if (objA == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar3 = iVar2;
                        obj = objA;
                        wVar = wVar3;
                        iVar4 = iVar;
                        iVar5 = iVar3;
                        iVar6 = (ui.i) obj;
                        if (iVar6 != null) {
                            i6 = iVar6.f24124b;
                        } else {
                            i6 = -1;
                        }
                        iVar5.f24124b = i6;
                        if (iVar4.f24123a == iVar3.f24124b) {
                            return nVar;
                        }
                        this.f23112e = iVar3;
                        this.f23113h = wVar;
                        this.f23114i = iVar4;
                        this.f23115j = null;
                        this.f23116k = 3;
                        if (w.b(wVar, iVar3, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar7 = iVar3;
                        ui.b bVar6 = wVar.f23222e;
                        int i12 = iVar4.f24123a;
                        this.f23112e = iVar7;
                        this.f23113h = wVar;
                        this.f23114i = iVar4;
                        this.f23115j = iVar7;
                        this.f23116k = 4;
                        obj = ((ui.h) bVar6).b(i12, this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar8 = iVar7;
                        iVar7.f24126d = ((List) obj).size();
                        if (iVar8.f24124b == -1) {
                            iVar8.f24124b = iVar4.f24123a;
                            bVar2 = wVar.f23222e;
                            this.f23112e = wVar;
                            this.f23113h = null;
                            this.f23114i = null;
                            this.f23115j = null;
                            this.f23116k = 5;
                            if (((ui.h) bVar2).g(iVar8, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } else {
                            iVar8.f24124b = iVar4.f24123a;
                            bVar = wVar.f23222e;
                            this.f23112e = wVar;
                            this.f23113h = null;
                            this.f23114i = null;
                            this.f23115j = null;
                            this.f23116k = 6;
                            if (((ui.h) bVar).h(iVar8, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                        wVar2 = wVar;
                        this.f23112e = null;
                        this.f23113h = null;
                        this.f23116k = 10;
                        if (w.a(wVar2, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        ui.b bVar7 = wVar3.f23222e;
                        this.f23112e = wVar3;
                        this.f23113h = iVar;
                        this.f23116k = 7;
                        obj = ((ui.h) bVar7).c(this.f23120o, this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar9 = (ui.i) obj;
                        if (iVar9 != null) {
                            int i13 = iVar.f24123a;
                            iVar9.f24124b = i13;
                            ui.b bVar8 = wVar3.f23222e;
                            this.f23112e = wVar3;
                            this.f23113h = iVar9;
                            this.f23114i = iVar9;
                            this.f23116k = 8;
                            objB = ((ui.h) bVar8).b(i13, this);
                            if (objB == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            iVar10 = iVar9;
                            obj = objB;
                            iVar11 = iVar10;
                            iVar11.f24126d = ((List) obj).size();
                            bVar3 = wVar3.f23222e;
                            this.f23112e = wVar3;
                            this.f23113h = null;
                            this.f23114i = null;
                            this.f23116k = 9;
                            if (((ui.h) bVar3).h(iVar10, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                        wVar2 = wVar3;
                        this.f23112e = null;
                        this.f23113h = null;
                        this.f23116k = 10;
                        if (w.a(wVar2, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                return nVar;
            case 1:
                uh.a.l0(obj);
                iVar = (ui.i) obj;
                if (iVar != null) {
                    iVar2 = this.f23119n;
                    if (iVar2 != null) {
                        ui.b bVar9 = wVar3.f23222e;
                        int i14 = iVar2.f24123a;
                        this.f23112e = iVar2;
                        this.f23113h = wVar3;
                        this.f23114i = iVar;
                        this.f23115j = iVar2;
                        this.f23116k = 2;
                        objA = ((ui.h) bVar9).a(i14, this);
                        if (objA == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar3 = iVar2;
                        obj = objA;
                        wVar = wVar3;
                        iVar4 = iVar;
                        iVar5 = iVar3;
                        iVar6 = (ui.i) obj;
                        if (iVar6 != null) {
                            i6 = iVar6.f24124b;
                        } else {
                            i6 = -1;
                        }
                        iVar5.f24124b = i6;
                        if (iVar4.f24123a == iVar3.f24124b) {
                            return nVar;
                        }
                        this.f23112e = iVar3;
                        this.f23113h = wVar;
                        this.f23114i = iVar4;
                        this.f23115j = null;
                        this.f23116k = 3;
                        if (w.b(wVar, iVar3, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar7 = iVar3;
                        ui.b bVar10 = wVar.f23222e;
                        int i15 = iVar4.f24123a;
                        this.f23112e = iVar7;
                        this.f23113h = wVar;
                        this.f23114i = iVar4;
                        this.f23115j = iVar7;
                        this.f23116k = 4;
                        obj = ((ui.h) bVar10).b(i15, this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar8 = iVar7;
                        iVar7.f24126d = ((List) obj).size();
                        if (iVar8.f24124b == -1) {
                            iVar8.f24124b = iVar4.f24123a;
                            bVar2 = wVar.f23222e;
                            this.f23112e = wVar;
                            this.f23113h = null;
                            this.f23114i = null;
                            this.f23115j = null;
                            this.f23116k = 5;
                            if (((ui.h) bVar2).g(iVar8, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } else {
                            iVar8.f24124b = iVar4.f24123a;
                            bVar = wVar.f23222e;
                            this.f23112e = wVar;
                            this.f23113h = null;
                            this.f23114i = null;
                            this.f23115j = null;
                            this.f23116k = 6;
                            if (((ui.h) bVar).h(iVar8, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                        wVar2 = wVar;
                        this.f23112e = null;
                        this.f23113h = null;
                        this.f23116k = 10;
                        if (w.a(wVar2, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        ui.b bVar11 = wVar3.f23222e;
                        this.f23112e = wVar3;
                        this.f23113h = iVar;
                        this.f23116k = 7;
                        obj = ((ui.h) bVar11).c(this.f23120o, this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        iVar9 = (ui.i) obj;
                        if (iVar9 != null) {
                            int i16 = iVar.f24123a;
                            iVar9.f24124b = i16;
                            ui.b bVar12 = wVar3.f23222e;
                            this.f23112e = wVar3;
                            this.f23113h = iVar9;
                            this.f23114i = iVar9;
                            this.f23116k = 8;
                            objB = ((ui.h) bVar12).b(i16, this);
                            if (objB == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            iVar10 = iVar9;
                            obj = objB;
                            iVar11 = iVar10;
                            iVar11.f24126d = ((List) obj).size();
                            bVar3 = wVar3.f23222e;
                            this.f23112e = wVar3;
                            this.f23113h = null;
                            this.f23114i = null;
                            this.f23116k = 9;
                            if (((ui.h) bVar3).h(iVar10, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                        wVar2 = wVar3;
                        this.f23112e = null;
                        this.f23113h = null;
                        this.f23116k = 10;
                        if (w.a(wVar2, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                return nVar;
            case 2:
                iVar5 = this.f23115j;
                iVar4 = this.f23114i;
                wVar = (w) this.f23113h;
                iVar3 = (ui.i) this.f23112e;
                uh.a.l0(obj);
                iVar6 = (ui.i) obj;
                if (iVar6 != null) {
                    i6 = iVar6.f24124b;
                } else {
                    i6 = -1;
                }
                iVar5.f24124b = i6;
                if (iVar4.f24123a == iVar3.f24124b) {
                    return nVar;
                }
                this.f23112e = iVar3;
                this.f23113h = wVar;
                this.f23114i = iVar4;
                this.f23115j = null;
                this.f23116k = 3;
                if (w.b(wVar, iVar3, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar7 = iVar3;
                ui.b bVar13 = wVar.f23222e;
                int i17 = iVar4.f24123a;
                this.f23112e = iVar7;
                this.f23113h = wVar;
                this.f23114i = iVar4;
                this.f23115j = iVar7;
                this.f23116k = 4;
                obj = ((ui.h) bVar13).b(i17, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar8 = iVar7;
                iVar7.f24126d = ((List) obj).size();
                if (iVar8.f24124b == -1) {
                    iVar8.f24124b = iVar4.f24123a;
                    bVar2 = wVar.f23222e;
                    this.f23112e = wVar;
                    this.f23113h = null;
                    this.f23114i = null;
                    this.f23115j = null;
                    this.f23116k = 5;
                    if (((ui.h) bVar2).g(iVar8, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    iVar8.f24124b = iVar4.f24123a;
                    bVar = wVar.f23222e;
                    this.f23112e = wVar;
                    this.f23113h = null;
                    this.f23114i = null;
                    this.f23115j = null;
                    this.f23116k = 6;
                    if (((ui.h) bVar).h(iVar8, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                wVar2 = wVar;
                this.f23112e = null;
                this.f23113h = null;
                this.f23116k = 10;
                if (w.a(wVar2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return nVar;
            case 3:
                ui.i iVar12 = this.f23114i;
                w wVar4 = (w) this.f23113h;
                ui.i iVar13 = (ui.i) this.f23112e;
                uh.a.l0(obj);
                iVar4 = iVar12;
                iVar7 = iVar13;
                wVar = wVar4;
                ui.b bVar14 = wVar.f23222e;
                int i18 = iVar4.f24123a;
                this.f23112e = iVar7;
                this.f23113h = wVar;
                this.f23114i = iVar4;
                this.f23115j = iVar7;
                this.f23116k = 4;
                obj = ((ui.h) bVar14).b(i18, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                iVar8 = iVar7;
                iVar7.f24126d = ((List) obj).size();
                if (iVar8.f24124b == -1) {
                    iVar8.f24124b = iVar4.f24123a;
                    bVar2 = wVar.f23222e;
                    this.f23112e = wVar;
                    this.f23113h = null;
                    this.f23114i = null;
                    this.f23115j = null;
                    this.f23116k = 5;
                    if (((ui.h) bVar2).g(iVar8, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    iVar8.f24124b = iVar4.f24123a;
                    bVar = wVar.f23222e;
                    this.f23112e = wVar;
                    this.f23113h = null;
                    this.f23114i = null;
                    this.f23115j = null;
                    this.f23116k = 6;
                    if (((ui.h) bVar).h(iVar8, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                wVar2 = wVar;
                this.f23112e = null;
                this.f23113h = null;
                this.f23116k = 10;
                if (w.a(wVar2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return nVar;
            case 4:
                iVar7 = this.f23115j;
                iVar4 = this.f23114i;
                wVar = (w) this.f23113h;
                iVar8 = (ui.i) this.f23112e;
                uh.a.l0(obj);
                iVar7.f24126d = ((List) obj).size();
                if (iVar8.f24124b == -1) {
                    iVar8.f24124b = iVar4.f24123a;
                    bVar2 = wVar.f23222e;
                    this.f23112e = wVar;
                    this.f23113h = null;
                    this.f23114i = null;
                    this.f23115j = null;
                    this.f23116k = 5;
                    if (((ui.h) bVar2).g(iVar8, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    iVar8.f24124b = iVar4.f24123a;
                    bVar = wVar.f23222e;
                    this.f23112e = wVar;
                    this.f23113h = null;
                    this.f23114i = null;
                    this.f23115j = null;
                    this.f23116k = 6;
                    if (((ui.h) bVar).h(iVar8, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                wVar2 = wVar;
                this.f23112e = null;
                this.f23113h = null;
                this.f23116k = 10;
                if (w.a(wVar2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return nVar;
            case 5:
            case 6:
            case 9:
                wVar2 = (w) this.f23112e;
                uh.a.l0(obj);
                this.f23112e = null;
                this.f23113h = null;
                this.f23116k = 10;
                if (w.a(wVar2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return nVar;
            case 7:
                iVar = (ui.i) this.f23113h;
                wVar3 = (w) this.f23112e;
                uh.a.l0(obj);
                iVar9 = (ui.i) obj;
                if (iVar9 != null) {
                    int i19 = iVar.f24123a;
                    iVar9.f24124b = i19;
                    ui.b bVar15 = wVar3.f23222e;
                    this.f23112e = wVar3;
                    this.f23113h = iVar9;
                    this.f23114i = iVar9;
                    this.f23116k = 8;
                    objB = ((ui.h) bVar15).b(i19, this);
                    if (objB == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    iVar10 = iVar9;
                    obj = objB;
                    iVar11 = iVar10;
                    iVar11.f24126d = ((List) obj).size();
                    bVar3 = wVar3.f23222e;
                    this.f23112e = wVar3;
                    this.f23113h = null;
                    this.f23114i = null;
                    this.f23116k = 9;
                    if (((ui.h) bVar3).h(iVar10, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                wVar2 = wVar3;
                this.f23112e = null;
                this.f23113h = null;
                this.f23116k = 10;
                if (w.a(wVar2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return nVar;
            case 8:
                iVar11 = this.f23114i;
                iVar10 = (ui.i) this.f23113h;
                wVar3 = (w) this.f23112e;
                uh.a.l0(obj);
                iVar11.f24126d = ((List) obj).size();
                bVar3 = wVar3.f23222e;
                this.f23112e = wVar3;
                this.f23113h = null;
                this.f23114i = null;
                this.f23116k = 9;
                if (((ui.h) bVar3).h(iVar10, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                wVar2 = wVar3;
                this.f23112e = null;
                this.f23113h = null;
                this.f23116k = 10;
                if (w.a(wVar2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return nVar;
            case 10:
                uh.a.l0(obj);
                return nVar;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
