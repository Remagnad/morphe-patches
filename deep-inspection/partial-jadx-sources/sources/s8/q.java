package s8;

import android.os.IBinder;
import com.honeyspace.common.log.LogTag;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class q extends com.android.wm.shell.startingsurface.c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public com.android.wm.shell.startingsurface.d f22068e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ com.android.wm.shell.startingsurface.d f22069h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f22070i;

    @Inject
    public q() {
        com.android.wm.shell.startingsurface.a aVar = new com.android.wm.shell.startingsurface.a();
        this.f22068e = aVar;
        this.f22069h = aVar;
        this.f22070i = "StartingWindow";
    }

    @Override // com.android.wm.shell.startingsurface.d
    public final void A(com.android.wm.shell.startingsurface.g gVar) {
        this.f22069h.A(gVar);
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f22069h.asBinder();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22070i;
    }
}
