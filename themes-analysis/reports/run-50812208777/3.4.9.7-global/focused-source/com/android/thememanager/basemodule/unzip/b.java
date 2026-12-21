package com.android.thememanager.basemodule.unzip;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.e4;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class b implements com.android.thememanager.basemodule.resource.constants.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private WeakReference<Context> f60006a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private InterfaceC0468b f60007b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f60008c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private BroadcastReceiver f60009d = new a();

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    class a extends BroadcastReceiver {
        a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            EventRecorder.a(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
            MethodRecorder.i(4181);
            LifeCycleRecorder.onTraceBegin(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
            String action = intent.getAction();
            Resource resource = (Resource) intent.getSerializableExtra(c.f60015k);
            if (action.equals(c.f60011g)) {
                b.this.d(resource);
            } else if (action.equals(c.f60012h)) {
                b.this.a(resource);
            } else if (action.equals(c.f60013i)) {
                b.this.c(resource);
            } else if (action.equals(c.f60014j)) {
                b.this.b(resource, (int) intent.getLongExtra(c.f60016l, 0L), (int) intent.getLongExtra(c.f60017m, 1L));
            }
            LifeCycleRecorder.onTraceEnd(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
            MethodRecorder.o(4181);
        }
    }

    public b(Context context) {
        this.f60006a = new WeakReference<>(context);
    }

    public void a(Resource resource) {
        MethodRecorder.i(4191);
        InterfaceC0468b interfaceC0468b = this.f60007b;
        if (interfaceC0468b != null) {
            interfaceC0468b.y(resource);
        }
        MethodRecorder.o(4191);
    }

    public void b(Resource resource, int importBytes, int totalBytes) {
        MethodRecorder.i(4192);
        InterfaceC0468b interfaceC0468b = this.f60007b;
        if (interfaceC0468b != null) {
            interfaceC0468b.b(resource, importBytes, totalBytes);
        }
        MethodRecorder.o(4192);
    }

    public void c(Resource resource) {
        MethodRecorder.i(4190);
        InterfaceC0468b interfaceC0468b = this.f60007b;
        if (interfaceC0468b != null) {
            interfaceC0468b.Z(resource);
        }
        MethodRecorder.o(4190);
    }

    public void d(Resource resource) {
        MethodRecorder.i(4189);
        InterfaceC0468b interfaceC0468b = this.f60007b;
        if (interfaceC0468b != null) {
            interfaceC0468b.q(resource);
        }
        MethodRecorder.o(4189);
    }

    public void e(ResourceContext resContext, Resource resource) {
        MethodRecorder.i(4185);
        com.android.thememanager.basemodule.controller.a.e().i().v(resContext, resource);
        MethodRecorder.o(4185);
    }

    public boolean f() {
        MethodRecorder.i(4186);
        boolean zW = com.android.thememanager.basemodule.controller.a.e().i().w();
        MethodRecorder.o(4186);
        return zW;
    }

    public boolean g(Resource resource) {
        MethodRecorder.i(4187);
        boolean zX = com.android.thememanager.basemodule.controller.a.e().i().x(resource);
        MethodRecorder.o(4187);
        return zX;
    }

    public void h() {
        MethodRecorder.i(4182);
        i(false);
        MethodRecorder.o(4182);
    }

    public void i(boolean listenDownloadProgress) {
        MethodRecorder.i(4183);
        if (!this.f60008c) {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(c.f60011g);
            intentFilter.addAction(c.f60012h);
            intentFilter.addAction(c.f60013i);
            if (listenDownloadProgress) {
                intentFilter.addAction(c.f60014j);
            }
            Context context = this.f60006a.get();
            if (context == null) {
                MethodRecorder.o(4183);
                return;
            }
            if (e4.d()) {
                context.registerReceiver(this.f60009d, intentFilter, 2);
            } else {
                context.registerReceiver(this.f60009d, intentFilter);
            }
            this.f60008c = true;
        }
        MethodRecorder.o(4183);
    }

    public void j(InterfaceC0468b listener) {
        MethodRecorder.i(4188);
        this.f60007b = listener;
        MethodRecorder.o(4188);
    }

    public void k() {
        Context context;
        MethodRecorder.i(4184);
        if (this.f60008c && (context = this.f60006a.get()) != null) {
            context.unregisterReceiver(this.f60009d);
            this.f60008c = false;
        }
        MethodRecorder.o(4184);
    }

    /* JADX INFO: renamed from: com.android.thememanager.basemodule.unzip.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public interface InterfaceC0468b {
        default void Z(Resource resource) {
        }

        default void q(Resource resource) {
        }

        default void y(Resource resource) {
        }

        default void b(Resource resource, int downloadBytes, int totalBytes) {
        }
    }
}
