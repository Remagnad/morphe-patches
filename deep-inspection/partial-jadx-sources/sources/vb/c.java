package vb;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import android.view.MotionEvent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.SPayHandler;
import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import mm.j;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements d, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f24412e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f24413h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SPayHandler f24414i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f24415j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f24416k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f24417l;

    public c(Context context, a aVar, SPayHandler sPayHandler) {
        k.m(context, "context");
        k.m(aVar, "discoverClient");
        k.m(sPayHandler, "sPayHandler");
        this.f24412e = context;
        this.f24413h = aVar;
        this.f24414i = sPayHandler;
        this.f24415j = "DiscoverPageMover";
        this.f24417l = k.G(new r9.b(21, this));
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0044  */
    /* JADX WARN: Code duplicated, block: B:19:0x0050  */
    /* JADX WARN: Code duplicated, block: B:28:0x0053 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // vb.d
    public final boolean a(MotionEvent motionEvent, int i6) {
        b6.c cVar;
        k.m(motionEvent, "event");
        int action = motionEvent.getAction();
        a aVar = this.f24413h;
        if (action == 1) {
            aVar.f4115j.a("endMove");
            cVar = aVar.f4120o;
            if (cVar != null) {
                try {
                    b6.a aVar2 = (b6.a) cVar;
                    aVar2.Z(aVar2.Y(), 3);
                } catch (RemoteException unused) {
                }
            }
            SPayHandler.updateSpayHandler$default(this.f24414i, false, false, 2, null);
        } else {
            if (action == 2) {
                float f10 = i6 > 0 ? i6 / this.f24412e.getResources().getDisplayMetrics().widthPixels : 0.0f;
                aVar.f4115j.d("updateMove", 1, f10);
                b6.c cVar2 = aVar.f4120o;
                if (cVar2 != null) {
                    try {
                        b6.a aVar3 = (b6.a) cVar2;
                        Parcel parcelY = aVar3.Y();
                        parcelY.writeFloat(f10);
                        aVar3.Z(parcelY, 2);
                    } catch (RemoteException unused2) {
                    }
                }
                return true;
            }
            if (action == 3) {
                aVar.f4115j.a("endMove");
                cVar = aVar.f4120o;
                if (cVar != null) {
                    b6.a aVar4 = (b6.a) cVar;
                    aVar4.Z(aVar4.Y(), 3);
                }
                SPayHandler.updateSpayHandler$default(this.f24414i, false, false, 2, null);
            }
        }
        return false;
    }

    @Override // vb.d
    public final void b() {
        if (this.f24416k) {
            this.f24413h.i(new c6.a());
            this.f24416k = false;
        }
    }

    @Override // vb.d
    public final void c() {
        boolean z2 = this.f24416k;
        a aVar = this.f24413h;
        if (!z2) {
            aVar.i(new c6.a(0));
            this.f24416k = true;
        }
        int i6 = c6.b.f4111v;
        q0.c cVar = aVar.f4115j;
        if (i6 < 10) {
            cVar.b(300, "showOverlay");
            b6.c cVar2 = aVar.f4120o;
            if (cVar2 != null) {
                try {
                    b6.a aVar2 = (b6.a) cVar2;
                    Parcel parcelY = aVar2.Y();
                    parcelY.writeInt(1201);
                    aVar2.Z(parcelY, 9);
                } catch (RemoteException unused) {
                }
            }
        }
        String strE = android.support.v4.media.e.E(3);
        StringBuilder sb2 = new StringBuilder(strE.length() + 15);
        sb2.append("showOverlay: ");
        sb2.append(strE);
        sb2.append(", ");
        cVar.b(300, sb2.toString());
        if (aVar.f4120o != null) {
            Bundle bundle = new Bundle();
            bundle.putInt("overlay_animation_type", android.support.v4.media.e.d(3));
            bundle.putInt("overlay_animation_duration", 300);
            try {
                b6.a aVar3 = (b6.a) aVar.f4120o;
                Parcel parcelY2 = aVar3.Y();
                q5.b.a(parcelY2, bundle);
                aVar3.Z(parcelY2, 18);
            } catch (RemoteException e3) {
                Log.d("DrawerOverlayClient", "Unable to show overlay", e3);
            }
        }
        SPayHandler.updateSpayHandler$default(this.f24414i, false, false, 2, null);
    }

    @Override // vb.d
    public final void configurationChanged(Configuration configuration) {
        k.m(configuration, FieldName.CONFIG);
    }

    @Override // vb.d
    public final void d() {
    }

    @Override // vb.d
    public final void e(boolean z2) {
        if (this.f24416k) {
            a aVar = this.f24413h;
            aVar.f4115j.a("endMove");
            b6.c cVar = aVar.f4120o;
            if (cVar != null) {
                try {
                    b6.a aVar2 = (b6.a) cVar;
                    aVar2.Z(aVar2.Y(), 3);
                } catch (RemoteException unused) {
                }
            }
            aVar.b(z2 ? 2 : 3);
        }
    }

    @Override // vb.d
    public final void f() {
        Object objN;
        a aVar = this.f24413h;
        aVar.getClass();
        try {
            aVar.f4115j.a("reattachOverlay");
            if (aVar.f4125t != null && c6.b.f4111v >= 7) {
                aVar.f();
            }
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.errorInfo(aVar, "Error while reattachOverlay : " + thA);
        }
    }

    @Override // vb.d
    public final void g() {
        boolean z2 = this.f24416k;
        a aVar = this.f24413h;
        if (!z2) {
            aVar.i(new c6.a(0));
            this.f24416k = true;
        }
        aVar.f4115j.a("startMove");
        b6.c cVar = aVar.f4120o;
        if (cVar != null) {
            try {
                b6.a aVar2 = (b6.a) cVar;
                aVar2.Z(aVar2.Y(), 1);
            } catch (RemoteException unused) {
            }
        }
        SALogging.insertEventLog$default((SALogging) this.f24417l.getValue(), this.f24412e, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ENTER_MINUS_ONE_PAGE, 0L, null, null, 56, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f24415j;
    }

    @Override // vb.d
    public final void onAttachedToWindow() {
        Object objN;
        a aVar = this.f24413h;
        aVar.getClass();
        try {
            if (!aVar.f4122q) {
                aVar.f4115j.a("attachedToWindow");
                aVar.c(aVar.f4112e.getWindow().getAttributes());
            }
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.errorInfo(aVar, "Error while onAttachToWindow : " + thA);
        }
    }

    @Override // vb.d
    public final void onDestroy() {
        this.f24413h.d();
    }
}
