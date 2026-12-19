package com.samsung.android.rubin.sdk.module.generalcollection.batch;

import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalcollection.CollectionResultCode;
import com.samsung.android.rubin.sdk.module.generalcollection.model.MultiCollectionLog;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import mm.d;
import mm.n;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30BatchCollection implements BatchCollection, CoroutineScope {
    public static final Companion Companion = new Companion(null);
    public static final int ONCE_DATA_SIZE = 512000;
    private final d ctx$delegate;
    private final d logger$delegate;
    private final CompletableJob pendingJobs;
    private final List<Uri> uris;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public V30BatchCollection() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V30BatchCollection$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30BatchCollection$special$$inlined$inject$2.INSTANCE);
        this.pendingJobs = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        this.uris = a.O(qg.a.f20934a);
    }

    private final ArrayList<JSONArray> convertListMapToJsonArrays(List<? extends Map<String, String>> list) throws JSONException {
        ArrayList<JSONArray> arrayList = new ArrayList<>();
        int i6 = 0;
        while (i6 < list.size()) {
            JSONArray jSONArray = new JSONArray();
            int i10 = 0;
            while (i6 < list.size()) {
                JSONObject jSONObjectConvertMapToJson = convertMapToJson(list.get(i6));
                String string = jSONObjectConvertMapToJson.toString();
                k.l(string, "jsonObject.toString()");
                byte[] bytes = string.getBytes(dn.a.f9100a);
                k.l(bytes, "this as java.lang.String).getBytes(charset)");
                int length = bytes.length;
                if (length <= 512000) {
                    i10 += length;
                    if (i10 > 512000) {
                        break;
                    }
                    jSONArray.put(jSONObjectConvertMapToJson);
                }
                i6++;
            }
            arrayList.add(jSONArray);
        }
        return arrayList;
    }

    private final JSONObject convertMapToJson(Map<String, String> map) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            jSONObject.put(entry.getKey(), entry.getValue());
        }
        return jSONObject;
    }

    private final ArrayList<JSONObject> convertMultiCollectionLogToJsonArrays(MultiCollectionLog multiCollectionLog) throws JSONException {
        ArrayList<JSONObject> arrayList = new ArrayList<>();
        for (JSONArray jSONArray : convertListMapToJsonArrays(multiCollectionLog.getCdl())) {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("cltid", multiCollectionLog.getCollectionId());
            jSONObject.put("cdl", jSONArray);
            jSONObject.put("cts", multiCollectionLog.getTime());
            jSONObject.put("ctz", multiCollectionLog.getTimezone());
            arrayList.add(jSONObject);
        }
        return arrayList;
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    @Override // kotlinx.coroutines.CoroutineScope
    public CoroutineContext getCoroutineContext() {
        return Dispatchers.getDefault().plus(this.pendingJobs);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.generalcollection.batch.BatchCollection
    public ApiResult<n, CollectionResultCode> submitLogBulk(String str, long j10, long j11, MultiCollectionLog multiCollectionLog) {
        k.m(str, "token");
        k.m(multiCollectionLog, OdmProviderContract.WorkHistory.COLUMN_LOG);
        int i6 = 9;
        try {
            int i10 = 1;
            for (JSONObject jSONObject : convertMultiCollectionLogToJsonArrays(multiCollectionLog)) {
                Bundle bundle = new Bundle();
                bundle.putString("token", str);
                bundle.putLong("start_time", j10);
                bundle.putLong("end_time", j11);
                bundle.putString("body", jSONObject.toString());
                Bundle bundleCall = InjectorKt.getContentResolver(getCtx()).call(qg.a.f20934a, "batch_collect", (String) null, bundle);
                i10 = bundleCall != null ? bundleCall.getInt("result") : 9;
                InjectorKt.d(getLogger(), "submitLog result = " + i10);
            }
            i6 = i10;
        } catch (Exception e3) {
            InjectorKt.d(getLogger(), "failed summitLog. " + e3.getMessage());
        }
        return CollectionResultCode.Companion.toApiResult(i6);
    }
}
