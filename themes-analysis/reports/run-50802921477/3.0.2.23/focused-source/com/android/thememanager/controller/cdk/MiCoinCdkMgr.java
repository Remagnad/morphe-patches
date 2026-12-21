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
    private static final String f42745c = "MiCoinCdkMgr";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private a f42746a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    b f42747b;

    public static class ConversionAsyncTask extends AsyncTask<Void, Void, ConversionStatus> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Resource f42748a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f42749b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private volatile int f42750c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f42751d;

        enum ConversionStatus {
            SUCCESS,
            NON_NETWORK,
            SERVICE_ERROR,
            RIGHTS_INVALID,
            FAILED_OTHER;

            public static ConversionStatus valueOf(String str) {
                MethodRecorder.i(18650);
                ConversionStatus conversionStatus = (ConversionStatus) Enum.valueOf(ConversionStatus.class, str);
                MethodRecorder.o(18650);
                return conversionStatus;
            }

            /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
            public static ConversionStatus[] valuesCustom() {
                MethodRecorder.i(18649);
                ConversionStatus[] conversionStatusArr = (ConversionStatus[]) values().clone();
                MethodRecorder.o(18649);
                return conversionStatusArr;
            }
        }

        public ConversionAsyncTask(Resource resource, String str, String str2) {
            this.f42748a = resource;
            this.f42749b = str;
            this.f42751d = str2;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public ConversionStatus doInBackground(Void... voidArr) {
            ConversionStatus conversionStatus;
            MethodRecorder.i(18662);
            ConversionStatus conversionStatus2 = ConversionStatus.FAILED_OTHER;
            this.f42750c = -1;
            HashMap map = new HashMap();
            map.put("isDown", com.ot.pubsub.util.a.f105339c);
            try {
                String strA = l0.a(com.android.thememanager.basemodule.controller.online.f.z(this.f42748a, this.f42749b, map));
                if (!TextUtils.isEmpty(strA)) {
                    this.f42750c = new JSONObject(strA).optInt(e.S3, -1);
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
            this.f42750c = -1;
            if (this.f42750c != 0) {
                try {
                    new File(this.f42751d).delete();
                } catch (Error | Exception e13) {
                    g.b(e13);
                }
                conversionStatus = ConversionStatus.RIGHTS_INVALID;
            } else {
                conversionStatus = ConversionStatus.SUCCESS;
            }
            MethodRecorder.o(18662);
            return conversionStatus;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(ConversionStatus conversionStatus) {
            MethodRecorder.i(18663);
            if (conversionStatus == ConversionStatus.NON_NETWORK) {
                ResourceHelper.F0(R.string.online_no_network, "download|network error");
            } else if (conversionStatus == ConversionStatus.SERVICE_ERROR) {
                ResourceHelper.F0(R.string.resource_server_out_of_service, "download|auth unknown exception " + this.f42750c);
            }
            l7.a.h(MiCoinCdkMgr.f42745c, "cdk finished: " + conversionStatus);
            j.a().b().e();
            MethodRecorder.o(18663);
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            MethodRecorder.i(18661);
            MethodRecorder.o(18661);
        }
    }

    private static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f42752a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private boolean f42753b = false;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Resource f42754c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f42755d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final r f42756e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private String f42757f;

        a(String str, Resource resource, r rVar) {
            this.f42755d = str;
            this.f42754c = resource;
            this.f42756e = rVar;
        }

        private void b() {
            MethodRecorder.i(18653);
            if (!this.f42752a) {
                l7.a.h(MiCoinCdkMgr.f42745c, "wait rights");
                MethodRecorder.o(18653);
            } else if (this.f42753b) {
                new ConversionAsyncTask(this.f42754c, this.f42755d, this.f42757f).executeOnExecutor(m.e(), new Void[0]);
                MethodRecorder.o(18653);
            } else {
                l7.a.h(MiCoinCdkMgr.f42745c, "wait resource");
                MethodRecorder.o(18653);
            }
        }

        public void c(Resource resource) {
            MethodRecorder.i(18652);
            String onlineId = resource.getOnlineId();
            if (!TextUtils.isEmpty(onlineId) && TextUtils.equals(onlineId, this.f42754c.getOnlineId())) {
                this.f42753b = true;
                l7.a.h(MiCoinCdkMgr.f42745c, "onImportSuccessful: " + onlineId);
                b();
            }
            MethodRecorder.o(18652);
        }

        public void d(String str, String str2) {
            MethodRecorder.i(18651);
            if (!TextUtils.isEmpty(str) && TextUtils.equals(str, this.f42754c.getOnlineId())) {
                this.f42752a = true;
                this.f42757f = str2;
                if (this.f42756e.a().f(this.f42754c.getLocalId()) != null) {
                    this.f42753b = true;
                    l7.a.h(MiCoinCdkMgr.f42745c, "resource already downloaded : " + str);
                }
                b();
            }
            MethodRecorder.o(18651);
        }
    }

    public MiCoinCdkMgr() {
        b bVar = new b(b3.a.b());
        this.f42747b = bVar;
        bVar.j(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(Resource resource) {
        a aVar = this.f42746a;
        if (aVar == null || resource == null) {
            return;
        }
        aVar.c(resource);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        MethodRecorder.i(18660);
        this.f42746a = null;
        this.f42747b.k();
        MethodRecorder.o(18660);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void I(Resource resource) {
        MethodRecorder.i(18656);
        MethodRecorder.o(18656);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void L(final Resource resource) {
        MethodRecorder.i(18657);
        l7.a.h(f42745c, "onImportSuccessful: ");
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.android.thememanager.controller.cdk.a
            @Override // java.lang.Runnable
            public final void run() {
                this.f42758a.d(resource);
            }
        });
        MethodRecorder.o(18657);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void b(Resource resource, int i10, int i11) {
        MethodRecorder.i(18659);
        MethodRecorder.o(18659);
    }

    public void f(String str, boolean z10, String str2) {
        MethodRecorder.i(18655);
        if (z10) {
            l7.a.h(f42745c, "on Rights download");
            this.f42746a.d(str, str2);
        } else {
            l7.a.h(f42745c, "on Rights failed");
            e();
        }
        MethodRecorder.o(18655);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void f0(Resource resource) {
        MethodRecorder.i(18658);
        l7.a.h(f42745c, "onImportFailed: ");
        if (resource != null && this.f42746a != null && TextUtils.equals(resource.getOnlineId(), this.f42746a.f42754c.getOnlineId())) {
            e();
        }
        MethodRecorder.o(18658);
    }

    public void g(String str, Resource resource, r rVar) {
        MethodRecorder.i(18654);
        l7.a.h(f42745c, "onStartDownload:  " + str + " id " + resource.getOnlineId());
        this.f42746a = new a(str, resource, rVar);
        this.f42747b.h();
        MethodRecorder.o(18654);
    }
}
