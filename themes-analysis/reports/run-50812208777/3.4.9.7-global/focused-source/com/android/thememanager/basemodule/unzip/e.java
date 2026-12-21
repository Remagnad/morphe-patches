package com.android.thememanager.basemodule.unzip;

import android.content.Context;
import android.os.AsyncTask;
import android.util.Pair;
import com.android.thememanager.basemodule.controller.local.PersistenceException;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.z;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.File;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class e implements com.android.thememanager.basemodule.resource.constants.c {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected static Map<String, Integer> f60033g;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private volatile boolean f60036c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected com.android.thememanager.basemodule.unzip.b f60037d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected Context f60038e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Map<String, d> f60034a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Object f60035b = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f60039f = true;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    class a implements com.android.thememanager.basemodule.download.b.InterfaceC0452b {
        a() {
        }

        @Override // com.android.thememanager.basemodule.download.b.InterfaceC0452b
        public void handleDownloadComplete(String downloadPath, String assemblyId, String extraData, com.android.thememanager.basemodule.download.c.e currStatus, boolean downloadSuccess, int downloadFailCode) {
            MethodRecorder.i(4197);
            if (downloadSuccess) {
                e.this.h(downloadPath, assemblyId, extraData);
            }
            MethodRecorder.o(4197);
        }

        @Override // com.android.thememanager.basemodule.download.b.InterfaceC0452b
        public void handleDownloadProgressUpdate(String downloadPath, String assemblyId, String extraData, com.android.thememanager.basemodule.download.c.e currStatus, int currBytes, int totalBytes) {
            MethodRecorder.i(4196);
            MethodRecorder.o(4196);
        }

        @Override // com.android.thememanager.basemodule.download.b.InterfaceC0452b
        public void handleDownloadStatusChange(String downloadPath, String assemblyId, String extraData, com.android.thememanager.basemodule.download.c.e currStatus, int currBytes, int totalBytes) {
            MethodRecorder.i(4195);
            MethodRecorder.o(4195);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    private class b extends AsyncTask<Void, Void, Void> {
        private d b() {
            MethodRecorder.i(4329);
            synchronized (e.this.f60034a) {
                try {
                    int iG = -1;
                    String str = null;
                    for (String str2 : e.this.f60034a.keySet()) {
                        if (iG < e.this.g(str2)) {
                            iG = e.this.g(str2);
                            str = str2;
                        }
                    }
                    if (str == null) {
                        MethodRecorder.o(4329);
                        return null;
                    }
                    d dVar = e.this.f60034a.get(str);
                    MethodRecorder.o(4329);
                    return dVar;
                } catch (Throwable th) {
                    MethodRecorder.o(4329);
                    throw th;
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Void doInBackground(Void... params) {
            d dVarB;
            MethodRecorder.i(4327);
            while (true) {
                synchronized (e.this.f60034a) {
                    try {
                        dVarB = b();
                        if (dVarB == null) {
                            MethodRecorder.o(4327);
                            return null;
                        }
                        e.this.f60034a.remove(dVarB.a());
                    } catch (Throwable th) {
                        MethodRecorder.o(4327);
                        throw th;
                    }
                }
                dVarB.g();
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(Void result) {
            MethodRecorder.i(4328);
            e.this.f60036c = false;
            super.onPostExecute(result);
            MethodRecorder.o(4328);
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            boolean z10;
            MethodRecorder.i(4326);
            if (e.this.f60036c) {
                z10 = false;
            } else {
                synchronized (e.this.f60035b) {
                    try {
                        if (e.this.f60036c) {
                            z10 = false;
                        } else {
                            z10 = true;
                            e.this.f60036c = true;
                        }
                    } finally {
                        MethodRecorder.o(4326);
                    }
                }
            }
            if (!z10) {
                cancel(false);
            }
            super.onPreExecute();
        }

        private b() {
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    protected class c extends d {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final String f60042e = "import_new_download_scanner_tag";

        public c(ResourceContext resContext) {
            super(resContext);
        }

        private void h() {
            File file;
            ResourceContext resourceContextA;
            Resource resourceA;
            String downloadPath;
            MethodRecorder.i(4200);
            n3.g gVar = new n3.g();
            n3.c cVar = new n3.c();
            File file2 = new File(this.f60044a.getAsyncImportFolder());
            if (!file2.exists()) {
                if (!file2.isDirectory()) {
                    file2.delete();
                }
                MethodRecorder.o(4200);
                return;
            }
            if (file2.listFiles() == null) {
                MethodRecorder.o(4200);
                return;
            }
            for (File file3 : file2.listFiles()) {
                String name = file3.getName();
                if (!name.equals(com.android.thememanager.basemodule.resource.constants.c.Nv)) {
                    if (name.endsWith(com.android.thememanager.basemodule.resource.constants.c.kv)) {
                        file = new File(this.f60044a.getAsyncImportFolder() + name.substring(0, name.indexOf(com.android.thememanager.basemodule.resource.constants.c.kv)));
                        if (file.exists()) {
                            resourceContextA = null;
                            try {
                                resourceA = gVar.a(file3);
                                try {
                                    resourceContextA = cVar.a(file);
                                } catch (PersistenceException unused) {
                                    file3.delete();
                                    file.delete();
                                }
                            } catch (PersistenceException unused2) {
                                resourceA = null;
                            }
                            if (resourceA != null && resourceContextA != null && !com.android.thememanager.basemodule.controller.a.e().h().x(resourceA) && (downloadPath = resourceA.getDownloadPath()) != null) {
                                if (!new File(downloadPath).exists()) {
                                    file3.delete();
                                    file.delete();
                                } else if (e.this.f60037d.g(resourceA)) {
                                    continue;
                                } else {
                                    synchronized (this.f60045b) {
                                        try {
                                            this.f60045b.put(downloadPath, new Pair<>(resourceContextA, resourceA));
                                        } catch (Throwable th) {
                                            MethodRecorder.o(4200);
                                            throw th;
                                        }
                                    }
                                }
                            }
                        } else {
                            file3.delete();
                        }
                    } else {
                        File file4 = new File(this.f60044a.getAsyncImportFolder() + name + com.android.thememanager.basemodule.resource.constants.c.kv);
                        if (file4.exists()) {
                            file = file3;
                            file3 = file4;
                            resourceContextA = null;
                            resourceA = gVar.a(file3);
                            resourceContextA = cVar.a(file);
                            if (resourceA != null) {
                                continue;
                            }
                        } else {
                            file3.delete();
                        }
                    }
                }
            }
            MethodRecorder.o(4200);
        }

        @Override // com.android.thememanager.basemodule.unzip.e.d
        public String a() {
            MethodRecorder.i(4199);
            MethodRecorder.o(4199);
            return f60042e;
        }

        @Override // com.android.thememanager.basemodule.unzip.e.d
        public void e() {
            MethodRecorder.i(4198);
            h();
            MethodRecorder.o(4198);
        }
    }

    static {
        HashMap map = new HashMap();
        f60033g = map;
        map.put(c.f60042e, 1);
    }

    public e() {
        Context contextC = com.android.thememanager.basemodule.controller.a.e().c();
        this.f60038e = contextC;
        this.f60037d = f(contextC);
        com.android.thememanager.basemodule.controller.a.e().h().e(new a());
    }

    private b e() {
        MethodRecorder.i(4174);
        b bVar = new b();
        MethodRecorder.o(4174);
        return bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int g(String ScannerTag) {
        MethodRecorder.i(4176);
        int iIntValue = f60033g.get(ScannerTag) != null ? f60033g.get(ScannerTag).intValue() : 0;
        MethodRecorder.o(4176);
        return iIntValue;
    }

    private void j() {
        MethodRecorder.i(4175);
        e().executeOnExecutor(z.e(), new Void[0]);
        MethodRecorder.o(4175);
    }

    protected com.android.thememanager.basemodule.unzip.b f(Context context) {
        MethodRecorder.i(4177);
        com.android.thememanager.basemodule.unzip.b bVar = new com.android.thememanager.basemodule.unzip.b(context);
        MethodRecorder.o(4177);
        return bVar;
    }

    public void h(String storedPath, String assemblyId, String extraData) {
        MethodRecorder.i(4172);
        ResourceContext resourceContextE = com.android.thememanager.basemodule.controller.a.e().g().e(extraData);
        if (!resourceContextE.isSelfDescribing()) {
            i(resourceContextE, true);
        }
        MethodRecorder.o(4172);
    }

    public void i(ResourceContext resContext, boolean forceScan) {
        MethodRecorder.i(4173);
        if (forceScan || this.f60039f) {
            this.f60039f = false;
            c cVar = new c(resContext);
            synchronized (this.f60034a) {
                try {
                    this.f60034a.put(cVar.a(), cVar);
                } finally {
                    MethodRecorder.o(4173);
                }
            }
            j();
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    protected abstract class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        protected ResourceContext f60044a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        protected Map<String, Pair<ResourceContext, Resource>> f60045b = new HashMap();

        public d(ResourceContext resContext) {
            this.f60044a = resContext;
        }

        public abstract String a();

        protected void b() {
            Iterator<String> it = this.f60045b.keySet().iterator();
            while (it.hasNext()) {
                Pair<ResourceContext, Resource> pair = this.f60045b.get(it.next());
                e.this.f60037d.e((ResourceContext) pair.first, (Resource) pair.second);
            }
        }

        protected boolean c() {
            return true;
        }

        public void g() {
            f();
            e();
            if (c()) {
                b();
            }
            d();
        }

        protected void d() {
        }

        protected void e() {
        }

        protected void f() {
        }
    }
}
