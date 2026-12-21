package com.android.thememanager.controller.cdk;

import a3.e;
import android.os.AsyncTask;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import com.android.thememanager.R;
import com.android.thememanager.basemodule.controller.r;
import com.android.thememanager.basemodule.resource.ResourceHelper;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.unzip.b;
import com.android.thememanager.basemodule.utils.g;
import com.android.thememanager.basemodule.utils.l0;
import com.android.thememanager.basemodule.utils.m;
import com.android.thememanager.j;
import com.miui.miapm.block.core.MethodRecorder;
import com.thememanager.network.exception.HttpStatusException;
import ja.f;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
@f
public class MiCoinCdkMgr implements b.InterfaceC0299b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f42743c = "MiCoinCdkMgr";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private a f42744a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    b f42745b;

    public static class ConversionAsyncTask extends AsyncTask<Void, Void, ConversionStatus> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Resource f42746a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f42747b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private volatile int f42748c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f42749d;

        enum ConversionStatus {
            SUCCESS,
            NON_NETWORK,
            SERVICE_ERROR,
            RIGHTS_INVALID,
            FAILED_OTHER;

            public static ConversionStatus valueOf(String str) {
                MethodRecorder.i(15320);
                ConversionStatus conversionStatus = (ConversionStatus) Enum.valueOf(ConversionStatus.class, str);
                MethodRecorder.o(15320);
                return conversionStatus;
            }

            /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
            public static ConversionStatus[] valuesCustom() {
                MethodRecorder.i(15319);
                ConversionStatus[] conversionStatusArr = (ConversionStatus[]) values().clone();
                MethodRecorder.o(15319);
                return conversionStatusArr;
            }
        }

        public ConversionAsyncTask(Resource resource, String str, String str2) {
            this.f42746a = resource;
            this.f42747b = str;
            this.f42749d = str2;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public ConversionStatus doInBackground(Void... voidArr) {
            ConversionStatus conversionStatus;
            MethodRecorder.i(15314);
            ConversionStatus conversionStatus2 = ConversionStatus.FAILED_OTHER;
            this.f42748c = -1;
            HashMap map = new HashMap();
            map.put("isDown", com.ot.pubsub.util.a.f105377c);
            try {
                String strA = l0.a(com.android.thememanager.basemodule.controller.online.f.z(this.f42746a, this.f42747b, map));
                if (!TextUtils.isEmpty(strA)) {
                    this.f42748c = new JSONObject(strA).optInt(e.S3, -1);
                }
            } catch (HttpStatusException e10) {
                ConversionStatus conversionStatus3 = ConversionStatus.SERVICE_ERROR;
                g.b(e10);
            } catch (IOException e11) {
                ConversionStatus conversionStatus4 = ConversionStatus.NON_NETWORK;
                g.b(e11);
            } catch (Exception e12) {
                g.b(e12);
            }
            this.f42748c = -1;
            if (this.f42748c != 0) {
                try {
                    new File(this.f42749d).delete();
                } catch (Error | Exception e13) {
                    g.b(e13);
                }
                conversionStatus = ConversionStatus.RIGHTS_INVALID;
            } else {
                conversionStatus = ConversionStatus.SUCCESS;
            }
            MethodRecorder.o(15314);
            return conversionStatus;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(ConversionStatus conversionStatus) {
            MethodRecorder.i(15315);
            if (conversionStatus == ConversionStatus.NON_NETWORK) {
                ResourceHelper.F0(R.string.online_no_network, "download|network error");
            } else if (conversionStatus == ConversionStatus.SERVICE_ERROR) {
                ResourceHelper.F0(R.string.resource_server_out_of_service, "download|auth unknown exception " + this.f42748c);
            }
            l7.a.h(MiCoinCdkMgr.f42743c, "cdk finished: " + conversionStatus);
            j.a().b().e();
            MethodRecorder.o(15315);
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            MethodRecorder.i(15313);
            MethodRecorder.o(15313);
        }
    }

    private static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f42750a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private boolean f42751b = false;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Resource f42752c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f42753d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final r f42754e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private String f42755f;

        a(String str, Resource resource, r rVar) {
            this.f42753d = str;
            this.f42752c = resource;
            this.f42754e = rVar;
        }

        private void b() {
            MethodRecorder.i(15318);
            if (!this.f42750a) {
                l7.a.h(MiCoinCdkMgr.f42743c, "wait rights");
                MethodRecorder.o(15318);
            } else if (this.f42751b) {
                new ConversionAsyncTask(this.f42752c, this.f42753d, this.f42755f).executeOnExecutor(m.e(), new Void[0]);
                MethodRecorder.o(15318);
            } else {
                l7.a.h(MiCoinCdkMgr.f42743c, "wait resource");
                MethodRecorder.o(15318);
            }
        }

        public void c(Resource resource) {
            MethodRecorder.i(15317);
            String onlineId = resource.getOnlineId();
            if (!TextUtils.isEmpty(onlineId) && TextUtils.equals(onlineId, this.f42752c.getOnlineId())) {
                this.f42751b = true;
                l7.a.h(MiCoinCdkMgr.f42743c, "onImportSuccessful: " + onlineId);
                b();
            }
            MethodRecorder.o(15317);
        }

        public void d(String str, String str2) {
            MethodRecorder.i(15316);
            if (!TextUtils.isEmpty(str) && TextUtils.equals(str, this.f42752c.getOnlineId())) {
                this.f42750a = true;
                this.f42755f = str2;
                if (this.f42754e.a().f(this.f42752c.getLocalId()) != null) {
                    this.f42751b = true;
                    l7.a.h(MiCoinCdkMgr.f42743c, "resource already downloaded : " + str);
                }
                b();
            }
            MethodRecorder.o(15316);
        }
    }

    public MiCoinCdkMgr() {
        b bVar = new b(b3.a.b());
        this.f42745b = bVar;
        bVar.j(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(Resource resource) {
        a aVar = this.f42744a;
        if (aVar == null || resource == null) {
            return;
        }
        aVar.c(resource);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        MethodRecorder.i(15327);
        this.f42744a = null;
        this.f42745b.k();
        MethodRecorder.o(15327);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void I(Resource resource) {
        MethodRecorder.i(15323);
        MethodRecorder.o(15323);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void L(final Resource resource) {
        MethodRecorder.i(15324);
        l7.a.h(f42743c, "onImportSuccessful: ");
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.android.thememanager.controller.cdk.a
            @Override // java.lang.Runnable
            public final void run() {
                this.f42756a.d(resource);
            }
        });
        MethodRecorder.o(15324);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void b(Resource resource, int i10, int i11) {
        MethodRecorder.i(15326);
        MethodRecorder.o(15326);
    }

    public void f(String str, boolean z10, String str2) {
        MethodRecorder.i(15322);
        if (z10) {
            l7.a.h(f42743c, "on Rights download");
            this.f42744a.d(str, str2);
        } else {
            l7.a.h(f42743c, "on Rights failed");
            e();
        }
        MethodRecorder.o(15322);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void f0(Resource resource) {
        MethodRecorder.i(15325);
        l7.a.h(f42743c, "onImportFailed: ");
        if (resource != null && this.f42744a != null && TextUtils.equals(resource.getOnlineId(), this.f42744a.f42752c.getOnlineId())) {
            e();
        }
        MethodRecorder.o(15325);
    }

    public void g(String str, Resource resource, r rVar) {
        MethodRecorder.i(15321);
        l7.a.h(f42743c, "onStartDownload:  " + str + " id " + resource.getOnlineId());
        this.f42744a = new a(str, resource, rVar);
        this.f42745b.h();
        MethodRecorder.o(15321);
    }
}
