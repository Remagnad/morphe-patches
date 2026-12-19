package s8;

import android.os.IBinder;
import android.view.IRemoteAnimationRunner;
import android.window.IOnBackInvokedCallback;
import com.android.internal.view.AppearanceRegion;
import com.honeyspace.common.log.LogTag;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class a extends b5.c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5.d f22022e = new b5.a();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f22023h = "BackAnimation";

    @Inject
    public a() {
    }

    @Override // b5.d
    public final void D(IOnBackInvokedCallback iOnBackInvokedCallback, IRemoteAnimationRunner iRemoteAnimationRunner) {
        this.f22022e.D(iOnBackInvokedCallback, iRemoteAnimationRunner);
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f22022e.asBinder();
    }

    @Override // b5.d
    public final void e() {
        this.f22022e.e();
    }

    @Override // b5.d
    public final void g(AppearanceRegion appearanceRegion) {
        this.f22022e.g(appearanceRegion);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22023h;
    }
}
