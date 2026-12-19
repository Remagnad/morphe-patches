package android.support.v4.media;

import android.os.BadParcelableException;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.Messenger;
import android.util.Log;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class b extends Handler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference f562a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public WeakReference f563b;

    public b(l lVar) {
        this.f562a = new WeakReference(lVar);
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        WeakReference weakReference = this.f563b;
        if (weakReference == null || weakReference.get() == null) {
            return;
        }
        WeakReference weakReference2 = this.f562a;
        if (weakReference2.get() == null) {
            return;
        }
        Bundle data = message.getData();
        xn.s.q(data);
        l lVar = (l) weakReference2.get();
        Messenger messenger = (Messenger) this.f563b.get();
        try {
            int i6 = message.what;
            if (i6 == 1) {
                xn.s.q(data.getBundle("data_root_hints"));
                data.getString("data_media_item_id");
                lVar.getClass();
            } else if (i6 == 2) {
                lVar.getClass();
            } else if (i6 != 3) {
                Log.w("MediaBrowserCompat", "Unhandled message: " + message + "\n  Client version: 1\n  Service version: " + message.arg1);
            } else {
                Bundle bundle = data.getBundle("data_options");
                xn.s.q(bundle);
                xn.s.q(data.getBundle("data_notify_children_changed_options"));
                ((f) lVar).a(messenger, data.getString("data_media_item_id"), data.getParcelableArrayList("data_media_item_list"), bundle);
            }
        } catch (BadParcelableException unused) {
            Log.e("MediaBrowserCompat", "Could not unparcel the data.");
            if (message.what == 1) {
                lVar.getClass();
            }
        }
    }
}
