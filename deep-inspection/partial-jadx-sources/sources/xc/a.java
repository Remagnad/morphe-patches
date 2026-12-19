package xc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25398e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25399h;

    public /* synthetic */ a(RecentscreenViewModel recentscreenViewModel, int i6) {
        this.f25398e = i6;
        this.f25399h = recentscreenViewModel;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f25398e;
        boolean z2 = false;
        RecentscreenViewModel recentscreenViewModel = this.f25399h;
        switch (i6) {
            case 0:
                Integer num = (Integer) obj;
                if (gi.k.d(recentscreenViewModel.G.getValue(), Boxing.boxBoolean(true)) && gi.k.d(recentscreenViewModel.I.getValue(), Boxing.boxBoolean(true))) {
                    if (num != null && num.intValue() == 1) {
                        z2 = true;
                    }
                    Boolean boolBoxBoolean = Boxing.boxBoolean(z2);
                    sf.e eVar = recentscreenViewModel.f7069i;
                    eVar.setValue(boolBoxBoolean);
                    if (((Boolean) eVar.getValue()).booleanValue() != recentscreenViewModel.b().getBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, true)) {
                        recentscreenViewModel.b().edit().putBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, ((Boolean) eVar.getValue()).booleanValue()).apply();
                    }
                    LogTagBuildersKt.info(recentscreenViewModel, "Sync HomeUp, isSuggestedAppsEnabled: " + eVar.getValue());
                }
                break;
            case 1:
                recentscreenViewModel.f7083x.setValue(Boxing.boxInt(((Number) obj).intValue()));
                break;
            default:
                tc.a aVar = (tc.a) obj;
                recentscreenViewModel.f7085z.setValue(Boxing.boxBoolean(aVar != null));
                recentscreenViewModel.B.setValue(aVar);
                break;
        }
        return nVar;
    }
}
