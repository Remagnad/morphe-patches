package ka;

import com.google.android.material.tabs.TabLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.AppScreen;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16383e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16384h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16384h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v1 v1Var = new v1(this.f16384h, continuation);
        v1Var.f16383e = ((Boolean) obj).booleanValue();
        return v1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v1 v1Var = (v1) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        v1Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f16383e;
        y1 y1Var = this.f16384h;
        boolean z3 = false;
        int i6 = 1;
        y1Var.h().L0(((Boolean) y1Var.h().N0.getValue()).booleanValue() || z2);
        LogTagBuildersKt.info(y1Var, "updateMonetizeTabItems() showWorkTab: " + y1Var.h().N0.getValue() + ", showMonetizeTab: " + z2);
        if (z2) {
            ga.c cVar = y1Var.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            TabLayout tabLayout = cVar.f12094j.f12100e;
            gi.k.l(tabLayout, "applistContainerBinding.…Button.workspaceTabLayout");
            int tabCount = tabLayout.getTabCount();
            boolean z9 = false;
            boolean z10 = false;
            for (int i10 = 0; i10 < tabCount; i10++) {
                z6.g gVarL = tabLayout.l(i10);
                if (gVarL != null) {
                    if (gi.k.d(gVarL.f26219a, "Personal")) {
                        z9 = true;
                    }
                    if (gi.k.d(gVarL.f26219a, "Monetize")) {
                        z10 = true;
                    }
                }
            }
            ArrayList arrayList = tabLayout.f5256j;
            if (!z9) {
                z6.g gVarM = tabLayout.m();
                gVarM.b(y1Var.f16414l.getAllAppsPersonalTab());
                gVarM.f26219a = "Personal";
                tabLayout.d(gVarM, arrayList.size(), arrayList.isEmpty());
            }
            if (!z10) {
                z6.g gVarM2 = tabLayout.m();
                TabLayout tabLayout2 = gVarM2.f26225g;
                if (tabLayout2 == null) {
                    throw new IllegalArgumentException("Tab not attached to a TabLayout");
                }
                gVarM2.b(tabLayout2.getResources().getText(R.string.monetize_tab));
                gVarM2.f26219a = "Monetize";
                z6.i iVar = gVarM2.f26226h;
                if (!gi.k.d(y1Var.h().f6695v0, AppScreen.Grid.INSTANCE) && !gi.k.d(y1Var.h().f6695v0, AppScreen.Select.INSTANCE) && !gi.k.d(y1Var.h().f6695v0, AppScreen.Drag.INSTANCE) && !gi.k.d(y1Var.h().f6695v0, AppScreen.CleanUp.INSTANCE)) {
                    z3 = true;
                }
                iVar.setEnabled(z3);
                tabLayout.d(gVarM2, arrayList.size(), arrayList.isEmpty());
            }
            if (y1Var.h().U0) {
                y1Var.n("Monetize");
                y1.b(y1Var, true);
                y1Var.h().H0(y1Var.getContext());
            }
            y1.f(y1Var, y1Var.h().T0, y1Var.h().U0);
            ga.c cVar2 = y1Var.f16424v;
            if (cVar2 == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            ga.e eVar = cVar2.f12094j;
            eVar.f12100e.L.clear();
            eVar.f12100e.c(new z6.j(i6, y1Var));
        }
        return mm.n.f17980a;
    }
}
