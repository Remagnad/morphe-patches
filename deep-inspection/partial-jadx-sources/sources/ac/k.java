package ac;

import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f382e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HomescreenViewModel f383h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ k(HomescreenViewModel homescreenViewModel, int i6) {
        super(0);
        this.f382e = i6;
        this.f383h = homescreenViewModel;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f382e;
        HomescreenViewModel homescreenViewModel = this.f383h;
        switch (i6) {
            case 0:
                sb.g gVar = homescreenViewModel.f6942l;
                return StateFlowKt.MutableStateFlow(gVar != null ? gVar.f22398c : null);
            default:
                return FlowKt.asStateFlow((MutableStateFlow) homescreenViewModel.f6943m.getValue());
        }
    }
}
