package il;

import com.honeyspace.common.utils.BnrUtils;
import com.sec.android.app.launcher.bnr.SCloudBnrFront;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements j8.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SCloudBnrFront f14571a;

    public e(SCloudBnrFront sCloudBnrFront) {
        this.f14571a = sCloudBnrFront;
    }

    @Override // j8.i
    public final void a(BnrUtils.BnrResult bnrResult, boolean z2) {
        gi.k.m(bnrResult, "result");
        BnrUtils.INSTANCE.onCompleted();
        SCloudBnrFront sCloudBnrFront = this.f14571a;
        BuildersKt__Builders_commonKt.launch$default(sCloudBnrFront.getScope(), null, null, new d(sCloudBnrFront, null), 3, null);
    }
}
