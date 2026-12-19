package jc;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class t0 extends kotlin.jvm.internal.j implements um.a {
    public t0(HotseatViewModel hotseatViewModel) {
        super(0, hotseatViewModel, HotseatViewModel.class, "refreshIconAndLabel", "refreshIconAndLabel()V");
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        HotseatViewModel hotseatViewModel = (HotseatViewModel) this.receiver;
        hotseatViewModel.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new u0(hotseatViewModel, null), 3, null);
        return mm.n.f17980a;
    }
}
