package g1;

import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.honeyspace.sdk.source.entity.PackageOperation;
import g9.f1;
import g9.n1;
import g9.r2;
import g9.t0;
import g9.z1;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class v implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11540e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FlowCollector f11541h;

    public /* synthetic */ v(FlowCollector flowCollector, int i6) {
        this.f11540e = i6;
        this.f11541h = flowCollector;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0022  */
    /* JADX WARN: Code duplicated, block: B:118:0x0183  */
    /* JADX WARN: Code duplicated, block: B:142:0x01ce  */
    /* JADX WARN: Code duplicated, block: B:166:0x0219  */
    /* JADX WARN: Code duplicated, block: B:188:0x0260  */
    /* JADX WARN: Code duplicated, block: B:206:0x02a4  */
    /* JADX WARN: Code duplicated, block: B:238:0x030f  */
    /* JADX WARN: Code duplicated, block: B:28:0x0062  */
    /* JADX WARN: Code duplicated, block: B:46:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:70:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:94:0x0138  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) throws Throwable {
        ll.j jVar;
        u uVar;
        x8.f fVar;
        g9.l0 l0Var;
        t0 t0Var;
        f1 f1Var;
        n1 n1Var;
        z1 z1Var;
        r2 r2Var;
        ll.e eVar;
        ll.i iVar;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f11540e;
        FlowCollector flowCollector = this.f11541h;
        switch (i6) {
            case 0:
                if (continuation instanceof u) {
                    uVar = (u) continuation;
                    int i10 = uVar.f11538h;
                    if ((i10 & Integer.MIN_VALUE) != 0) {
                        uVar.f11538h = i10 - Integer.MIN_VALUE;
                    } else {
                        uVar = new u(this, continuation);
                    }
                } else {
                    uVar = new u(this, continuation);
                }
                Object obj2 = uVar.f11537e;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i11 = uVar.f11538h;
                if (i11 != 0) {
                    if (i11 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj2);
                    return nVar;
                }
                uh.a.l0(obj2);
                l0 l0Var2 = (l0) obj;
                if (l0Var2 instanceof j) {
                    throw ((j) l0Var2).f11488a;
                }
                if (l0Var2 instanceof i) {
                    throw ((i) l0Var2).f11484a;
                }
                if (l0Var2 instanceof c) {
                    Object obj3 = ((c) l0Var2).f11439a;
                    uVar.f11538h = 1;
                    return flowCollector.emit(obj3, uVar) == coroutine_suspended ? coroutine_suspended : nVar;
                }
                if (l0Var2 instanceof m0) {
                    throw new IllegalStateException("This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542".toString());
                }
                throw new androidx.fragment.app.y();
            case 1:
                if (continuation instanceof x8.f) {
                    fVar = (x8.f) continuation;
                    int i12 = fVar.f25240h;
                    if ((i12 & Integer.MIN_VALUE) != 0) {
                        fVar.f25240h = i12 - Integer.MIN_VALUE;
                    } else {
                        fVar = new x8.f(this, continuation);
                    }
                } else {
                    fVar = new x8.f(this, continuation);
                }
                Object obj4 = fVar.f25239e;
                Object coroutine_suspended2 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i13 = fVar.f25240h;
                if (i13 != 0) {
                    if (i13 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj4);
                    return nVar;
                }
                uh.a.l0(obj4);
                if (!gi.k.d((ClassicDexModeHelper.Mode) obj, ClassicDexModeHelper.Mode.NONE.INSTANCE)) {
                    return nVar;
                }
                fVar.f25240h = 1;
                return flowCollector.emit(obj, fVar) == coroutine_suspended2 ? coroutine_suspended2 : nVar;
            case 2:
                if (continuation instanceof g9.l0) {
                    l0Var = (g9.l0) continuation;
                    int i14 = l0Var.f11852h;
                    if ((i14 & Integer.MIN_VALUE) != 0) {
                        l0Var.f11852h = i14 - Integer.MIN_VALUE;
                    } else {
                        l0Var = new g9.l0(this, continuation);
                    }
                } else {
                    l0Var = new g9.l0(this, continuation);
                }
                Object obj5 = l0Var.f11851e;
                Object coroutine_suspended3 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i15 = l0Var.f11852h;
                if (i15 != 0) {
                    if (i15 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj5);
                    return nVar;
                }
                uh.a.l0(obj5);
                PackageOperation packageOperation = (PackageOperation) obj;
                if (!((packageOperation instanceof PackageOperation.Added) || (packageOperation instanceof PackageOperation.Removed))) {
                    return nVar;
                }
                l0Var.f11852h = 1;
                return flowCollector.emit(obj, l0Var) == coroutine_suspended3 ? coroutine_suspended3 : nVar;
            case 3:
                if (continuation instanceof t0) {
                    t0Var = (t0) continuation;
                    int i16 = t0Var.f11981h;
                    if ((i16 & Integer.MIN_VALUE) != 0) {
                        t0Var.f11981h = i16 - Integer.MIN_VALUE;
                    } else {
                        t0Var = new t0(this, continuation);
                    }
                } else {
                    t0Var = new t0(this, continuation);
                }
                Object obj6 = t0Var.f11980e;
                Object coroutine_suspended4 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i17 = t0Var.f11981h;
                if (i17 != 0) {
                    if (i17 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj6);
                    return nVar;
                }
                uh.a.l0(obj6);
                PackageOperation packageOperation2 = (PackageOperation) obj;
                if (!((packageOperation2 instanceof PackageOperation.Added) || (packageOperation2 instanceof PackageOperation.Removed) || (packageOperation2 instanceof PackageOperation.Changed))) {
                    return nVar;
                }
                t0Var.f11981h = 1;
                return flowCollector.emit(obj, t0Var) == coroutine_suspended4 ? coroutine_suspended4 : nVar;
            case 4:
                if (continuation instanceof f1) {
                    f1Var = (f1) continuation;
                    int i18 = f1Var.f11737h;
                    if ((i18 & Integer.MIN_VALUE) != 0) {
                        f1Var.f11737h = i18 - Integer.MIN_VALUE;
                    } else {
                        f1Var = new f1(this, continuation);
                    }
                } else {
                    f1Var = new f1(this, continuation);
                }
                Object obj7 = f1Var.f11736e;
                Object coroutine_suspended5 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i19 = f1Var.f11737h;
                if (i19 != 0) {
                    if (i19 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj7);
                    return nVar;
                }
                uh.a.l0(obj7);
                PackageOperation packageOperation3 = (PackageOperation) obj;
                if (!((packageOperation3 instanceof PackageOperation.Added) || (packageOperation3 instanceof PackageOperation.Removed) || (packageOperation3 instanceof PackageOperation.Changed))) {
                    return nVar;
                }
                f1Var.f11737h = 1;
                return flowCollector.emit(obj, f1Var) == coroutine_suspended5 ? coroutine_suspended5 : nVar;
            case 5:
                if (continuation instanceof n1) {
                    n1Var = (n1) continuation;
                    int i20 = n1Var.f11900h;
                    if ((i20 & Integer.MIN_VALUE) != 0) {
                        n1Var.f11900h = i20 - Integer.MIN_VALUE;
                    } else {
                        n1Var = new n1(this, continuation);
                    }
                } else {
                    n1Var = new n1(this, continuation);
                }
                Object obj8 = n1Var.f11899e;
                Object coroutine_suspended6 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i21 = n1Var.f11900h;
                if (i21 != 0) {
                    if (i21 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj8);
                    return nVar;
                }
                uh.a.l0(obj8);
                PackageOperation packageOperation4 = (PackageOperation) obj;
                if (!((packageOperation4 instanceof PackageOperation.Added) || (packageOperation4 instanceof PackageOperation.Removed) || (packageOperation4 instanceof PackageOperation.Changed))) {
                    return nVar;
                }
                n1Var.f11900h = 1;
                return flowCollector.emit(obj, n1Var) == coroutine_suspended6 ? coroutine_suspended6 : nVar;
            case 6:
                if (continuation instanceof z1) {
                    z1Var = (z1) continuation;
                    int i22 = z1Var.f12071h;
                    if ((i22 & Integer.MIN_VALUE) != 0) {
                        z1Var.f12071h = i22 - Integer.MIN_VALUE;
                    } else {
                        z1Var = new z1(this, continuation);
                    }
                } else {
                    z1Var = new z1(this, continuation);
                }
                Object obj9 = z1Var.f12070e;
                Object coroutine_suspended7 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i23 = z1Var.f12071h;
                if (i23 != 0) {
                    if (i23 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj9);
                    return nVar;
                }
                uh.a.l0(obj9);
                PackageOperation packageOperation5 = (PackageOperation) obj;
                if (!((packageOperation5 instanceof PackageOperation.Added) || (packageOperation5 instanceof PackageOperation.Removed) || (packageOperation5 instanceof PackageOperation.Changed))) {
                    return nVar;
                }
                z1Var.f12071h = 1;
                return flowCollector.emit(obj, z1Var) == coroutine_suspended7 ? coroutine_suspended7 : nVar;
            case 7:
                if (continuation instanceof r2) {
                    r2Var = (r2) continuation;
                    int i24 = r2Var.f11963h;
                    if ((i24 & Integer.MIN_VALUE) != 0) {
                        r2Var.f11963h = i24 - Integer.MIN_VALUE;
                    } else {
                        r2Var = new r2(this, continuation);
                    }
                } else {
                    r2Var = new r2(this, continuation);
                }
                Object obj10 = r2Var.f11962e;
                Object coroutine_suspended8 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i25 = r2Var.f11963h;
                if (i25 != 0) {
                    if (i25 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj10);
                    return nVar;
                }
                uh.a.l0(obj10);
                PackageOperation packageOperation6 = (PackageOperation) obj;
                if (!((packageOperation6 instanceof PackageOperation.Added) || (packageOperation6 instanceof PackageOperation.Removed) || (packageOperation6 instanceof PackageOperation.Changed))) {
                    return nVar;
                }
                r2Var.f11963h = 1;
                return flowCollector.emit(obj, r2Var) == coroutine_suspended8 ? coroutine_suspended8 : nVar;
            case 8:
                if (continuation instanceof ll.e) {
                    eVar = (ll.e) continuation;
                    int i26 = eVar.f17283h;
                    if ((i26 & Integer.MIN_VALUE) != 0) {
                        eVar.f17283h = i26 - Integer.MIN_VALUE;
                    } else {
                        eVar = new ll.e(this, continuation);
                    }
                } else {
                    eVar = new ll.e(this, continuation);
                }
                Object obj11 = eVar.f17282e;
                Object coroutine_suspended9 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i27 = eVar.f17283h;
                if (i27 != 0) {
                    if (i27 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj11);
                    return nVar;
                }
                uh.a.l0(obj11);
                if (!(((OverviewEvent) obj) instanceof OverviewEvent.Initialized)) {
                    return nVar;
                }
                eVar.f17283h = 1;
                return flowCollector.emit(obj, eVar) == coroutine_suspended9 ? coroutine_suspended9 : nVar;
            case 9:
                if (continuation instanceof ll.i) {
                    iVar = (ll.i) continuation;
                    int i28 = iVar.f17290h;
                    if ((i28 & Integer.MIN_VALUE) != 0) {
                        iVar.f17290h = i28 - Integer.MIN_VALUE;
                    } else {
                        iVar = new ll.i(this, continuation);
                    }
                } else {
                    iVar = new ll.i(this, continuation);
                }
                Object obj12 = iVar.f17289e;
                Object coroutine_suspended10 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i29 = iVar.f17290h;
                if (i29 != 0) {
                    if (i29 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj12);
                    return nVar;
                }
                uh.a.l0(obj12);
                if (!(((OverviewEvent) obj) instanceof OverviewEvent.Initialized)) {
                    return nVar;
                }
                iVar.f17290h = 1;
                return flowCollector.emit(obj, iVar) == coroutine_suspended10 ? coroutine_suspended10 : nVar;
            default:
                if (continuation instanceof ll.j) {
                    jVar = (ll.j) continuation;
                    int i30 = jVar.f17293h;
                    if ((i30 & Integer.MIN_VALUE) != 0) {
                        jVar.f17293h = i30 - Integer.MIN_VALUE;
                    } else {
                        jVar = new ll.j(this, continuation);
                    }
                } else {
                    jVar = new ll.j(this, continuation);
                }
                Object obj13 = jVar.f17292e;
                Object coroutine_suspended11 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i31 = jVar.f17293h;
                if (i31 != 0) {
                    if (i31 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj13);
                    return nVar;
                }
                uh.a.l0(obj13);
                if (!((Boolean) obj).booleanValue()) {
                    return nVar;
                }
                jVar.f17293h = 1;
                return flowCollector.emit(obj, jVar) == coroutine_suspended11 ? coroutine_suspended11 : nVar;
        }
    }
}
