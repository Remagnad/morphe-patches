package jc;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import dagger.hilt.EntryPoints;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15199e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15200h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(HotseatViewModel hotseatViewModel, int i6) {
        super(0);
        this.f15199e = i6;
        this.f15200h = hotseatViewModel;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f15199e;
        HotseatViewModel hotseatViewModel = this.f15200h;
        switch (i6) {
            case 0:
                return StateFlowKt.MutableStateFlow(hotseatViewModel.f6987h0);
            case 1:
                invoke();
                return nVar;
            case 2:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(hotseatViewModel.f6983e), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            case 3:
                invoke();
                return nVar;
            case 4:
                return FlowKt.asStateFlow((MutableStateFlow) hotseatViewModel.f0.getValue());
            case 5:
                invoke();
                return nVar;
            default:
                invoke();
                return nVar;
        }
    }

    public final void invoke() {
        HotseatViewModel hotseatViewModel = this.f15200h;
        switch (this.f15199e) {
            case 1:
                HotseatViewModel.j0(hotseatViewModel, true, false, null, true, null, false, 54);
                break;
            case 2:
            case 4:
            default:
                hotseatViewModel.g0(hotseatViewModel.f6989i0, true);
                break;
            case 3:
                hotseatViewModel.X();
                break;
            case 5:
                HotseatViewModel.U(hotseatViewModel, hotseatViewModel.L);
                break;
            case 6:
                HotseatViewModel.j0(hotseatViewModel, true, false, null, true, null, false, 54);
                break;
        }
    }
}
