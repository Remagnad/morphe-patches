package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23140e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ui.i f23141h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f23142i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ w f23143j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f23144k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(w wVar, int i6, Continuation continuation) {
        super(1, continuation);
        this.f23143j = wVar;
        this.f23144k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new i(this.f23143j, this.f23144k, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((i) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0096 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:32:0x0097  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b1 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:37:0x00bc A[RETURN] */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x005a, code lost:
    
        if (r9 != 4) goto L35;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object invokeSuspend(Object obj) {
        ui.i iVar;
        int i6;
        ui.h hVar;
        int i10;
        ui.h hVar2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = this.f23142i;
        w wVar = this.f23143j;
        int i12 = 1;
        if (i11 != 0) {
            if (i11 != 1) {
                if (i11 != 2) {
                    if (i11 == 3) {
                        iVar = this.f23141h;
                        wVar = this.f23140e;
                        uh.a.l0(obj);
                        ui.b bVar = wVar.f23222e;
                        i10 = iVar.f24123a;
                        this.f23140e = wVar;
                        this.f23141h = null;
                        this.f23142i = 4;
                        hVar2 = (ui.h) bVar;
                        hVar2.getClass();
                        if (gi.k.w(hVar2.f24117a, new ui.d(i10, i12, hVar2), this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        this.f23140e = null;
                        this.f23142i = 5;
                        if (w.a(wVar, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else if (i11 != 4) {
                        if (i11 != 5) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj);
                    }
                }
                wVar = this.f23140e;
                uh.a.l0(obj);
                this.f23140e = null;
                this.f23142i = 5;
                if (w.a(wVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        ui.b bVar2 = wVar.f23222e;
        this.f23142i = 1;
        obj = ((ui.h) bVar2).a(this.f23144k, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        iVar = (ui.i) obj;
        if (iVar == null) {
            return null;
        }
        int i13 = 0;
        int i14 = iVar.f24125c;
        if (i14 == 0) {
            ui.b bVar3 = wVar.f23222e;
            i6 = iVar.f24123a;
            this.f23140e = wVar;
            this.f23142i = 2;
            hVar = (ui.h) bVar3;
            hVar.getClass();
            if (gi.k.w(hVar.f24117a, new ui.d(i6, i13, hVar), this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i14 != 2) {
                if (i14 == 3) {
                    ui.b bVar4 = wVar.f23222e;
                    i6 = iVar.f24123a;
                    this.f23140e = wVar;
                    this.f23142i = 2;
                    hVar = (ui.h) bVar4;
                    hVar.getClass();
                    if (gi.k.w(hVar.f24117a, new ui.d(i6, i13, hVar), this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            ui.b bVar5 = wVar.f23222e;
            int i15 = iVar.f24123a;
            this.f23140e = wVar;
            this.f23141h = iVar;
            this.f23142i = 3;
            ui.h hVar3 = (ui.h) bVar5;
            hVar3.getClass();
            if (gi.k.w(hVar3.f24117a, new ui.d(i15, i13, hVar3), this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            ui.b bVar6 = wVar.f23222e;
            i10 = iVar.f24123a;
            this.f23140e = wVar;
            this.f23141h = null;
            this.f23142i = 4;
            hVar2 = (ui.h) bVar6;
            hVar2.getClass();
            if (gi.k.w(hVar2.f24117a, new ui.d(i10, i12, hVar2), this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        this.f23140e = null;
        this.f23142i = 5;
        if (w.a(wVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
