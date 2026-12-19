package pf;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.HashMap;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class u1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20282e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ lf.s f20283h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20284i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u1(lf.s sVar, WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20283h = sVar;
        this.f20284i = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        u1 u1Var = new u1(this.f20283h, this.f20284i, continuation);
        u1Var.f20282e = obj;
        return u1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u1 u1Var = (u1) create((lf.b) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        u1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        lf.b bVar = (lf.b) this.f20282e;
        lf.r rVar = this.f20283h.f17049m;
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        HomeScreen.Edit edit = HomeScreen.Edit.INSTANCE;
        HomeScreen.Grid grid = HomeScreen.Grid.INSTANCE;
        HomeScreen.Select select = HomeScreen.Select.INSTANCE;
        HashMap mapT0 = nm.u.t0(new mm.f(normal, Boxing.boxInt(((Number) rVar.f17027n.getValue()).intValue())), new mm.f(edit, Boxing.boxInt((int) ((Number) rVar.f17029o.getValue()).floatValue())), new mm.f(grid, Boxing.boxInt((int) ((Number) rVar.f17033q.getValue()).floatValue())), new mm.f(select, Boxing.boxInt((int) (((Number) rVar.f17036s.getValue()).intValue() / 0.93f))));
        WorkspaceViewModel workspaceViewModel = this.f20284i;
        workspaceViewModel.f7573c0 = mapT0;
        HoneyState honeyStateN = workspaceViewModel.N();
        int i6 = (Integer) mapT0.get(normal);
        if (i6 == null) {
            i6 = 0;
        }
        Object orDefault = mapT0.getOrDefault(honeyStateN, i6);
        gi.k.l(orDefault, "value.getOrDefault(chang…[HomeScreen.Normal] ?: 0)");
        workspaceViewModel.f7624v0.setValue(orDefault);
        Map mapQ0 = zn.a.q0(nm.u.t0(new mm.f(edit, Boxing.boxFloat(((Number) rVar.f17003a0.getValue()).floatValue() - bVar.f())), new mm.f(grid, Boxing.boxFloat(((Number) rVar.f17009d0.getValue()).floatValue() - bVar.f()))), of.f1.f19052v);
        workspaceViewModel.f7635z0 = mapQ0;
        workspaceViewModel.f7629x0.setValue(nm.u.s0(mapQ0, workspaceViewModel.N()));
        Map mapQ1 = zn.a.q0(nm.u.t0(new mm.f(select, Boxing.boxFloat((rVar.j() * 0.06999999f) / 2))), of.f1.A);
        workspaceViewModel.C0 = mapQ1;
        workspaceViewModel.A0.setValue(nm.u.s0(mapQ1, workspaceViewModel.N()));
        HashMap mapT1 = nm.u.t0(new mm.f(edit, Boxing.boxInt(rVar.u())), new mm.f(grid, Boxing.boxInt((bVar.c() / 2) + (bVar.f() / 2) + ((Number) rVar.K.getValue()).intValue())));
        Map mapQ2 = zn.a.q0(mapT1, new b0(mapT1));
        workspaceViewModel.P0 = mapQ2;
        workspaceViewModel.N0.setValue(nm.u.s0(mapQ2, workspaceViewModel.N()));
        return mm.n.f17980a;
    }
}
