package com.samsung.android.rubin.sdk.module.generalcollection.realtime;

import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalcollection.CollectionResultCode;
import com.samsung.android.rubin.sdk.module.generalcollection.model.SingleCollectionLog;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.concurrent.LinkedBlockingDeque;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import kotlinx.coroutines.SupervisorKt;
import mm.d;
import mm.n;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30RealtimeCollection implements RealtimeCollection, CoroutineScope {
    public static final Companion Companion = new Companion(null);
    public static final int ONCE_DATA_SIZE = 512000;
    public static final int QUEUE_CAPACITY = 500;
    public static final int WAIT_TIME_LOG_APPEND_COUNT = 10;
    public static final long WAIT_TIME_LOG_APPEND_MS = 1000;
    private final d ctx$delegate;
    private final LinkedBlockingDeque<SingleCollectionLog> logQueue;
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

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection$requestSubmit$1, reason: invalid class name */
    @DebugMetadata(c = "com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection$requestSubmit$1", f = "V30RealtimeCollection.kt", i = {0}, l = {152}, m = "invokeSuspend", n = {"times"}, s = {"L$0"})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return V30RealtimeCollection.this.new AnonymousClass1(continuation);
        }

        /* JADX WARN: Code duplicated, block: B:13:0x0038 A[Catch: CancellationException -> 0x007c, TryCatch #0 {CancellationException -> 0x007c, blocks: (B:6:0x0017, B:16:0x0069, B:13:0x0038, B:17:0x006b, B:11:0x0026), top: B:22:0x0007 }] */
        /* JADX WARN: Code duplicated, block: B:15:0x0068 A[RETURN] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:14:0x0066 -> B:16:0x0069). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r11) {
            /*
                r10 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r10.label
                r2 = 1
                if (r1 == 0) goto L23
                if (r1 != r2) goto L1b
                int r1 = r10.I$1
                int r3 = r10.I$0
                java.lang.Object r4 = r10.L$1
                com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection r4 = (com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection) r4
                java.lang.Object r5 = r10.L$0
                kotlin.jvm.internal.x r5 = (kotlin.jvm.internal.x) r5
                uh.a.l0(r11)     // Catch: java.util.concurrent.CancellationException -> L7c
                goto L69
            L1b:
                java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                java.lang.String r11 = "call to 'resume' before 'invoke' with coroutine"
                r10.<init>(r11)
                throw r10
            L23:
                uh.a.l0(r11)
                kotlin.jvm.internal.x r11 = new kotlin.jvm.internal.x     // Catch: java.util.concurrent.CancellationException -> L7c
                r11.<init>()     // Catch: java.util.concurrent.CancellationException -> L7c
                r11.f16617e = r2     // Catch: java.util.concurrent.CancellationException -> L7c
                com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection r1 = com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection.this     // Catch: java.util.concurrent.CancellationException -> L7c
                r3 = 10
                r4 = 0
                r5 = r11
                r9 = r4
                r4 = r1
                r1 = r9
            L36:
                if (r1 >= r3) goto L6b
                um.a r11 = com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection.access$getLogger(r4)     // Catch: java.util.concurrent.CancellationException -> L7c
                java.lang.StringBuilder r6 = new java.lang.StringBuilder     // Catch: java.util.concurrent.CancellationException -> L7c
                r6.<init>()     // Catch: java.util.concurrent.CancellationException -> L7c
                java.lang.String r7 = "Realtime collection: "
                r6.append(r7)     // Catch: java.util.concurrent.CancellationException -> L7c
                int r7 = r5.f16617e     // Catch: java.util.concurrent.CancellationException -> L7c
                int r8 = r7 + 1
                r5.f16617e = r8     // Catch: java.util.concurrent.CancellationException -> L7c
                r6.append(r7)     // Catch: java.util.concurrent.CancellationException -> L7c
                java.lang.String r6 = r6.toString()     // Catch: java.util.concurrent.CancellationException -> L7c
                com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt.d(r11, r6)     // Catch: java.util.concurrent.CancellationException -> L7c
                r10.L$0 = r5     // Catch: java.util.concurrent.CancellationException -> L7c
                r10.L$1 = r4     // Catch: java.util.concurrent.CancellationException -> L7c
                r10.I$0 = r3     // Catch: java.util.concurrent.CancellationException -> L7c
                r10.I$1 = r1     // Catch: java.util.concurrent.CancellationException -> L7c
                r10.label = r2     // Catch: java.util.concurrent.CancellationException -> L7c
                r6 = 1000(0x3e8, double:4.94E-321)
                java.lang.Object r11 = kotlinx.coroutines.DelayKt.delay(r6, r10)     // Catch: java.util.concurrent.CancellationException -> L7c
                if (r11 != r0) goto L69
                return r0
            L69:
                int r1 = r1 + r2
                goto L36
            L6b:
                com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection r11 = com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection.this     // Catch: java.util.concurrent.CancellationException -> L7c
                um.a r11 = com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection.access$getLogger(r11)     // Catch: java.util.concurrent.CancellationException -> L7c
                java.lang.String r0 = "Start submit"
                com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt.d(r11, r0)     // Catch: java.util.concurrent.CancellationException -> L7c
                com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection r11 = com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection.this     // Catch: java.util.concurrent.CancellationException -> L7c
                r11.submitLog()     // Catch: java.util.concurrent.CancellationException -> L7c
                goto L87
            L7c:
                com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection r10 = com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection.this
                um.a r10 = com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection.access$getLogger(r10)
                java.lang.String r11 = "Submit cancelled"
                com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt.d(r10, r11)
            L87:
                mm.n r10 = mm.n.f17980a
                return r10
            */
            throw new UnsupportedOperationException("Method not decompiled: com.samsung.android.rubin.sdk.module.generalcollection.realtime.V30RealtimeCollection.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public V30RealtimeCollection() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V30RealtimeCollection$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30RealtimeCollection$special$$inlined$inject$2.INSTANCE);
        this.pendingJobs = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        this.logQueue = new LinkedBlockingDeque<>(500);
        this.uris = a.O(qg.a.f20934a);
    }

    private final JSONObject convertMapToJson(Map<String, String> map) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            jSONObject.put(entry.getKey(), entry.getValue());
        }
        return jSONObject;
    }

    private final JSONObject convertSingleCollectionLogToJson(SingleCollectionLog singleCollectionLog) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("cltid", singleCollectionLog.getCollectionId());
        jSONObject.put("cd", convertMapToJson(singleCollectionLog.getCd()));
        jSONObject.put("cts", singleCollectionLog.getTime());
        jSONObject.put("ctz", singleCollectionLog.getTimezone());
        return jSONObject;
    }

    private final ArrayList<JSONArray> convertSingleCollectionLogsToJsonArrays(ArrayList<SingleCollectionLog> arrayList) throws JSONException {
        ArrayList<JSONArray> arrayList2 = new ArrayList<>();
        int i6 = 0;
        while (i6 < arrayList.size()) {
            JSONArray jSONArray = new JSONArray();
            int i10 = 0;
            while (i6 < arrayList.size()) {
                SingleCollectionLog singleCollectionLog = arrayList.get(i6);
                k.l(singleCollectionLog, "logs[index]");
                JSONObject jSONObjectConvertSingleCollectionLogToJson = convertSingleCollectionLogToJson(singleCollectionLog);
                String string = jSONObjectConvertSingleCollectionLogToJson.toString();
                k.l(string, "jsonObject.toString()");
                byte[] bytes = string.getBytes(dn.a.f9100a);
                k.l(bytes, "this as java.lang.String).getBytes(charset)");
                int length = bytes.length;
                if (length <= 512000) {
                    i10 += length;
                    if (i10 > 512000) {
                        break;
                    }
                    jSONArray.put(jSONObjectConvertSingleCollectionLogToJson);
                }
                i6++;
            }
            arrayList2.add(jSONArray);
        }
        return arrayList2;
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    private final void requestSubmit() {
        JobKt__JobKt.cancelChildren$default((Job) this.pendingJobs, (CancellationException) null, 1, (Object) null);
        BuildersKt__Builders_commonKt.launch$default(this, null, null, new AnonymousClass1(null), 3, null);
    }

    @Override // com.samsung.android.rubin.sdk.module.generalcollection.realtime.RealtimeCollection
    public ApiResult<n, CollectionResultCode> addLog(SingleCollectionLog singleCollectionLog) throws Exception {
        k.m(singleCollectionLog, OdmProviderContract.WorkHistory.COLUMN_LOG);
        int i6 = 1;
        while (true) {
            try {
                if (this.logQueue.remainingCapacity() == 0) {
                    Job.DefaultImpls.cancel$default((Job) this.pendingJobs, (CancellationException) null, 1, (Object) null);
                    submitLog();
                }
                this.logQueue.add(singleCollectionLog);
                InjectorKt.d(getLogger(), "Add new log, queue size: " + this.logQueue.size());
                requestSubmit();
                break;
            } catch (Exception e3) {
                if (i6 == 3) {
                    throw e3;
                }
                if (i6 == 3) {
                    break;
                }
                i6++;
            }
        }
        return new ApiResult.SUCCESS(n.f17980a, CollectionResultCode.Companion);
    }

    @Override // kotlinx.coroutines.CoroutineScope
    public CoroutineContext getCoroutineContext() {
        return Dispatchers.getDefault().plus(this.pendingJobs);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.generalcollection.realtime.RealtimeCollection
    public void submitLog() {
        try {
            ArrayList<SingleCollectionLog> arrayList = new ArrayList<>();
            this.logQueue.drainTo(arrayList);
            for (JSONArray jSONArray : convertSingleCollectionLogsToJsonArrays(arrayList)) {
                Bundle bundle = new Bundle();
                bundle.putString("body", jSONArray.toString());
                Bundle bundleCall = InjectorKt.getContentResolver(getCtx()).call(qg.a.f20934a, "realtime_collect", (String) null, bundle);
                int i6 = bundleCall != null ? bundleCall.getInt("result") : 9;
                InjectorKt.d(getLogger(), "submitLog result = " + i6);
            }
        } catch (Exception e3) {
            InjectorKt.d(getLogger(), "failed summitLog. " + e3.getMessage());
        }
    }
}
