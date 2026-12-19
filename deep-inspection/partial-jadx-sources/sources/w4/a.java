package w4;

import android.service.notification.NotificationListenerService;
import com.android.launcher3.notification.NotificationListener;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.ui.common.quickoption.NotificationManager;
import dagger.hilt.android.internal.managers.ServiceComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import dagger.hilt.internal.UnsafeCasts;
import gl.r;
import gl.t;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends NotificationListenerService implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ServiceComponentManager f24666e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f24667h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f24668i = false;

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f24666e == null) {
            synchronized (this.f24667h) {
                if (this.f24666e == null) {
                    this.f24666e = new ServiceComponentManager(this);
                }
            }
        }
        return this.f24666e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f24666e == null) {
            synchronized (this.f24667h) {
                if (this.f24666e == null) {
                    this.f24666e = new ServiceComponentManager(this);
                }
            }
        }
        return this.f24666e.generatedComponent();
    }

    @Override // android.app.Service
    public final void onCreate() {
        if (!this.f24668i) {
            this.f24668i = true;
            c cVar = (c) generatedComponent();
            NotificationListener notificationListener = (NotificationListener) UnsafeCasts.unsafeCast(this);
            t tVar = ((r) cVar).f12449a;
            notificationListener.badgeDataSource = (BadgeDataSource) tVar.O0.get();
            notificationListener.notificationManager = (NotificationManager) tVar.E1.get();
        }
        super.onCreate();
    }
}
