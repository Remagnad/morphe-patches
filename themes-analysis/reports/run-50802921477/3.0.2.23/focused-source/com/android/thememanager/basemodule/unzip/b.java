package com.android.thememanager.basemodule.unzip;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.d3;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class b implements com.android.thememanager.basemodule.resource.constants.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private WeakReference<Context> f41614a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private InterfaceC0299b f41615b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f41616c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private BroadcastReceiver f41617d = new a();

    class a extends BroadcastReceiver {
        a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            EventRecorder.a(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
            MethodRecorder.i(3437);
            LifeCycleRecorder.onTraceBegin(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
            String action = intent.getAction();
            Resource resource = (Resource) intent.getSerializableExtra(c.f41623k);
            if (action.equals(c.f41619g)) {
                b.this.d(resource);
            } else if (action.equals(c.f41620h)) {
                b.this.a(resource);
            } else if (action.equals(c.f41621i)) {
                b.this.c(resource);
            } else if (action.equals(c.f41622j)) {
                b.this.b(resource, (int) intent.getLongExtra(c.f41624l, 0L), (int) intent.getLongExtra(c.f41625m, 1L));
            }
            LifeCycleRecorder.onTraceEnd(4, "com/android/thememanager/basemodule/unzip/ThemeImportHandler$1", "onReceive");
            MethodRecorder.o(3437);
        }
    }

    /* JADX INFO: renamed from: com.android.thememanager.basemodule.unzip.b$b, reason: collision with other inner class name */
    public interface InterfaceC0299b {
        default void I(Resource resource) {
        }

        default void L(Resource resource) {
        }

        default void b(Resource resource, int downloadBytes, int totalBytes) {
        }

        default void f0(Resource resource) {
        }
    }

    public b(Context context) {
        this.f41614a = new WeakReference<>(context);
    }

    public void a(Resource resource) {
        MethodRecorder.i(3343);
        InterfaceC0299b interfaceC0299b = this.f41615b;
        if (interfaceC0299b != null) {
            interfaceC0299b.f0(resource);
        }
        MethodRecorder.o(3343);
    }

    public void b(Resource resource, int importBytes, int totalBytes) {
        MethodRecorder.i(3344);
        InterfaceC0299b interfaceC0299b = this.f41615b;
        if (interfaceC0299b != null) {
            interfaceC0299b.b(resource, importBytes, totalBytes);
        }
        MethodRecorder.o(3344);
    }

    public void c(Resource resource) {
        MethodRecorder.i(3342);
        InterfaceC0299b interfaceC0299b = this.f41615b;
        if (interfaceC0299b != null) {
            interfaceC0299b.I(resource);
        }
        MethodRecorder.o(3342);
    }

    public void d(Resource resource) {
        MethodRecorder.i(3341);
        InterfaceC0299b interfaceC0299b = this.f41615b;
        if (interfaceC0299b != null) {
            interfaceC0299b.L(resource);
        }
        MethodRecorder.o(3341);
    }

    public void e(ResourceContext resContext, Resource resource) {
        MethodRecorder.i(3337);
        com.android.thememanager.basemodule.controller.a.d().h().v(resContext, resource);
        MethodRecorder.o(3337);
    }

    public boolean f() {
        MethodRecorder.i(3338);
        boolean zW = com.android.thememanager.basemodule.controller.a.d().h().w();
        MethodRecorder.o(3338);
        return zW;
    }

    public boolean g(Resource resource) {
        MethodRecorder.i(3339);
        boolean zX = com.android.thememanager.basemodule.controller.a.d().h().x(resource);
        MethodRecorder.o(3339);
        return zX;
    }

    public void h() {
        MethodRecorder.i(3334);
        i(false);
        MethodRecorder.o(3334);
    }

    public void i(boolean listenDownloadProgress) {
        MethodRecorder.i(3335);
        if (!this.f41616c) {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(c.f41619g);
            intentFilter.addAction(c.f41620h);
            intentFilter.addAction(c.f41621i);
            if (listenDownloadProgress) {
                intentFilter.addAction(c.f41622j);
            }
            Context context = this.f41614a.get();
            if (context == null) {
                MethodRecorder.o(3335);
                return;
            }
            if (d3.d()) {
                context.registerReceiver(this.f41617d, intentFilter, 2);
            } else {
                context.registerReceiver(this.f41617d, intentFilter);
            }
            this.f41616c = true;
        }
        MethodRecorder.o(3335);
    }

    public void j(InterfaceC0299b listener) {
        MethodRecorder.i(3340);
        this.f41615b = listener;
        MethodRecorder.o(3340);
    }

    public void k() {
        Context context;
        MethodRecorder.i(3336);
        if (this.f41616c && (context = this.f41614a.get()) != null) {
            context.unregisterReceiver(this.f41617d);
            this.f41616c = false;
        }
        MethodRecorder.o(3336);
    }
}
