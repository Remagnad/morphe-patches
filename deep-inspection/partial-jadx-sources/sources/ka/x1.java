package ka;

import com.google.android.material.tabs.TabLayout;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class x1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16401e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16402h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16402h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        x1 x1Var = new x1(this.f16402h, continuation);
        x1Var.f16401e = ((Boolean) obj).booleanValue();
        return x1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x1 x1Var = (x1) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        x1Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String str;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f16401e;
        y1 y1Var = this.f16402h;
        int i6 = 1;
        y1Var.h().L0(z2 || ((Boolean) y1Var.h().K0.getValue()).booleanValue());
        LogTagBuildersKt.info(y1Var, "updateWorkTabItems() showWorkTab: " + z2 + ", showMonetizeTab: " + y1Var.h().K0.getValue());
        if (z2 && !gi.k.d(y1Var.f16427z, OverlayAppsHelper.DATA_RESET_SEARCH)) {
            ga.c cVar = y1Var.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            TabLayout tabLayout = cVar.f12094j.f12100e;
            gi.k.l(tabLayout, "applistContainerBinding.…Button.workspaceTabLayout");
            int tabCount = tabLayout.getTabCount();
            int i10 = 0;
            boolean z3 = false;
            boolean z9 = false;
            while (true) {
                str = "Personal";
                if (i10 >= tabCount) {
                    break;
                }
                z6.g gVarL = tabLayout.l(i10);
                if (gVarL != null) {
                    if (gi.k.d(gVarL.f26219a, "Personal")) {
                        z3 = true;
                    }
                    if (gi.k.d(gVarL.f26219a, "Work")) {
                        z9 = true;
                    }
                }
                i10++;
            }
            WorkProfileStringCache workProfileStringCache = y1Var.f16414l;
            ArrayList arrayList = tabLayout.f5256j;
            if (!z3) {
                z6.g gVarM = tabLayout.m();
                gVarM.b(workProfileStringCache.getAllAppsPersonalTab());
                gVarM.f26219a = "Personal";
                tabLayout.d(gVarM, arrayList.size(), arrayList.isEmpty());
            }
            if (!z9) {
                z6.g gVarM2 = tabLayout.m();
                gVarM2.b(workProfileStringCache.getAllAppsWorkTab());
                gVarM2.f26219a = "Work";
                tabLayout.d(gVarM2, 1, arrayList.isEmpty());
                LogTagBuildersKt.info(y1Var, "allAppsPersonalTab: " + workProfileStringCache.getAllAppsPersonalTab() + ", allAppsWorkTab: " + workProfileStringCache.getAllAppsWorkTab());
                if (y1Var.j()) {
                    int color = y1Var.getContext().getResources().getColor(R.color.app_label_color, null);
                    tabLayout.setSelectedTabIndicatorColor(color);
                    tabLayout.setTabTextColors(TabLayout.j(color, color));
                }
            }
            ga.c cVar2 = y1Var.f16424v;
            if (cVar2 == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            ga.e eVar = cVar2.f12094j;
            eVar.f12100e.L.clear();
            eVar.f12100e.c(new z6.j(i6, y1Var));
            boolean z10 = !y1Var.getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean("work_profile_edu_shown", false);
            if (y1Var.k() && y1Var.h().U0) {
                str = "Monetize";
            } else if (y1Var.h().T0 || z10) {
                str = "Work";
            }
            y1Var.n(str);
        }
        return mm.n.f17980a;
    }
}
