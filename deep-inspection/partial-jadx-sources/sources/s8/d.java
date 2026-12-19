package s8;

import android.app.PictureInPictureParams;
import android.content.ComponentName;
import android.content.pm.ActivityInfo;
import android.graphics.Rect;
import android.os.DeadObjectException;
import android.os.IBinder;
import android.view.SurfaceControl;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class d extends com.android.wm.shell.pip.c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public com.android.wm.shell.pip.d f22027e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ com.android.wm.shell.pip.d f22028h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f22029i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final c f22030j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f22031k;

    @Inject
    public d() {
        com.android.wm.shell.pip.a aVar = new com.android.wm.shell.pip.a();
        this.f22027e = aVar;
        this.f22028h = aVar;
        this.f22029i = "Pip";
        this.f22030j = new c(this);
        this.f22031k = new ArrayList();
    }

    @Override // com.android.wm.shell.pip.d
    public final void B(int i6, ComponentName componentName, Rect rect, SurfaceControl surfaceControl) {
        this.f22027e.B(i6, componentName, rect, surfaceControl);
    }

    @Override // com.android.wm.shell.pip.d
    public final void C() {
        try {
            this.f22027e.C();
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "fail: " + e3);
        }
    }

    @Override // com.android.wm.shell.pip.d
    public final void H(int i6) {
        this.f22028h.H(i6);
    }

    @Override // com.android.wm.shell.pip.d
    public final void I(int i6, boolean z2) {
        this.f22027e.I(i6, z2);
    }

    @Override // com.android.wm.shell.pip.d
    public final void Q(int i6, ComponentName componentName) {
        this.f22028h.Q(i6, componentName);
    }

    public final void Y(com.android.wm.shell.pip.d dVar) {
        LogTagBuildersKt.debug(this, "setProxy() called with: binder = " + dVar);
        try {
            this.f22027e.b(null);
        } catch (DeadObjectException e3) {
            LogTagBuildersKt.errorInfo(this, "setProxy: " + e3);
        }
        this.f22027e = dVar;
        dVar.b(this.f22030j);
    }

    @Override // com.android.wm.shell.pip.d
    public final void a(int i6, boolean z2) {
        this.f22028h.a(i6, z2);
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f22028h.asBinder();
    }

    @Override // com.android.wm.shell.pip.d
    public final void b(com.android.wm.shell.pip.g gVar) {
        gi.k.m(gVar, "listener");
        this.f22031k.add(gVar);
        this.f22027e.b(null);
        this.f22027e.b(gVar);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22029i;
    }

    @Override // com.android.wm.shell.pip.d
    public final Rect m(ComponentName componentName, ActivityInfo activityInfo, PictureInPictureParams pictureInPictureParams, int i6, Rect rect) {
        Rect rectM = this.f22027e.m(componentName, activityInfo, pictureInPictureParams, i6, rect);
        gi.k.l(rectM, "this._proxy.startSwipePi…atKeepClearArea\n        )");
        return rectM;
    }
}
