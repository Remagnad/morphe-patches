package hc;

import android.content.Context;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.entity.HoneyPot;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends HoneyPot {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f13247e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CombinedDexInfo f13248h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ic.a f13249i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Job f13250j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f13251k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(Context context, HoneySharedData honeySharedData, CombinedDexInfo combinedDexInfo) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        this.f13247e = honeySharedData;
        this.f13248h = combinedDexInfo;
        this.f13251k = gi.k.G(new c(0, this));
    }

    public abstract void a(boolean z2);

    public final void b() {
        if (this.f13248h.isDockedTaskbar().getValue().booleanValue()) {
            MutableStateFlow mutableStateFlow = (MutableStateFlow) this.f13251k.getValue();
            a(mutableStateFlow != null ? ((Boolean) mutableStateFlow.getValue()).booleanValue() : false);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public void onCreate() {
        super.onCreate();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public void onViewCreated() {
        super.onViewCreated();
        mm.j jVar = this.f13251k;
        MutableStateFlow mutableStateFlow = (MutableStateFlow) jVar.getValue();
        a(mutableStateFlow != null ? ((Boolean) mutableStateFlow.getValue()).booleanValue() : false);
        Job job = this.f13250j;
        if (job != null && job.isActive()) {
            Job job2 = this.f13250j;
            if (job2 == null) {
                gi.k.Z("monitoringJob");
                throw null;
            }
            Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
        }
        MutableStateFlow mutableStateFlow2 = (MutableStateFlow) jVar.getValue();
        if (mutableStateFlow2 == null) {
            throw new IllegalStateException("launcherShowing not valid".toString());
        }
        this.f13250j = FlowKt.launchIn(FlowKt.onEach(mutableStateFlow2, new d(this, null)), getHoneyPotScope());
    }
}
