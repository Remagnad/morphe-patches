package com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion;

import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.model.GeneralPreferredContentLog;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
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
import rg.i;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30GeneralPreferredContentInsertion implements GeneralPreferredContentInsertion, CoroutineScope {
    public static final Companion Companion = new Companion(null);
    public static final int QUEUE_CAPACITY = 500;
    public static final int WAIT_TIME_LOG_APPEND_COUNT = 10;
    public static final long WAIT_TIME_LOG_APPEND_MS = 1000;
    private final d ctx$delegate;
    private final LinkedBlockingDeque<GeneralPreferredContentLog> logQueue;
    private final d logger$delegate;
    private final String model;
    private final CompletableJob pendingJobs;
    private final List<Uri> uris;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion$requestSubmit$1, reason: invalid class name */
    @DebugMetadata(c = "com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion$requestSubmit$1", f = "V30GeneralPreferredContentInsertion.kt", i = {0}, l = {109}, m = "invokeSuspend", n = {"times"}, s = {"L$0"})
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
            return V30GeneralPreferredContentInsertion.this.new AnonymousClass1(continuation);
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
                com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion r4 = (com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion) r4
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
                com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion r1 = com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion.this     // Catch: java.util.concurrent.CancellationException -> L7c
                r3 = 10
                r4 = 0
                r5 = r11
                r9 = r4
                r4 = r1
                r1 = r9
            L36:
                if (r1 >= r3) goto L6b
                um.a r11 = com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion.access$getLogger(r4)     // Catch: java.util.concurrent.CancellationException -> L7c
                java.lang.StringBuilder r6 = new java.lang.StringBuilder     // Catch: java.util.concurrent.CancellationException -> L7c
                r6.<init>()     // Catch: java.util.concurrent.CancellationException -> L7c
                java.lang.String r7 = "GeneralPreferredContent Insertion: "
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
                com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion r11 = com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion.this     // Catch: java.util.concurrent.CancellationException -> L7c
                um.a r11 = com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion.access$getLogger(r11)     // Catch: java.util.concurrent.CancellationException -> L7c
                java.lang.String r0 = "Start submit"
                com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt.d(r11, r0)     // Catch: java.util.concurrent.CancellationException -> L7c
                com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion r11 = com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion.this     // Catch: java.util.concurrent.CancellationException -> L7c
                r11.submitLog()     // Catch: java.util.concurrent.CancellationException -> L7c
                goto L87
            L7c:
                com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion r10 = com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion.this
                um.a r10 = com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion.access$getLogger(r10)
                java.lang.String r11 = "Submit cancelled"
                com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt.d(r10, r11)
            L87:
                mm.n r10 = mm.n.f17980a
                return r10
            */
            throw new UnsupportedOperationException("Method not decompiled: com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.V30GeneralPreferredContentInsertion.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public V30GeneralPreferredContentInsertion(String str) {
        k.m(str, OdmProviderContract.PATH_ODM_MODEL);
        this.model = str;
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V30GeneralPreferredContentInsertion$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30GeneralPreferredContentInsertion$special$$inlined$inject$2.INSTANCE);
        this.pendingJobs = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        this.logQueue = new LinkedBlockingDeque<>(500);
        this.uris = a.O(i.f21713a);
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

    @Override // com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.GeneralPreferredContentInsertion
    public ApiResult<n, GeneralPreferenceResultCode> addLog(GeneralPreferredContentLog generalPreferredContentLog) {
        ApiResult.SUCCESS success;
        k.m(generalPreferredContentLog, OdmProviderContract.WorkHistory.COLUMN_LOG);
        int i6 = 1;
        while (true) {
            success = null;
            try {
                if (this.logQueue.remainingCapacity() == 0) {
                    Job.DefaultImpls.cancel$default((Job) this.pendingJobs, (CancellationException) null, 1, (Object) null);
                    submitLog();
                }
                this.logQueue.add(generalPreferredContentLog);
                InjectorKt.d(getLogger(), "Add new log, queue size: " + this.logQueue.size());
                requestSubmit();
                success = new ApiResult.SUCCESS(n.f17980a, GeneralPreferenceResultCode.Companion);
                break;
            } catch (Exception unused) {
                if (i6 == 3 || i6 == 3) {
                    break;
                }
                i6++;
            }
        }
        return success != null ? success : new ApiResult.ERROR(GeneralPreferenceResultCode.RESULT_NOT_DEFINED_ERROR);
    }

    @Override // kotlinx.coroutines.CoroutineScope
    public CoroutineContext getCoroutineContext() {
        return Dispatchers.getDefault().plus(this.pendingJobs);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    public final <T> ArrayList<List<T>> splitList$sdk_release(List<? extends T> list, int i6) {
        k.m(list, "<this>");
        ArrayList<List<T>> arrayList = new ArrayList<>();
        int size = list.size();
        if (i6 <= 0) {
            throw new IllegalArgumentException("Step must be positive, was: " + i6 + '.');
        }
        int i10 = 0;
        int iA = zn.a.A(0, size, i6);
        if (iA >= 0) {
            while (true) {
                int i11 = i10 + i6;
                arrayList.add(list.subList(i10, i11 < list.size() ? i11 : list.size()));
                if (i10 == iA) {
                    break;
                }
                i10 = i11;
            }
        }
        return arrayList;
    }

    @Override // com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.GeneralPreferredContentInsertion
    public ApiResult<n, GeneralPreferenceResultCode> submitLog() {
        ArrayList arrayList = new ArrayList();
        this.logQueue.drainTo(arrayList);
        return submitLogBulk(arrayList);
    }

    @Override // com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.insertion.GeneralPreferredContentInsertion
    public ApiResult<n, GeneralPreferenceResultCode> submitLogBulk(List<GeneralPreferredContentLog> list) {
        k.m(list, "logs");
        Bundle bundle = new Bundle();
        bundle.putString("extra_model", this.model);
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((GeneralPreferredContentLog) it.next()).toOriginalModel());
        }
        bundle.putParcelableArrayList("extra_labels", new ArrayList<>(arrayList));
        Bundle bundleCall = InjectorKt.getContentResolver(getCtx()).call(i.f21713a, "insert", (String) null, bundle);
        return GeneralPreferenceResultCode.Companion.toApiResult(bundleCall != null ? bundleCall.getInt("extra_result") : 9);
    }
}
