package i8;

import com.honeyspace.common.log.LogTag;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class j implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MutableStateFlow f14150e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final StateFlow f14151h;

    public j() {
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(Float.valueOf(0.0f));
        this.f14150e = MutableStateFlow;
        this.f14151h = FlowKt.asStateFlow(MutableStateFlow);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "BackgroundViewAlphaUpdater";
    }
}
