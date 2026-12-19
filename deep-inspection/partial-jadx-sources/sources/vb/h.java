package vb;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Parcel;
import android.os.RemoteException;
import android.support.v4.media.k;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.concurrent.LinkedBlockingQueue;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements d, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f24424e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SALogging f24425h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f24426i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ig.c f24427j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f24428k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f24429l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f24430m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f24431n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f24432o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final g f24433p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final g f24434q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final LinkedBlockingQueue f24435r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public SPayHandler f24436s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public um.c f24437t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final k f24438u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final androidx.dynamicanimation.animation.b f24439v;

    @Inject
    public h(@ApplicationContext Context context, SALogging sALogging) {
        gi.k.m(context, "context");
        gi.k.m(sALogging, "saLogging");
        this.f24424e = context;
        this.f24425h = sALogging;
        this.f24426i = "PageOverlayMover";
        this.f24433p = new g(0, this);
        this.f24434q = new g(1, this);
        this.f24435r = new LinkedBlockingQueue();
        this.f24438u = new k(2, this);
        this.f24439v = new androidx.dynamicanimation.animation.b(1, this);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x008a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:26:0x008c  */
    /* JADX WARN: Code duplicated, block: B:27:0x008f  */
    /* JADX WARN: Code duplicated, block: B:31:0x00aa A[Catch: all -> 0x00b0, TRY_LEAVE, TryCatch #0 {all -> 0x00b0, blocks: (B:29:0x0096, B:31:0x00aa), top: B:58:0x0096, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:39:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:41:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:43:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:46:0x00ed A[Catch: all -> 0x00f3, TRY_LEAVE, TryCatch #1 {all -> 0x00f3, blocks: (B:44:0x00db, B:46:0x00ed), top: B:60:0x00db }] */
    /* JADX WARN: Code duplicated, block: B:53:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:54:0x0102  */
    @Override // vb.d
    public final boolean a(MotionEvent motionEvent, int i6) {
        ig.c cVar;
        SPayHandler sPayHandler;
        ig.a aVar;
        Parcel parcelObtain;
        ig.c cVar2;
        int i10;
        ig.a aVar2;
        Parcel parcelObtain2;
        gi.k.m(motionEvent, "event");
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent.getDownTime(), motionEvent.getEventTime(), motionEvent.getAction(), motionEvent.getRawX(), motionEvent.getRawY(), motionEvent.getPressure(), motionEvent.getSize(), motionEvent.getMetaState(), motionEvent.getXPrecision(), motionEvent.getYPrecision(), motionEvent.getDeviceId(), motionEvent.getEdgeFlags());
        int action = motionEventObtain.getAction();
        if (action == 0) {
            g();
        } else if (action == 1) {
            if (this.f24430m == 1) {
                LogTagBuildersKt.info(this, "moveFinish");
                cVar = this.f24427j;
                if (cVar != null) {
                    aVar = (ig.a) cVar;
                    parcelObtain = Parcel.obtain();
                    try {
                        parcelObtain.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                        parcelObtain.writeInt(1);
                        motionEventObtain.writeToParcel(parcelObtain, 0);
                        if (!aVar.f14537e.transact(4, parcelObtain, null, 1)) {
                            int i11 = ig.b.f14538e;
                        }
                        parcelObtain.recycle();
                    } catch (Throwable th2) {
                        parcelObtain.recycle();
                        throw th2;
                    }
                }
                this.f24430m = 0;
                sPayHandler = this.f24436s;
                if (sPayHandler != null) {
                    gi.k.Z("sPayHandler");
                    throw null;
                }
                SPayHandler.updateSpayHandler$default(sPayHandler, false, false, 2, null);
            }
        } else {
            if (action == 2) {
                try {
                    if (this.f24430m == 0) {
                        LogTagBuildersKt.info(this, "moveStart");
                        ig.c cVar3 = this.f24427j;
                        if (cVar3 != null) {
                            ig.a aVar3 = (ig.a) cVar3;
                            Parcel parcelObtain3 = Parcel.obtain();
                            try {
                                parcelObtain3.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                                parcelObtain3.writeInt(1);
                                motionEventObtain.writeToParcel(parcelObtain3, 0);
                                if (!aVar3.f14537e.transact(2, parcelObtain3, null, 1)) {
                                    int i12 = ig.b.f14538e;
                                }
                                parcelObtain3.recycle();
                            } catch (Throwable th3) {
                                parcelObtain3.recycle();
                                throw th3;
                            }
                        }
                        this.f24430m = 1;
                        cVar2 = this.f24427j;
                        if (cVar2 != null) {
                            if (i6 > 0) {
                                i10 = i6;
                            } else {
                                i10 = 0;
                            }
                            aVar2 = (ig.a) cVar2;
                            parcelObtain2 = Parcel.obtain();
                            try {
                                parcelObtain2.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                                parcelObtain2.writeInt(1);
                                motionEventObtain.writeToParcel(parcelObtain2, 0);
                                parcelObtain2.writeInt(i10);
                                if (!aVar2.f14537e.transact(3, parcelObtain2, null, 1)) {
                                    int i13 = ig.b.f14538e;
                                }
                            } finally {
                                parcelObtain2.recycle();
                            }
                        }
                    } else {
                        cVar2 = this.f24427j;
                        if (cVar2 != null) {
                            if (i6 > 0) {
                                i10 = i6;
                            } else {
                                i10 = 0;
                            }
                            aVar2 = (ig.a) cVar2;
                            parcelObtain2 = Parcel.obtain();
                            parcelObtain2.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                            parcelObtain2.writeInt(1);
                            motionEventObtain.writeToParcel(parcelObtain2, 0);
                            parcelObtain2.writeInt(i10);
                            if (!aVar2.f14537e.transact(3, parcelObtain2, null, 1)) {
                                int i14 = ig.b.f14538e;
                            }
                        }
                    }
                } catch (RemoteException e3) {
                    LogTagBuildersKt.info(this, "Exception occurred while on move : " + e3);
                }
                return true;
            }
            if (action == 3) {
                if (this.f24430m == 1) {
                    LogTagBuildersKt.info(this, "moveFinish");
                    cVar = this.f24427j;
                    if (cVar != null) {
                        aVar = (ig.a) cVar;
                        parcelObtain = Parcel.obtain();
                        parcelObtain.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                        parcelObtain.writeInt(1);
                        motionEventObtain.writeToParcel(parcelObtain, 0);
                        if (!aVar.f14537e.transact(4, parcelObtain, null, 1)) {
                            int i15 = ig.b.f14538e;
                        }
                        parcelObtain.recycle();
                    }
                    this.f24430m = 0;
                    sPayHandler = this.f24436s;
                    if (sPayHandler != null) {
                        gi.k.Z("sPayHandler");
                        throw null;
                    }
                    SPayHandler.updateSpayHandler$default(sPayHandler, false, false, 2, null);
                }
            }
        }
        return false;
    }

    @Override // vb.d
    public final void b() {
        j();
        try {
            ig.c cVar = this.f24427j;
            if (cVar != null) {
                ig.a aVar = (ig.a) cVar;
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                    if (!aVar.f14537e.transact(13, parcelObtain, null, 1)) {
                        int i6 = ig.b.f14538e;
                    }
                } finally {
                    parcelObtain.recycle();
                }
            }
        } catch (Exception e3) {
            LogTagBuildersKt.errorInfo(this, "exception while calling onDeselect " + e3);
        }
    }

    @Override // vb.d
    public final void c() {
        if (this.f24428k) {
            i(1);
        } else {
            this.f24431n = true;
            h();
        }
    }

    @Override // vb.d
    public final void configurationChanged(Configuration configuration) {
        gi.k.m(configuration, "newConfig");
        try {
            ig.c cVar = this.f24427j;
            if (cVar != null) {
                ((ig.a) cVar).Y(configuration);
            }
        } catch (RemoteException e3) {
            LogTagBuildersKt.info(this, "configurationChanged: " + e3);
        }
    }

    @Override // vb.d
    public final void d() {
        h();
    }

    @Override // vb.d
    public final void e(boolean z2) {
        if (this.f24428k) {
            int i6 = z2 ? 2 : 1;
            try {
                ig.c cVar = this.f24427j;
                if (cVar != null) {
                    this.f24429l = 2;
                    Choreographer.getInstance().postFrameCallback(this.f24439v);
                    ig.a aVar = (ig.a) cVar;
                    Parcel parcelObtain = Parcel.obtain();
                    try {
                        parcelObtain.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                        parcelObtain.writeInt(i6);
                        if (!aVar.f14537e.transact(8, parcelObtain, null, 1)) {
                            int i10 = ig.b.f14538e;
                        }
                    } finally {
                        parcelObtain.recycle();
                    }
                }
            } catch (RemoteException e3) {
                LogTagBuildersKt.errorInfo(this, "closeMinusOnePage : " + e3);
            }
        }
    }

    @Override // vb.d
    public final void f() {
    }

    @Override // vb.d
    public final void g() {
        h();
        SALogging.insertEventLog$default(this.f24425h, this.f24424e, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ENTER_MINUS_ONE_PAGE, 0L, null, null, 56, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24426i;
    }

    public final void h() {
        if (this.f24428k) {
            return;
        }
        try {
            Intent intent = new Intent("com.samsung.android.app.spage.action.BIND_PAGE_OVERLAY");
            intent.setPackage(MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME);
            this.f24424e.bindService(intent, this.f24438u, 513);
            LogTagBuildersKt.info(this, "bindOverlayService");
        } catch (SecurityException e3) {
            LogTagBuildersKt.errorInfo(this, "bindOverlayService SecurityException : " + e3);
        }
    }

    public final void i(int i6) {
        try {
            ig.c cVar = this.f24427j;
            if (cVar != null) {
                this.f24429l = 1;
                Choreographer.getInstance().postFrameCallback(this.f24439v);
                ig.a aVar = (ig.a) cVar;
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                    parcelObtain.writeInt(i6);
                    if (!aVar.f14537e.transact(7, parcelObtain, null, 1)) {
                        int i10 = ig.b.f14538e;
                    }
                } finally {
                    parcelObtain.recycle();
                }
            }
        } catch (RemoteException e3) {
            LogTagBuildersKt.errorInfo(this, "startMinusOnePage : " + e3);
        }
    }

    public final void j() {
        if (this.f24428k) {
            LogTagBuildersKt.info(this, "unbindOverlayService");
            this.f24424e.unbindService(this.f24438u);
            this.f24428k = false;
        }
    }

    @Override // vb.d
    public final void onAttachedToWindow() {
        h();
    }

    @Override // vb.d
    public final void onDestroy() {
        try {
            LogTagBuildersKt.info(this, "updateActivityLifecycleState : 5");
            ig.c cVar = this.f24427j;
            if (cVar != null) {
                ig.a aVar = (ig.a) cVar;
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                    parcelObtain.writeInt(5);
                    if (!aVar.f14537e.transact(6, parcelObtain, null, 1)) {
                        int i6 = ig.b.f14538e;
                    }
                    parcelObtain.recycle();
                } catch (Throwable th2) {
                    parcelObtain.recycle();
                    throw th2;
                }
            }
        } catch (RemoteException e3) {
            LogTagBuildersKt.info(this, "onDestroy : " + e3);
        }
        this.f24427j = null;
        j();
    }
}
