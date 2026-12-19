package androidx.room;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import f3.y;
import f3.z;
import gi.k;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class MultiInstanceInvalidationService extends Service {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3562e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinkedHashMap f3563h = new LinkedHashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final z f3564i = new z(this);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final y f3565j = new y(this);

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        k.m(intent, "intent");
        return this.f3565j;
    }
}
