package f3;

import android.os.IInterface;
import android.os.RemoteCallbackList;
import androidx.room.MultiInstanceInvalidationService;

/* JADX INFO: loaded from: classes.dex */
public final class z extends RemoteCallbackList {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MultiInstanceInvalidationService f10304a;

    public z(MultiInstanceInvalidationService multiInstanceInvalidationService) {
        this.f10304a = multiInstanceInvalidationService;
    }

    @Override // android.os.RemoteCallbackList
    public final void onCallbackDied(IInterface iInterface, Object obj) {
        gi.k.m((o) iInterface, "callback");
        gi.k.m(obj, "cookie");
        this.f10304a.f3563h.remove((Integer) obj);
    }
}
