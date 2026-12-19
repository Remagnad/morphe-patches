package android.support.v4.media;

import android.content.Context;
import android.media.browse.MediaBrowser;
import android.media.session.MediaSession;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Messenger;
import android.os.Process;
import android.os.RemoteException;
import android.support.v4.media.session.MediaSessionCompat$Token;
import android.text.TextUtils;
import android.util.Log;
import f9.a2;
import f9.b2;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class c extends MediaBrowser.ConnectionCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f564a;

    public c(d dVar) {
        this.f564a = dVar;
    }

    @Override // android.media.browse.MediaBrowser.ConnectionCallback
    public final void onConnected() {
        android.support.v4.media.session.c aVar;
        MediaSession.Token sessionToken;
        d dVar = this.f564a;
        f fVar = dVar.f566b;
        if (fVar != null) {
            MediaBrowser mediaBrowser = fVar.f568b;
            try {
                Bundle extras = mediaBrowser.getExtras();
                if (extras != null) {
                    fVar.f572f = extras.getInt("extra_service_version", 0);
                    IBinder iBinderA = n0.k.a(extras, "extra_messenger");
                    if (iBinderA != null) {
                        fVar.f573g = new n(iBinderA, fVar.f569c);
                        b bVar = fVar.f570d;
                        Messenger messenger = new Messenger(bVar);
                        fVar.f574h = messenger;
                        bVar.getClass();
                        bVar.f563b = new WeakReference(messenger);
                        try {
                            n nVar = fVar.f573g;
                            Context context = fVar.f567a;
                            Messenger messenger2 = fVar.f574h;
                            nVar.getClass();
                            Bundle bundle = new Bundle();
                            bundle.putString("data_package_name", context.getPackageName());
                            bundle.putInt("data_calling_pid", Process.myPid());
                            bundle.putBundle("data_root_hints", (Bundle) nVar.f588i);
                            nVar.s(6, bundle, messenger2);
                        } catch (RemoteException unused) {
                            Log.i("MediaBrowserCompat", "Remote error registering client messenger.");
                        }
                    }
                    IBinder iBinderA2 = n0.k.a(extras, "extra_session_binder");
                    int i6 = android.support.v4.media.session.b.f622e;
                    if (iBinderA2 == null) {
                        aVar = null;
                    } else {
                        IInterface iInterfaceQueryLocalInterface = iBinderA2.queryLocalInterface("android.support.v4.media.session.IMediaSession");
                        aVar = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof android.support.v4.media.session.c)) ? new android.support.v4.media.session.a(iBinderA2) : (android.support.v4.media.session.c) iInterfaceQueryLocalInterface;
                    }
                    if (aVar != null && (sessionToken = mediaBrowser.getSessionToken()) != null) {
                        new MediaSessionCompat$Token(sessionToken);
                    }
                }
            } catch (IllegalStateException e3) {
                Log.e("MediaBrowserCompat", "Unexpected IllegalStateException", e3);
            }
        }
        b2 b2Var = (b2) dVar;
        r rVar = b2Var.f10445g;
        Log.i(b2Var.f10442d, "onConnected() called " + (rVar != null ? Boolean.valueOf(rVar.a()) : null));
        r rVar2 = b2Var.f10445g;
        if (rVar2 != null) {
            h hVar = rVar2.f594a;
            String root = hVar.f568b.getRoot();
            a2 a2Var = new a2(b2Var);
            if (TextUtils.isEmpty(root)) {
                throw new IllegalArgumentException("parentId is empty");
            }
            hVar.b(root, a2Var);
        }
    }

    @Override // android.media.browse.MediaBrowser.ConnectionCallback
    public final void onConnectionFailed() {
        d dVar = this.f564a;
        f fVar = dVar.f566b;
        if (fVar != null) {
            fVar.getClass();
        }
        dVar.getClass();
    }

    @Override // android.media.browse.MediaBrowser.ConnectionCallback
    public final void onConnectionSuspended() {
        f fVar = this.f564a.f566b;
        if (fVar != null) {
            fVar.f573g = null;
            fVar.f574h = null;
            b bVar = fVar.f570d;
            bVar.getClass();
            bVar.f563b = new WeakReference(null);
        }
    }
}
