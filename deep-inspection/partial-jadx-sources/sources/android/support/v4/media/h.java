package android.support.v4.media;

import android.content.ComponentName;
import android.content.Context;
import android.media.browse.MediaBrowser;
import android.os.Binder;
import android.os.Bundle;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;
import f9.a2;
import f9.b2;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class h extends g {
    public h(Context context, ComponentName componentName, b2 b2Var) {
        super(context, componentName, b2Var);
    }

    public final void b(String str, a2 a2Var) {
        n nVar = this.f573g;
        MediaBrowser mediaBrowser = this.f568b;
        q qVar = a2Var.f10434a;
        if (nVar == null || this.f572f < 2) {
            mediaBrowser.subscribe(str, qVar);
            return;
        }
        androidx.collection.b bVar = this.f571e;
        o oVar = (o) bVar.get(str);
        if (oVar == null) {
            oVar = new o();
            bVar.put(str, oVar);
        }
        a2Var.f10436c = new WeakReference(oVar);
        oVar.a(null, a2Var);
        n nVar2 = this.f573g;
        if (nVar2 == null) {
            mediaBrowser.subscribe(str, qVar);
            return;
        }
        try {
            Binder binder = a2Var.f10435b;
            Messenger messenger = this.f574h;
            Bundle bundle = new Bundle();
            bundle.putString("data_media_item_id", str);
            n0.k.b(bundle, "data_callback_token", binder);
            bundle.putBundle("data_options", null);
            nVar2.s(3, bundle, messenger);
        } catch (RemoteException unused) {
            e.y("Remote error subscribing media item: ", str, "MediaBrowserCompat");
        }
    }

    public final void c(String str) {
        n nVar = this.f573g;
        MediaBrowser mediaBrowser = this.f568b;
        if (nVar == null || this.f572f < 2) {
            mediaBrowser.unsubscribe(str);
            return;
        }
        androidx.collection.b bVar = this.f571e;
        o oVar = (o) bVar.get(str);
        if (oVar == null) {
            return;
        }
        n nVar2 = this.f573g;
        if (nVar2 == null) {
            mediaBrowser.unsubscribe(str);
        } else {
            try {
                nVar2.r(str, null, this.f574h);
            } catch (RemoteException unused) {
                Log.d("MediaBrowserCompat", "removeSubscription failed with RemoteException parentId=" + str);
            }
        }
        oVar.f589a.isEmpty();
        bVar.remove(str);
    }
}
