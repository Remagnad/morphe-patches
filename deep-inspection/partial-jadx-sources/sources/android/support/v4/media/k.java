package android.support.v4.media;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Messenger;
import android.os.Parcel;
import android.os.RemoteException;
import android.view.View;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import f3.x;
import f3.y;

/* JADX INFO: loaded from: classes.dex */
public final class k implements ServiceConnection {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f582a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f583b;

    public /* synthetic */ k(int i6, Object obj) {
        this.f582a = i6;
        this.f583b = obj;
    }

    public final boolean a(String str) {
        e.w(this.f583b);
        throw null;
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        ig.c aVar;
        int i6 = this.f582a;
        Object obj = this.f583b;
        switch (i6) {
            case 0:
                Thread.currentThread();
                e.w(obj);
                throw null;
            case 1:
                gi.k.m(componentName, FlagManager.EXTRA_NAME);
                gi.k.m(iBinder, "service");
                x xVar = (x) obj;
                int i10 = y.f10302h;
                IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("androidx.room.IMultiInstanceInvalidationService");
                xVar.f10296g = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof f3.q)) ? new f3.p(iBinder) : (f3.q) iInterfaceQueryLocalInterface;
                xVar.f10292c.execute(xVar.f10300k);
                return;
            case 2:
                vb.h hVar = (vb.h) obj;
                hVar.f24428k = true;
                View view = hVar.f24432o;
                if (view == null) {
                    gi.k.Z("contentView");
                    throw null;
                }
                IBinder windowToken = view.getWindowToken();
                if (windowToken == null) {
                    LogTagBuildersKt.info(hVar, "onServiceConnected : unbind service because window token is null");
                    hVar.j();
                    return;
                }
                int i11 = ig.b.f14538e;
                if (iBinder == null) {
                    aVar = null;
                } else {
                    IInterface iInterfaceQueryLocalInterface2 = iBinder.queryLocalInterface("com.samsung.android.app.spage.service.IPageOverlay");
                    aVar = (iInterfaceQueryLocalInterface2 == null || !(iInterfaceQueryLocalInterface2 instanceof ig.c)) ? new ig.a(iBinder) : (ig.c) iInterfaceQueryLocalInterface2;
                }
                hVar.f24427j = aVar;
                LogTagBuildersKt.info(hVar, "onServiceConnected windowToken : " + windowToken);
                try {
                    ig.c cVar = ((vb.h) obj).f24427j;
                    if (cVar != null) {
                        vb.f fVar = new vb.f(((vb.h) obj).f24433p, ((vb.h) obj).f24434q);
                        ig.a aVar2 = (ig.a) cVar;
                        Parcel parcelObtain = Parcel.obtain();
                        Parcel parcelObtain2 = Parcel.obtain();
                        try {
                            parcelObtain.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
                            parcelObtain.writeStrongBinder(windowToken);
                            parcelObtain.writeStrongBinder(fVar);
                            aVar2.f14537e.transact(1, parcelObtain, parcelObtain2, 0);
                            parcelObtain2.readException();
                            parcelObtain2.recycle();
                            parcelObtain.recycle();
                        } catch (Throwable th2) {
                            parcelObtain2.recycle();
                            parcelObtain.recycle();
                            throw th2;
                        }
                    }
                    ig.c cVar2 = ((vb.h) obj).f24427j;
                    if (cVar2 != null) {
                        ((ig.a) cVar2).Y(((vb.h) obj).f24424e.getResources().getConfiguration());
                    }
                } catch (RemoteException e3) {
                    hVar.f24427j = null;
                    LogTagBuildersKt.errorInfo(hVar, "onServiceConnected exception : " + e3);
                }
                if (hVar.f24431n) {
                    hVar.f24431n = false;
                    hVar.i(1);
                    return;
                }
                return;
            default:
                li.b bVar = (li.b) obj;
                LogTagBuildersKt.info(bVar, "MultiWindowLauncher: onServiceConnected - " + componentName);
                bVar.f17109i = new Messenger(iBinder);
                return;
        }
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        int i6 = this.f582a;
        Object obj = this.f583b;
        switch (i6) {
            case 0:
                Thread.currentThread();
                e.w(obj);
                throw null;
            case 1:
                gi.k.m(componentName, FlagManager.EXTRA_NAME);
                x xVar = (x) obj;
                xVar.f10292c.execute(xVar.f10301l);
                xVar.f10296g = null;
                return;
            case 2:
                vb.h hVar = (vb.h) obj;
                hVar.f24427j = null;
                hVar.f24428k = false;
                hVar.f24435r.clear();
                View view = hVar.f24432o;
                if (view != null) {
                    view.post(new vb.e(hVar, 2));
                }
                LogTagBuildersKt.info(hVar, "onServiceDisconnected");
                return;
            default:
                li.b bVar = (li.b) obj;
                LogTagBuildersKt.info(bVar, "MultiWindowLauncher: onServiceDisconnected - " + componentName);
                bVar.f17109i = null;
                return;
        }
    }
}
