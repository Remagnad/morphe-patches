package hc;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f13518e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f13519h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DisplayType f13520i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(q1 q1Var, DisplayType displayType, Continuation continuation) {
        super(2, continuation);
        this.f13519h = q1Var;
        this.f13520i = displayType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v0 v0Var = new v0(this.f13519h, this.f13520i, continuation);
        v0Var.f13518e = ((Boolean) obj).booleanValue();
        return v0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v0 v0Var = (v0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        v0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f13518e;
        q1 q1Var = this.f13519h;
        h0 h0Var = q1Var.E;
        if (h0Var == null) {
            gi.k.Z("hotseatAdapter");
            throw null;
        }
        h0Var.k(q1Var.k().J(), z2);
        q1Var.k().b0();
        MutableStateFlow state = HoneySharedDataKt.getState(q1Var.f13443l, "HotseatCount");
        gi.k.j(state);
        state.setValue(Boxing.boxInt(q1Var.k().J().size()));
        if (q1Var.m()) {
            HotseatCellLayout hotseatCellLayout = q1Var.D;
            if (hotseatCellLayout == null) {
                gi.k.Z("hotseatCellLayout");
                throw null;
            }
            hotseatCellLayout.D();
        }
        if (ModelFeature.Companion.isFoldModel()) {
            if (this.f13520i != q1.f(q1Var).b()) {
                q1.f(q1Var).a(q1Var.getContext().getResources().getConfiguration().semDisplayDeviceType);
            }
        }
        return mm.n.f17980a;
    }
}
