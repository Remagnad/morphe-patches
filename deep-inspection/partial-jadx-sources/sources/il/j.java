package il;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.sec.android.app.launcher.bnr.SCloudBnrMain;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements j8.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SCloudBnrMain f14576a;

    public j(SCloudBnrMain sCloudBnrMain) {
        this.f14576a = sCloudBnrMain;
    }

    @Override // j8.i
    public final void a(BnrUtils.BnrResult bnrResult, boolean z2) {
        gi.k.m(bnrResult, "result");
        SCloudBnrMain sCloudBnrMain = this.f14576a;
        Context context = sCloudBnrMain.getContext();
        SCloudBnrMain sCloudBnrMain2 = this.f14576a;
        LogTagBuildersKt.infoToFile$default(sCloudBnrMain, context, sCloudBnrMain2.getScope(), "[Restore Complete] result-" + bnrResult.getResult() + ", isCover-" + z2, null, 8, null);
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && !z2) {
            new Handler(Looper.getMainLooper()).postDelayed(new cl.j(1, sCloudBnrMain2), 3000L);
        } else {
            BnrUtils.INSTANCE.onCompleted();
            BuildersKt__Builders_commonKt.launch$default(sCloudBnrMain2.getScope(), null, null, new i(sCloudBnrMain2, null), 3, null);
        }
    }
}
