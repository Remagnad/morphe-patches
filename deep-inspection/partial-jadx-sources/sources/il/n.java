package il;

import android.content.Context;
import com.honeyspace.common.utils.BnrUtils;
import com.sec.android.app.launcher.bnr.SmartSwitchReceiver;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements j8.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SmartSwitchReceiver f14587a;

    public n(SmartSwitchReceiver smartSwitchReceiver) {
        this.f14587a = smartSwitchReceiver;
    }

    @Override // j8.i
    public final void a(BnrUtils.BnrResult bnrResult, boolean z2) {
        gi.k.m(bnrResult, "result");
        BnrUtils bnrUtils = BnrUtils.INSTANCE;
        SmartSwitchReceiver smartSwitchReceiver = this.f14587a;
        Context context = smartSwitchReceiver.f8142k;
        if (context == null) {
            gi.k.Z("context");
            throw null;
        }
        bnrUtils.resetSmartSwitchStartKey(context);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new m(smartSwitchReceiver, bnrResult, null), 3, null);
    }
}
