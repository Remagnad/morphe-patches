package com.android.thememanager.basemodule.unzip;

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
import com.android.thememanager.basemodule.controller.v;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.router.app.NavigationService;
import com.android.thememanager.basemodule.router.app.ThemeAppService;
import com.android.thememanager.basemodule.utils.e1;
import com.android.thememanager.basemodule.utils.h3;
import com.android.thememanager.basemodule.utils.o0;
import com.android.thememanager.basemodule.utils.q;
import com.android.thememanager.basemodule.utils.w2;
import com.android.thememanager.basemodule.utils.z;
import com.miui.miapm.block.core.MethodRecorder;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import l3.i;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class c implements l3.c, com.android.thememanager.basemodule.analysis.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f60011g = "action_resource_import_complete";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f60012h = "action_resource_import_fail";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f60013i = "action_resource_import_start";

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final String f60014j = "action_resource_import_udpate";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String f60015k = "extra_resource";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final String f60016l = "extra_import_current_bytes";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final String f60017m = "extra_import_total_bytes";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f60018n = "ThemeImportManager";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private volatile boolean f60022d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private List<b> f60021c = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Object f60023e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Map<String, WeakReference<v>> f60024f = new HashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f60019a = com.android.thememanager.basemodule.controller.a.e().c();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Handler f60020b = new Handler(Looper.getMainLooper());

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Resource f60025a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f60026b;

        a(final Resource val$resource, final String val$message) {
            this.f60025a = val$resource;
            this.f60026b = val$message;
        }

        @Override // java.lang.Runnable
        public void run() {
            MethodRecorder.i(4283);
            h3.k((TextUtils.isEmpty(this.f60025a.getTitle()) ? this.f60025a.getTitle() : this.f60025a.getDownloadPath()) + ": " + this.f60026b, 0);
            MethodRecorder.o(4283);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    private static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        ResourceContext f60028a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        Resource f60029b;

        public b(ResourceContext resContext, Resource resource) {
            this.f60028a = resContext;
            this.f60029b = resource;
        }
    }

    /* JADX INFO: renamed from: com.android.thememanager.basemodule.unzip.c$c, reason: collision with other inner class name */
    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    private static class C0469c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        boolean f60030a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f60031b;

        private C0469c() {
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    private class d extends AsyncTask<Void, Void, Void> {
        private C0469c b(b job) throws Throwable {
            MethodRecorder.i(4180);
            c.this.s(job.f60029b);
            C0469c c0469c = new C0469c();
            try {
                String strE = c.this.o(job.f60028a).E(job.f60029b);
                c0469c.f60031b = strE;
                c cVar = c.this;
                cVar.k(cVar.f60019a, job.f60029b, job.f60028a, strE);
                c0469c.f60030a = true;
            } catch (ImportException e10) {
                c0469c.f60031b = e10.getMessage();
                if (e10.getErrorType() == ImportException.a.PATCH) {
                    c cVar2 = c.this;
                    Context context = cVar2.f60019a;
                    cVar2.y(context, job.f60029b, context.getString(h3.b.s.mD));
                    job.f60029b.setOnlinePath(null);
                    com.android.thememanager.basemodule.download.b bVarH = com.android.thememanager.basemodule.controller.a.e().h();
                    com.android.thememanager.basemodule.analysis.b.a aVar = new com.android.thememanager.basemodule.analysis.b.a();
                    aVar.f58170b = com.android.thememanager.basemodule.analysis.a.Mr;
                    aVar.f58171c = "";
                    aVar.f58169a = com.android.thememanager.basemodule.analysis.b.b();
                    bVarH.h(job.f60029b, job.f60028a, aVar);
                } else {
                    c cVar3 = c.this;
                    Context context2 = cVar3.f60019a;
                    cVar3.y(context2, job.f60029b, context2.getString(h3.b.s.jE));
                    q.b(e10);
                }
            }
            MethodRecorder.o(4180);
            return c0469c;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Void doInBackground(Void... params) throws Throwable {
            b bVar;
            MethodRecorder.i(4179);
            while (true) {
                synchronized (c.this.f60021c) {
                    try {
                        if (c.this.f60021c.isEmpty()) {
                            synchronized (c.this.f60023e) {
                                try {
                                    c.this.f60022d = false;
                                } finally {
                                    MethodRecorder.o(4179);
                                }
                            }
                            return null;
                        }
                        bVar = (b) c.this.f60021c.get(0);
                    } catch (Throwable th) {
                        MethodRecorder.o(4179);
                        throw th;
                    }
                }
                C0469c c0469cB = b(bVar);
                synchronized (c.this.f60021c) {
                    try {
                        c.this.f60021c.remove(bVar);
                    } catch (Throwable th2) {
                        MethodRecorder.o(4179);
                        throw th2;
                    }
                }
                if (c0469cB.f60030a) {
                    c.this.t(bVar.f60029b, c0469cB.f60031b);
                } else {
                    c.this.r(bVar.f60029b, c0469cB.f60031b);
                }
            }
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            boolean z10;
            MethodRecorder.i(4178);
            if (c.this.f60022d) {
                z10 = false;
            } else {
                synchronized (c.this.f60023e) {
                    try {
                        if (c.this.f60022d) {
                            z10 = false;
                        } else {
                            z10 = true;
                            c.this.f60022d = true;
                        }
                    } finally {
                        MethodRecorder.o(4178);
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
        MethodRecorder.i(4290);
        new d().executeOnExecutor(z.e(), new Void[0]);
        MethodRecorder.o(4290);
    }

    private void g(int id2, Context context, Resource resource, ResourceContext resContext, String title, int count) {
        Intent intentD;
        MethodRecorder.i(4298);
        Intent intentN = n(context, NotificationMiddleActivity.f52811c);
        intentN.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
        PendingIntent activity = PendingIntent.getActivity(context, 101, intentN, 201326592);
        Intent intentN2 = n(context, NotificationMiddleActivity.f52813e);
        intentN2.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
        if (count == 1) {
            intentD = new Intent(com.android.thememanager.basemodule.resource.f.f59367m);
            intentD.addCategory("android.intent.category.DEFAULT");
            intentD.addFlags(268435456);
            intentD.setData(Uri.parse(l3.c.VG + resource.getLocalId()));
        } else {
            intentD = com.android.thememanager.basemodule.router.d.d(resContext);
            intentD.setFlags(268435456);
        }
        intentD.putExtra(l3.c.PH, "push");
        intentD.putExtra(l3.c.MH, "push");
        intentD.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
        intentN2.putExtra(NotificationMiddleActivity.f52819k, intentD);
        e1.f().w(title).j(o0.m(h3.b.s.yF)).u(p(context)).n(activity).l(PendingIntent.getActivity(context, 100, intentN2, 201326592)).r(5).g(true).A();
        MethodRecorder.o(4298);
    }

    private void j(Context context, Resource resource, ResourceContext resContext) {
        MethodRecorder.i(4297);
        SharedPreferences sharedPreferences = context.getSharedPreferences(NotificationMiddleActivity.f52816h, 0);
        int i10 = sharedPreferences.getInt(NotificationMiddleActivity.f52818j, 0) + 1;
        g(4, context, resource, resContext, context.getResources().getQuantityString(h3.b.q.f167437v0, 1, Integer.valueOf(i10)), i10);
        sharedPreferences.edit().putInt(NotificationMiddleActivity.f52818j, i10).apply();
        MethodRecorder.o(4297);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k(Context context, Resource resource, ResourceContext resContext, String message) {
        MethodRecorder.i(4294);
        if (resContext == null) {
            Log.i(f60018n, "dispatch error resContext null");
            MethodRecorder.o(4294);
            return;
        }
        if (!TextUtils.isEmpty(message)) {
            if (h(resContext)) {
                l(context, resContext, message);
            }
            MethodRecorder.o(4294);
        } else if (TextUtils.isEmpty(resource.getOnlineId())) {
            Log.i(f60018n, "dispatch error not online resource");
            MethodRecorder.o(4294);
        } else {
            if ("rearscreen".equals(resContext.getResourceCode())) {
                MethodRecorder.o(4294);
                return;
            }
            if ("fonts".equals(resContext.getResourceCode())) {
                j(context, resource, resContext);
            } else {
                m(context, resource, resContext);
            }
            MethodRecorder.o(4294);
        }
    }

    private void l(Context context, ResourceContext resContext, String message) {
        MethodRecorder.i(4299);
        String string = context.getString(h3.b.s.nD);
        Intent intentN = n(context, NotificationMiddleActivity.f52815g);
        intentN.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
        PendingIntent activity = PendingIntent.getActivity(context, 101, intentN, 201326592);
        Intent intentD = com.android.thememanager.basemodule.router.d.d(resContext);
        intentD.setFlags(268468224);
        Intent intentN2 = n(context, NotificationMiddleActivity.f52814f);
        intentN2.putExtra(NotificationMiddleActivity.f52819k, intentD);
        PendingIntent activity2 = PendingIntent.getActivity(context, 100, intentN2, 201326592);
        e1.a aVarF = e1.f();
        aVarF.w(string).j(message).u(p(context));
        aVarF.n(activity).l(activity2).g(true);
        aVarF.A();
        MethodRecorder.o(4299);
    }

    private void m(Context context, Resource resource, ResourceContext resContext) {
        MethodRecorder.i(4296);
        SharedPreferences sharedPreferences = context.getSharedPreferences(NotificationMiddleActivity.f52816h, 0);
        int i10 = sharedPreferences.getInt(NotificationMiddleActivity.f52817i, 0) + 1;
        g(3, context, resource, resContext, context.getResources().getQuantityString(h3.b.q.f167439w0, i10, Integer.valueOf(i10)), i10);
        sharedPreferences.edit().putInt(NotificationMiddleActivity.f52817i, i10).apply();
        MethodRecorder.o(4296);
    }

    private Intent n(Context context, String type) {
        MethodRecorder.i(4300);
        Intent intent = new Intent(context, (Class<?>) NotificationMiddleActivity.class);
        intent.addFlags(268435456);
        intent.addFlags(32768);
        intent.putExtra(NotificationMiddleActivity.f52812d, type);
        MethodRecorder.o(4300);
        return intent;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public g o(ResourceContext resContext) {
        MethodRecorder.i(4292);
        g gVarI = i(resContext);
        gVarI.N(q(resContext));
        MethodRecorder.o(4292);
        return gVarI;
    }

    private v q(ResourceContext resContext) {
        MethodRecorder.i(4291);
        String resourceCode = resContext.getResourceCode();
        v vVarL = this.f60024f.get(resourceCode) != null ? this.f60024f.get(resourceCode).get() : null;
        if (vVarL == null) {
            vVarL = com.android.thememanager.basemodule.controller.a.e().g().l(resContext);
            this.f60024f.put(resourceCode, new WeakReference<>(vVarL));
        }
        MethodRecorder.o(4291);
        return vVarL;
    }

    private void z(Context context, String localId, String title) {
        MethodRecorder.i(4307);
        Intent intent = new Intent(com.android.thememanager.basemodule.resource.f.f59367m);
        intent.addCategory("android.intent.category.DEFAULT");
        intent.addFlags(268468224);
        intent.setData(Uri.parse(l3.c.VG + localId));
        e1.f().w(context.getString(h3.b.s.TL)).j(context.getString(h3.b.s.uM, title)).u(h3.b.h.S10).l(PendingIntent.getActivity(context, 0, intent, 1275068416)).g(true).r(i.b.f177666k).A();
        MethodRecorder.o(4307);
    }

    protected boolean h(ResourceContext resContext) {
        MethodRecorder.i(4295);
        boolean z10 = resContext.getResourceFormat() == 1;
        MethodRecorder.o(4295);
        return z10;
    }

    protected g i(ResourceContext resContext) {
        MethodRecorder.i(4293);
        g gVar = new g(resContext);
        MethodRecorder.o(4293);
        return gVar;
    }

    protected int p(Context context) {
        MethodRecorder.i(4306);
        int iT = w2.t();
        MethodRecorder.o(4306);
        return iT;
    }

    protected void r(Resource resource, String message) {
        MethodRecorder.i(4304);
        Intent intent = new Intent();
        intent.putExtra(f60015k, resource);
        intent.setAction(f60012h);
        this.f60019a.sendBroadcast(intent);
        MethodRecorder.o(4304);
    }

    protected void s(Resource resource) {
        MethodRecorder.i(4302);
        Intent intent = new Intent();
        intent.putExtra(f60015k, resource);
        intent.setAction(f60013i);
        this.f60019a.sendBroadcast(intent);
        MethodRecorder.o(4302);
    }

    protected void t(Resource resource, String message) {
        String strN;
        MethodRecorder.i(4303);
        Intent intent = new Intent();
        intent.putExtra(f60015k, resource);
        intent.setAction(f60011g);
        this.f60019a.sendBroadcast(intent);
        if (z3.h.K1() && (strN = w2.n(null)) != null && strN.equals(resource.getLocalId())) {
            if (((PowerManager) this.f60019a.getSystemService("power")).isScreenOn()) {
                ((ThemeAppService) com.alibaba.android.arouter.launcher.a.j().p(ThemeAppService.class)).i();
            } else {
                Log.d(f60018n, "IdleUpdateThemeTask:import completion and apply");
                ((NavigationService) com.alibaba.android.arouter.launcher.a.j().p(NavigationService.class)).x(this.f60019a, strN, true, true);
            }
        }
        String strN2 = w2.n(null);
        String localId = resource.getParentResources().size() != 0 ? resource.getParentResources().get(0).getLocalId() : resource.getLocalId();
        if (strN2 != null && strN2.equals(localId)) {
            z(this.f60019a, localId, resource.getTitle());
        }
        MethodRecorder.o(4303);
    }

    protected void u(Resource resource) {
        MethodRecorder.i(4305);
        MethodRecorder.o(4305);
    }

    public void v(ResourceContext resContext, Resource resource) {
        MethodRecorder.i(4289);
        synchronized (this.f60021c) {
            try {
                Iterator<b> it = this.f60021c.iterator();
                do {
                    if (!it.hasNext()) {
                        this.f60021c.add(new b(resContext, resource));
                        break;
                    }
                } while (!resource.getDownloadPath().equals(it.next().f60029b.getDownloadPath()));
            } finally {
                MethodRecorder.o(4289);
            }
        }
        A();
    }

    public boolean w() {
        MethodRecorder.i(4287);
        boolean z10 = this.f60022d;
        MethodRecorder.o(4287);
        return z10;
    }

    public boolean x(Resource resource) {
        MethodRecorder.i(4288);
        String assemblyId = resource.getAssemblyId();
        String downloadPath = resource.getDownloadPath();
        if (downloadPath != null) {
            synchronized (this.f60021c) {
                try {
                    Iterator<b> it = this.f60021c.iterator();
                    while (it.hasNext()) {
                        if (downloadPath.equals(it.next().f60029b.getDownloadPath())) {
                            MethodRecorder.o(4288);
                            return true;
                        }
                    }
                } catch (Throwable th) {
                    MethodRecorder.o(4288);
                    throw th;
                }
            }
        }
        if (assemblyId != null) {
            synchronized (this.f60021c) {
                try {
                    Iterator<b> it2 = this.f60021c.iterator();
                    while (it2.hasNext()) {
                        if (assemblyId.equals(it2.next().f60029b.getAssemblyId())) {
                            MethodRecorder.o(4288);
                            return true;
                        }
                    }
                } catch (Throwable th2) {
                    MethodRecorder.o(4288);
                    throw th2;
                }
            }
        }
        MethodRecorder.o(4288);
        return false;
    }

    protected void y(final Context context, final Resource resource, final String message) {
        MethodRecorder.i(4301);
        this.f60020b.post(new a(resource, message));
        MethodRecorder.o(4301);
    }
}
