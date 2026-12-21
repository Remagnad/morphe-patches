package com.android.thememanager.basemodule.unzip;

import a3.i;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.text.TextUtils;
import android.util.Log;
import com.android.thememanager.activity.NotificationMiddleActivity;
import com.android.thememanager.basemodule.controller.r;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.router.app.NavigationService;
import com.android.thememanager.basemodule.router.app.ThemeAppService;
import com.android.thememanager.basemodule.utils.i2;
import com.android.thememanager.basemodule.utils.m;
import com.android.thememanager.basemodule.utils.n0;
import com.android.thememanager.basemodule.utils.z;
import com.android.thememanager.basemodule.utils.z1;
import com.miui.miapm.block.core.MethodRecorder;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import o3.h;

/* JADX INFO: loaded from: classes3.dex */
public class c implements a3.c, com.android.thememanager.basemodule.analysis.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f41619g = "action_resource_import_complete";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f41620h = "action_resource_import_fail";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f41621i = "action_resource_import_start";

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final String f41622j = "action_resource_import_udpate";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String f41623k = "extra_resource";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final String f41624l = "extra_import_current_bytes";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final String f41625m = "extra_import_total_bytes";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f41626n = "ThemeImportManager";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private volatile boolean f41630d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private List<b> f41629c = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Object f41631e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Map<String, WeakReference<r>> f41632f = new HashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f41627a = com.android.thememanager.basemodule.controller.a.d().b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Handler f41628b = new Handler(Looper.getMainLooper());

    class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Resource f41633a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f41634b;

        a(final Resource val$resource, final String val$message) {
            this.f41633a = val$resource;
            this.f41634b = val$message;
        }

        @Override // java.lang.Runnable
        public void run() {
            MethodRecorder.i(6170);
            i2.k((TextUtils.isEmpty(this.f41633a.getTitle()) ? this.f41633a.getTitle() : this.f41633a.getDownloadPath()) + ": " + this.f41634b, 0);
            MethodRecorder.o(6170);
        }
    }

    private static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        ResourceContext f41636a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        Resource f41637b;

        public b(ResourceContext resContext, Resource resource) {
            this.f41636a = resContext;
            this.f41637b = resource;
        }
    }

    /* JADX INFO: renamed from: com.android.thememanager.basemodule.unzip.c$c, reason: collision with other inner class name */
    private static class C0300c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        boolean f41638a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f41639b;

        private C0300c() {
        }
    }

    private class d extends AsyncTask<Void, Void, Void> {
        private C0300c b(b job) throws Throwable {
            MethodRecorder.i(6346);
            c.this.s(job.f41637b);
            C0300c c0300c = new C0300c();
            try {
                String strE = c.this.o(job.f41636a).E(job.f41637b);
                c0300c.f41639b = strE;
                c cVar = c.this;
                cVar.k(cVar.f41627a, job.f41637b, job.f41636a, strE);
                c0300c.f41638a = true;
            } catch (ImportException e10) {
                c0300c.f41639b = e10.getMessage();
                if (e10.getErrorType() == ImportException.Error.PATCH) {
                    c cVar2 = c.this;
                    Context context = cVar2.f41627a;
                    cVar2.y(context, job.f41637b, context.getString(w2.b.r.uw));
                    job.f41637b.setOnlinePath(null);
                    com.android.thememanager.basemodule.download.b bVarG = com.android.thememanager.basemodule.controller.a.d().g();
                    com.android.thememanager.basemodule.analysis.b.a aVar = new com.android.thememanager.basemodule.analysis.b.a();
                    aVar.f39910b = com.android.thememanager.basemodule.analysis.a.Hh;
                    aVar.f39911c = "";
                    aVar.f39909a = com.android.thememanager.basemodule.analysis.b.b();
                    bVarG.h(job.f41637b, job.f41636a, aVar);
                } else {
                    c cVar3 = c.this;
                    Context context2 = cVar3.f41627a;
                    cVar3.y(context2, job.f41637b, context2.getString(w2.b.r.rx));
                    com.android.thememanager.basemodule.utils.g.b(e10);
                }
            }
            MethodRecorder.o(6346);
            return c0300c;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Void doInBackground(Void... params) throws Throwable {
            b bVar;
            MethodRecorder.i(6345);
            while (true) {
                synchronized (c.this.f41629c) {
                    try {
                        if (c.this.f41629c.isEmpty()) {
                            synchronized (c.this.f41631e) {
                                try {
                                    c.this.f41630d = false;
                                } finally {
                                    MethodRecorder.o(6345);
                                }
                            }
                            return null;
                        }
                        bVar = (b) c.this.f41629c.get(0);
                    } catch (Throwable th) {
                        MethodRecorder.o(6345);
                        throw th;
                    }
                }
                C0300c c0300cB = b(bVar);
                synchronized (c.this.f41629c) {
                    try {
                        c.this.f41629c.remove(bVar);
                    } catch (Throwable th2) {
                        MethodRecorder.o(6345);
                        throw th2;
                    }
                }
                if (c0300cB.f41638a) {
                    c.this.t(bVar.f41637b, c0300cB.f41639b);
                } else {
                    c.this.r(bVar.f41637b, c0300cB.f41639b);
                }
            }
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            boolean z10;
            MethodRecorder.i(6344);
            if (c.this.f41630d) {
                z10 = false;
            } else {
                synchronized (c.this.f41631e) {
                    try {
                        if (c.this.f41630d) {
                            z10 = false;
                        } else {
                            z10 = true;
                            c.this.f41630d = true;
                        }
                    } finally {
                        MethodRecorder.o(6344);
                    }
                }
            }
            if (!z10) {
                cancel(false);
            }
            super.onPreExecute();
        }

        private d() {
        }
    }

    private void A() {
        MethodRecorder.i(6326);
        new d().executeOnExecutor(m.e(), new Void[0]);
        MethodRecorder.o(6326);
    }

    private void g(int id2, Context context, Resource resource, ResourceContext resContext, String title, int count) {
        Intent intentD;
        MethodRecorder.i(6334);
        Intent intentN = n(context, NotificationMiddleActivity.f35467q);
        intentN.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
        PendingIntent activity = PendingIntent.getActivity(context, 101, intentN, 201326592);
        Intent intentN2 = n(context, NotificationMiddleActivity.f35469s);
        intentN2.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
        if (count == 1) {
            intentD = new Intent(com.android.thememanager.basemodule.resource.e.f40967m);
            intentD.addCategory("android.intent.category.DEFAULT");
            intentD.addFlags(268435456);
            intentD.setData(Uri.parse(a3.c.f215x1 + resource.getLocalId()));
        } else {
            intentD = com.android.thememanager.basemodule.router.d.d(resContext);
            intentD.setFlags(268435456);
        }
        intentD.putExtra(a3.c.f191p2, "push");
        intentD.putExtra(a3.c.f183n2, "push");
        intentD.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
        intentN2.putExtra(NotificationMiddleActivity.f35475y, intentD);
        n0.f().w(title).j(z.m(w2.b.r.Hy)).u(p(context)).n(activity).l(PendingIntent.getActivity(context, 100, intentN2, 201326592)).r(5).g(true).A();
        MethodRecorder.o(6334);
    }

    private void j(Context context, Resource resource, ResourceContext resContext) {
        MethodRecorder.i(6333);
        SharedPreferences sharedPreferences = context.getSharedPreferences(NotificationMiddleActivity.f35472v, 0);
        int i10 = sharedPreferences.getInt(NotificationMiddleActivity.f35474x, 0) + 1;
        g(4, context, resource, resContext, context.getResources().getQuantityString(w2.b.p.f172598g0, 1, Integer.valueOf(i10)), i10);
        sharedPreferences.edit().putInt(NotificationMiddleActivity.f35474x, i10).apply();
        MethodRecorder.o(6333);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k(Context context, Resource resource, ResourceContext resContext, String message) {
        MethodRecorder.i(6330);
        if (resContext == null) {
            Log.i(f41626n, "dispatch error resContext null");
            MethodRecorder.o(6330);
            return;
        }
        if (!TextUtils.isEmpty(message)) {
            if (h(resContext)) {
                l(context, resContext, message);
            }
            MethodRecorder.o(6330);
        } else if (TextUtils.isEmpty(resource.getOnlineId())) {
            Log.i(f41626n, "dispatch error not online resource");
            MethodRecorder.o(6330);
        } else {
            if ("fonts".equals(resContext.getResourceCode())) {
                j(context, resource, resContext);
            } else {
                m(context, resource, resContext);
            }
            MethodRecorder.o(6330);
        }
    }

    private void l(Context context, ResourceContext resContext, String message) {
        MethodRecorder.i(6335);
        String string = context.getString(w2.b.r.vw);
        Intent intentN = n(context, NotificationMiddleActivity.f35471u);
        intentN.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
        PendingIntent activity = PendingIntent.getActivity(context, 101, intentN, 201326592);
        Intent intentD = com.android.thememanager.basemodule.router.d.d(resContext);
        intentD.setFlags(268468224);
        Intent intentN2 = n(context, NotificationMiddleActivity.f35470t);
        intentN2.putExtra(NotificationMiddleActivity.f35475y, intentD);
        PendingIntent activity2 = PendingIntent.getActivity(context, 100, intentN2, 201326592);
        n0.a aVarF = n0.f();
        aVarF.w(string).j(message).u(p(context));
        aVarF.n(activity).l(activity2).g(true);
        aVarF.A();
        MethodRecorder.o(6335);
    }

    private void m(Context context, Resource resource, ResourceContext resContext) {
        MethodRecorder.i(6332);
        SharedPreferences sharedPreferences = context.getSharedPreferences(NotificationMiddleActivity.f35472v, 0);
        int i10 = sharedPreferences.getInt(NotificationMiddleActivity.f35473w, 0) + 1;
        g(3, context, resource, resContext, context.getResources().getQuantityString(w2.b.p.f172600h0, i10, Integer.valueOf(i10)), i10);
        sharedPreferences.edit().putInt(NotificationMiddleActivity.f35473w, i10).apply();
        MethodRecorder.o(6332);
    }

    private Intent n(Context context, String type) {
        MethodRecorder.i(6336);
        Intent intent = new Intent(context, (Class<?>) NotificationMiddleActivity.class);
        intent.addFlags(268435456);
        intent.addFlags(32768);
        intent.putExtra(NotificationMiddleActivity.f35468r, type);
        MethodRecorder.o(6336);
        return intent;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public g o(ResourceContext resContext) {
        MethodRecorder.i(6328);
        g gVarI = i(resContext);
        gVarI.N(q(resContext));
        MethodRecorder.o(6328);
        return gVarI;
    }

    private r q(ResourceContext resContext) {
        MethodRecorder.i(6327);
        String resourceCode = resContext.getResourceCode();
        r rVarL = this.f41632f.get(resourceCode) != null ? this.f41632f.get(resourceCode).get() : null;
        if (rVarL == null) {
            rVarL = com.android.thememanager.basemodule.controller.a.d().f().l(resContext);
            this.f41632f.put(resourceCode, new WeakReference<>(rVarL));
        }
        MethodRecorder.o(6327);
        return rVarL;
    }

    private void z(Context context, String localId, String title) {
        MethodRecorder.i(6343);
        Intent intent = new Intent(com.android.thememanager.basemodule.resource.e.f40967m);
        intent.addCategory("android.intent.category.DEFAULT");
        intent.addFlags(268468224);
        intent.setData(Uri.parse(a3.c.f215x1 + localId));
        n0.f().w(context.getString(w2.b.r.kE)).j(context.getString(w2.b.r.KE, title)).u(w2.b.h.N00).l(PendingIntent.getActivity(context, 0, intent, 1275068416)).g(true).r(i.b.f599k).A();
        MethodRecorder.o(6343);
    }

    protected boolean h(ResourceContext resContext) {
        MethodRecorder.i(6331);
        boolean z10 = resContext.getResourceFormat() == 1;
        MethodRecorder.o(6331);
        return z10;
    }

    protected g i(ResourceContext resContext) {
        MethodRecorder.i(6329);
        g gVar = new g(resContext);
        MethodRecorder.o(6329);
        return gVar;
    }

    protected int p(Context context) {
        MethodRecorder.i(6342);
        int iT = z1.t();
        MethodRecorder.o(6342);
        return iT;
    }

    protected void r(Resource resource, String message) {
        MethodRecorder.i(6340);
        Intent intent = new Intent();
        intent.putExtra(f41623k, resource);
        intent.setAction(f41620h);
        this.f41627a.sendBroadcast(intent);
        MethodRecorder.o(6340);
    }

    protected void s(Resource resource) {
        MethodRecorder.i(6338);
        Intent intent = new Intent();
        intent.putExtra(f41623k, resource);
        intent.setAction(f41621i);
        this.f41627a.sendBroadcast(intent);
        MethodRecorder.o(6338);
    }

    protected void t(Resource resource, String message) {
        String strN;
        MethodRecorder.i(6339);
        Intent intent = new Intent();
        intent.putExtra(f41623k, resource);
        intent.setAction(f41619g);
        this.f41627a.sendBroadcast(intent);
        if (h.M1() && (strN = z1.n(null)) != null && strN.equals(resource.getLocalId())) {
            if (((PowerManager) this.f41627a.getSystemService("power")).isScreenOn()) {
                ((ThemeAppService) com.alibaba.android.arouter.launcher.a.j().p(ThemeAppService.class)).q();
            } else {
                Log.d(f41626n, "IdleUpdateThemeTask:import completion and apply");
                ((NavigationService) com.alibaba.android.arouter.launcher.a.j().p(NavigationService.class)).U(this.f41627a, strN, true, true);
            }
        }
        String strN2 = z1.n(null);
        String localId = resource.getParentResources().size() != 0 ? resource.getParentResources().get(0).getLocalId() : resource.getLocalId();
        if (strN2 != null && strN2.equals(localId)) {
            z(this.f41627a, localId, resource.getTitle());
        }
        MethodRecorder.o(6339);
    }

    protected void u(Resource resource) {
        MethodRecorder.i(6341);
        MethodRecorder.o(6341);
    }

    public void v(ResourceContext resContext, Resource resource) {
        MethodRecorder.i(6325);
        synchronized (this.f41629c) {
            try {
                Iterator<b> it = this.f41629c.iterator();
                do {
                    if (!it.hasNext()) {
                        this.f41629c.add(new b(resContext, resource));
                        break;
                    }
                } while (!resource.getDownloadPath().equals(it.next().f41637b.getDownloadPath()));
            } finally {
                MethodRecorder.o(6325);
            }
        }
        A();
    }

    public boolean w() {
        MethodRecorder.i(6323);
        boolean z10 = this.f41630d;
        MethodRecorder.o(6323);
        return z10;
    }

    public boolean x(Resource resource) {
        MethodRecorder.i(6324);
        String assemblyId = resource.getAssemblyId();
        String downloadPath = resource.getDownloadPath();
        if (downloadPath != null) {
            synchronized (this.f41629c) {
                try {
                    Iterator<b> it = this.f41629c.iterator();
                    while (it.hasNext()) {
                        if (downloadPath.equals(it.next().f41637b.getDownloadPath())) {
                            MethodRecorder.o(6324);
                            return true;
                        }
                    }
                } catch (Throwable th) {
                    MethodRecorder.o(6324);
                    throw th;
                }
            }
        }
        if (assemblyId != null) {
            synchronized (this.f41629c) {
                try {
                    Iterator<b> it2 = this.f41629c.iterator();
                    while (it2.hasNext()) {
                        if (assemblyId.equals(it2.next().f41637b.getAssemblyId())) {
                            MethodRecorder.o(6324);
                            return true;
                        }
                    }
                } catch (Throwable th2) {
                    MethodRecorder.o(6324);
                    throw th2;
                }
            }
        }
        MethodRecorder.o(6324);
        return false;
    }

    protected void y(final Context context, final Resource resource, final String message) {
        MethodRecorder.i(6337);
        this.f41628b.post(new a(resource, message));
        MethodRecorder.o(6337);
    }
}
