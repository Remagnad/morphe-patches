package s8;

import android.os.IBinder;
import com.honeyspace.common.log.LogTag;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class b extends e5.c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ e5.d f22024e = new e5.a();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f22025h = "OneHanded";

    @Inject
    public b() {
    }

    @Override // e5.d
    public final void V() {
        this.f22024e.V();
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f22024e.asBinder();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22025h;
    }

    @Override // e5.d
    public final void v() {
        this.f22024e.v();
    }
}
