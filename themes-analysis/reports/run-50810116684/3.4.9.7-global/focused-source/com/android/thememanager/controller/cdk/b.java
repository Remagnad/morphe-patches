package com.android.thememanager.controller.cdk;

import android.os.AsyncTask;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import com.android.thememanager.R;
import com.android.thememanager.basemodule.controller.v;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.c1;
import com.android.thememanager.basemodule.utils.q;
import com.android.thememanager.basemodule.utils.z;
import com.android.thememanager.m;
import com.miui.miapm.block.core.MethodRecorder;
import com.thememanager.network.exception.HttpStatusException;
import id.f;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import l3.e;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
@f
public class b implements com.android.thememanager.basemodule.unzip.b.InterfaceC0468b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f61337c = "MiCoinCdkMgr";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private C0485b f61338a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    com.android.thememanager.basemodule.unzip.b f61339b;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static class a extends AsyncTask<Void, Void, EnumC0484a> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Resource f61340a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f61341b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private volatile int f61342c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f61343d;

        /* JADX INFO: renamed from: com.android.thememanager.controller.cdk.b$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
        enum EnumC0484a {
            SUCCESS,
            NON_NETWORK,
            SERVICE_ERROR,
            RIGHTS_INVALID,
            FAILED_OTHER;

            public static EnumC0484a valueOf(String name) {
                MethodRecorder.i(23548);
                EnumC0484a enumC0484a = (EnumC0484a) Enum.valueOf(EnumC0484a.class, name);
                MethodRecorder.o(23548);
                return enumC0484a;
            }

            /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
            public static EnumC0484a[] valuesCustom() {
                MethodRecorder.i(23547);
                EnumC0484a[] enumC0484aArr = (EnumC0484a[]) values().clone();
                MethodRecorder.o(23547);
                return enumC0484aArr;
            }
        }

        public a(Resource resource, String cdk, String rightsPath) {
            this.f61340a = resource;
            this.f61341b = cdk;
            this.f61343d = rightsPath;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public EnumC0484a doInBackground(Void... params) {
            EnumC0484a enumC0484a;
            MethodRecorder.i(23550);
            EnumC0484a enumC0484a2 = EnumC0484a.FAILED_OTHER;
            this.f61342c = -1;
            HashMap map = new HashMap();
            map.put("isDown", "true");
            try {
                String strA = c1.a(com.android.thememanager.basemodule.controller.online.f.K(this.f61340a, this.f61341b, map));
                if (!TextUtils.isEmpty(strA)) {
                    this.f61342c = new JSONObject(strA).optInt(e.KJ, -1);
                }
            } catch (HttpStatusException e10) {
                EnumC0484a enumC0484a3 = EnumC0484a.SERVICE_ERROR;
                q.b(e10);
            } catch (IOException e11) {
                EnumC0484a enumC0484a4 = EnumC0484a.NON_NETWORK;
                q.b(e11);
            } catch (Exception e12) {
                q.b(e12);
            }
            this.f61342c = -1;
            if (this.f61342c != 0) {
                try {
                    new File(this.f61343d).delete();
                } catch (Error | Exception e13) {
                    q.b(e13);
                }
                enumC0484a = EnumC0484a.RIGHTS_INVALID;
            } else {
                enumC0484a = EnumC0484a.SUCCESS;
            }
            MethodRecorder.o(23550);
            return enumC0484a;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(EnumC0484a result) {
            MethodRecorder.i(23551);
            if (result == EnumC0484a.NON_NETWORK) {
                com.android.thememanager.basemodule.resource.e.F0(R.string.online_no_network, "download|network error");
            } else if (result == EnumC0484a.SERVICE_ERROR) {
                com.android.thememanager.basemodule.resource.e.F0(R.string.resource_server_out_of_service, "download|auth unknown exception " + this.f61342c);
            }
            z8.a.h(b.f61337c, "cdk finished: " + result);
            m.a().b().e();
            MethodRecorder.o(23551);
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            MethodRecorder.i(23549);
            MethodRecorder.o(23549);
        }
    }

    /* JADX INFO: renamed from: com.android.thememanager.controller.cdk.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    private static class C0485b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f61345a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private boolean f61346b = false;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Resource f61347c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f61348d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final v f61349e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private String f61350f;

        C0485b(String cdk, Resource resource, v themeController) {
            this.f61348d = cdk;
            this.f61347c = resource;
            this.f61349e = themeController;
        }

        private void b() {
            MethodRecorder.i(23561);
            if (!this.f61345a) {
                z8.a.h(b.f61337c, "wait rights");
                MethodRecorder.o(23561);
            } else if (this.f61346b) {
                new a(this.f61347c, this.f61348d, this.f61350f).executeOnExecutor(z.e(), new Void[0]);
                MethodRecorder.o(23561);
            } else {
                z8.a.h(b.f61337c, "wait resource");
                MethodRecorder.o(23561);
            }
        }

        public void c(Resource resource) {
            MethodRecorder.i(23560);
            String onlineId = resource.getOnlineId();
            if (!TextUtils.isEmpty(onlineId) && TextUtils.equals(onlineId, this.f61347c.getOnlineId())) {
                this.f61346b = true;
                z8.a.h(b.f61337c, "onImportSuccessful: " + onlineId);
                b();
            }
            MethodRecorder.o(23560);
        }

        public void d(String resourceOnlineId, String rightsPath) {
            MethodRecorder.i(23559);
            if (!TextUtils.isEmpty(resourceOnlineId) && TextUtils.equals(resourceOnlineId, this.f61347c.getOnlineId())) {
                this.f61345a = true;
                this.f61350f = rightsPath;
                if (this.f61349e.a().f(this.f61347c.getLocalId()) != null) {
                    this.f61346b = true;
                    z8.a.h(b.f61337c, "resource already downloaded : " + resourceOnlineId);
                }
                b();
            }
            MethodRecorder.o(23559);
        }
    }

    public b() {
        com.android.thememanager.basemodule.unzip.b bVar = new com.android.thememanager.basemodule.unzip.b(m3.a.b());
        this.f61339b = bVar;
        bVar.j(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(Resource resource) {
        C0485b c0485b = this.f61338a;
        if (c0485b == null || resource == null) {
            return;
        }
        c0485b.c(resource);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        MethodRecorder.i(23558);
        this.f61338a = null;
        this.f61339b.k();
        MethodRecorder.o(23558);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
    public void Z(Resource resource) {
        MethodRecorder.i(23554);
        MethodRecorder.o(23554);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
    public void b(Resource resource, int downloadBytes, int totalBytes) {
        MethodRecorder.i(23557);
        MethodRecorder.o(23557);
    }

    public void f(String resourceOnlineId, boolean succeed, String rightsPath) {
        MethodRecorder.i(23553);
        if (succeed) {
            z8.a.h(f61337c, "on Rights download");
            this.f61338a.d(resourceOnlineId, rightsPath);
        } else {
            z8.a.h(f61337c, "on Rights failed");
            e();
        }
        MethodRecorder.o(23553);
    }

    public void g(String cdk, Resource resource, v themeController) {
        MethodRecorder.i(23552);
        z8.a.h(f61337c, "onStartDownload:  " + cdk + " id " + resource.getOnlineId());
        this.f61338a = new C0485b(cdk, resource, themeController);
        this.f61339b.h();
        MethodRecorder.o(23552);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
    public void q(final Resource resource) {
        MethodRecorder.i(23555);
        z8.a.h(f61337c, "onImportSuccessful: ");
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.android.thememanager.controller.cdk.a
            @Override // java.lang.Runnable
            public final void run() {
                this.f61335a.d(resource);
            }
        });
        MethodRecorder.o(23555);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
    public void y(Resource resource) {
        MethodRecorder.i(23556);
        z8.a.h(f61337c, "onImportFailed: ");
        if (resource != null && this.f61338a != null && TextUtils.equals(resource.getOnlineId(), this.f61338a.f61347c.getOnlineId())) {
            e();
        }
        MethodRecorder.o(23556);
    }
}
