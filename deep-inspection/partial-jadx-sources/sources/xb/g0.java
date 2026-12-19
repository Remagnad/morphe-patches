package xb;

import android.graphics.PointF;
import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class g0 extends kotlin.jvm.internal.j implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25325e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(int i6, m0 m0Var) {
        super(1, m0Var, m0.class, "updateMinusOnePageVisibility", "updateMinusOnePageVisibility(F)V");
        this.f25325e = i6;
        if (i6 == 1) {
            super(1, m0Var, m0.class, "onOverlayScrollChanged", "onOverlayScrollChanged(F)V");
            return;
        }
        if (i6 == 2) {
            super(1, m0Var, m0.class, "resetMove", "resetMove(Z)V");
            return;
        }
        if (i6 == 3) {
            super(1, m0Var, m0.class, "onStateChangeToHomeOrMinusOne", "onStateChangeToHomeOrMinusOne(Z)V");
            return;
        }
        if (i6 == 4) {
            super(1, m0Var, m0.class, "getScrollableFlag", "getScrollableFlag(Landroid/graphics/PointF;)I");
        } else if (i6 != 5) {
        } else {
            super(1, m0Var, m0.class, "isTapVacantCell", "isTapVacantCell(Landroid/graphics/PointF;)Z");
        }
    }

    public final void a(float f10) {
        switch (this.f25325e) {
            case 0:
                m0 m0Var = (m0) this.receiver;
                m0Var.getClass();
                m0Var.f25361p.updateMinusOnePageVisibility(Math.abs(f10) >= 0.5f);
                return;
            default:
                m0 m0Var2 = (m0) this.receiver;
                m0Var2.getClass();
                m0Var2.f25361p.updateMinusOnePageVisibility(Math.abs(f10) >= 0.5f);
                float f11 = f10 * m0Var2.getContext().getResources().getDisplayMetrics().widthPixels * (m0Var2.getContext().getResources().getConfiguration().getLayoutDirection() == 1 ? -1 : 1);
                HomeView homeView = m0Var2.f25368x;
                if (homeView == null) {
                    gi.k.Z("homeView");
                    throw null;
                }
                homeView.setX(f11);
                if (f11 == 0.0f) {
                    m0Var2.f().updateSpayHandler();
                    return;
                }
                return;
        }
    }

    public final void invoke(boolean z2) {
        Bundle bundle;
        switch (this.f25325e) {
            case 2:
                m0 m0Var = (m0) this.receiver;
                if (z2) {
                    m0Var.getClass();
                    return;
                }
                HomeView homeView = m0Var.f25368x;
                if (homeView == null) {
                    gi.k.Z("homeView");
                    throw null;
                }
                homeView.setX(0.0f);
                HomeView homeView2 = m0Var.f25368x;
                if (homeView2 != null) {
                    homeView2.setAlpha(1.0f);
                    return;
                } else {
                    gi.k.Z("homeView");
                    throw null;
                }
            default:
                m0 m0Var2 = (m0) this.receiver;
                if (z2) {
                    BuildersKt__Builders_commonKt.launch$default(m0Var2.getHoneyPotScope(), null, null, new p(m0Var2, "InvalidateWorkspace", mm.n.f17980a, null), 3, null);
                    return;
                }
                MutableStateFlow state = HoneySharedDataKt.getState(m0Var2.f25352e, SharedDataConstants.WORKSPACE_SHARED_STATE);
                if (state == null || (bundle = (Bundle) state.getValue()) == null) {
                    return;
                }
                bundle.putBoolean(SharedDataConstants.WORKSPACE_IS_DISCOVER_PAGE_TOTALLY_SHOWN, true);
                LogTagBuildersKt.info(m0Var2, "is totally in discover page");
                return;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        HoneyPot honeyPot;
        mm.n nVar = mm.n.f17980a;
        boolean z2 = false;
        z2 = false;
        switch (this.f25325e) {
            case 0:
                a(((Number) obj).floatValue());
                return nVar;
            case 1:
                a(((Number) obj).floatValue());
                return nVar;
            case 2:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 3:
                invoke(((Boolean) obj).booleanValue());
                return nVar;
            case 4:
                PointF pointF = (PointF) obj;
                gi.k.m(pointF, "p0");
                m0 m0Var = (m0) this.receiver;
                m0Var.getClass();
                Honey child = m0Var.getChild(HoneyType.WORKSPACE.getType());
                honeyPot = child instanceof HoneyPot ? (HoneyPot) child : null;
                return Integer.valueOf(honeyPot != null ? honeyPot.getScrollableStatus(pointF) : 0);
            default:
                PointF pointF2 = (PointF) obj;
                gi.k.m(pointF2, "p0");
                m0 m0Var2 = (m0) this.receiver;
                m0Var2.getClass();
                Honey child2 = m0Var2.getChild(HoneyType.WORKSPACE.getType());
                HoneyPot honeyPot2 = child2 instanceof HoneyPot ? (HoneyPot) child2 : null;
                if (honeyPot2 != null ? honeyPot2.isTapVacantCellEvent(pointF2) : true) {
                    Honey child3 = m0Var2.getChild(HoneyType.HOTSEAT.getType());
                    honeyPot = child3 instanceof HoneyPot ? (HoneyPot) child3 : null;
                    if (honeyPot != null ? honeyPot.isTapVacantCellEvent(pointF2) : true) {
                        z2 = true;
                    }
                }
                return Boolean.valueOf(z2);
        }
    }
}
