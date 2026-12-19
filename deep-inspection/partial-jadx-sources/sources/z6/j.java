package z6;

import androidx.viewpager.widget.ViewPager;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.plugins.monetize.Monetize;
import ka.d1;
import ka.y1;
import kotlin.jvm.internal.v;
import p8.t;

/* JADX INFO: loaded from: classes.dex */
public final class j implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26250a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f26251b;

    public /* synthetic */ j(int i6, Object obj) {
        this.f26250a = i6;
        this.f26251b = obj;
    }

    @Override // z6.d
    public final void a() {
    }

    @Override // z6.d
    public final void b(g gVar) {
        int i6 = this.f26250a;
        Object obj = this.f26251b;
        switch (i6) {
            case 0:
                ((ViewPager) obj).setCurrentItem(gVar.f26223e);
                return;
            default:
                v vVar = new v();
                v vVar2 = new v();
                Object obj2 = gVar != null ? gVar.f26219a : null;
                if (!gi.k.d(obj2, "Personal")) {
                    if (gi.k.d(obj2, "Work")) {
                        vVar.f16615e = true;
                    } else if (gi.k.d(obj2, "Monetize")) {
                        vVar2.f16615e = true;
                        ((y1) obj).h().U0 = true;
                    }
                }
                y1 y1Var = (y1) obj;
                Object obj3 = gVar != null ? gVar.f26219a : null;
                LogTagBuildersKt.info(y1Var, "onTabSelected() tag: " + obj3 + ", workTabMode: " + vVar.f16615e + ", monetizeTabMode: " + vVar2.f16615e);
                int i10 = 5;
                y1Var.p(150L, new t(y1Var, vVar, i10, vVar2));
                if (y1Var.k()) {
                    ja.d dVar = y1Var.f16418p;
                    if (dVar.a()) {
                        y1.b(y1Var, vVar2.f16615e);
                        boolean z2 = vVar2.f16615e;
                        ga.g gVar2 = y1Var.w;
                        if (gVar2 != null) {
                            gVar2.f12105e.setMonetizeSelected(z2);
                        }
                        if (vVar2.f16615e) {
                            Monetize monetize = dVar.f15162j;
                            if (monetize != null) {
                                monetize.startMonetize();
                            }
                        } else if (gi.k.d(y1Var.h().V0, "Monetize")) {
                            y1Var.h().U0 = false;
                            y1Var.h().H0(y1Var.getContext());
                            Monetize monetize2 = dVar.f15162j;
                            if (monetize2 != null) {
                                monetize2.stopMonetize();
                            }
                        }
                    }
                }
                if (!vVar2.f16615e && vVar.f16615e != y1Var.h().T0) {
                    y1Var.p(150L, new d1(y1Var, i10));
                    if (vVar.f16615e) {
                        y1Var.o();
                    }
                    ga.c cVar = y1Var.f16424v;
                    if (cVar == null) {
                        gi.k.Z("applistContainerBinding");
                        throw null;
                    }
                    cVar.f12095k.setVisibility(!(vVar.f16615e && y1Var.f16414l.getSupportKnox()) ? 8 : 0);
                }
                ApplistViewModel applistViewModelH = y1Var.h();
                Object obj4 = gVar != null ? gVar.f26219a : null;
                String strValueOf = String.valueOf(obj4 instanceof String ? (String) obj4 : null);
                applistViewModelH.getClass();
                applistViewModelH.V0 = strValueOf;
                return;
        }
    }

    @Override // z6.d
    public final void c() {
    }
}
