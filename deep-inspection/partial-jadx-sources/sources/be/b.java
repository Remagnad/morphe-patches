package be;

import com.honeyspace.ui.honeypots.tasklist.data.db.InternalTaskLockProvider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String[] f3792e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public InternalTaskLockProvider f3793h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f3794i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f3795j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f3796k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ String[] f3797l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ InternalTaskLockProvider f3798m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(String[] strArr, InternalTaskLockProvider internalTaskLockProvider, Continuation continuation) {
        super(2, continuation);
        this.f3797l = strArr;
        this.f3798m = internalTaskLockProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f3797l, this.f3798m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0030  */
    /* JADX WARN: Code duplicated, block: B:14:0x0038  */
    /* JADX WARN: Code duplicated, block: B:16:0x0052  */
    /* JADX WARN: Code duplicated, block: B:20:0x0078 A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:13:0x0036 -> B:21:0x0079). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:15:0x0050 -> B:21:0x0079). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:17:0x0056 -> B:21:0x0079). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:19:0x0076 -> B:21:0x0079). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:20:0x0078
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r11) {
        /*
            r10 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r10.f3796k
            r2 = 1
            if (r1 == 0) goto L1f
            if (r1 != r2) goto L17
            int r1 = r10.f3795j
            int r3 = r10.f3794i
            com.honeyspace.ui.honeypots.tasklist.data.db.InternalTaskLockProvider r4 = r10.f3793h
            java.lang.String[] r5 = r10.f3792e
            uh.a.l0(r11)
            goto L79
        L17:
            java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
            java.lang.String r11 = "call to 'resume' before 'invoke' with coroutine"
            r10.<init>(r11)
            throw r10
        L1f:
            uh.a.l0(r11)
            java.lang.String[] r11 = r10.f3797l
            if (r11 == 0) goto L7b
            int r1 = r11.length
            com.honeyspace.ui.honeypots.tasklist.data.db.InternalTaskLockProvider r3 = r10.f3798m
            r4 = 0
            r5 = r11
            r9 = r4
            r4 = r3
            r3 = r9
        L2e:
            if (r3 >= r1) goto L7b
            r11 = r5[r3]
            mm.f r6 = uh.a.D(r11)
            if (r6 == 0) goto L79
            java.lang.StringBuilder r6 = new java.lang.StringBuilder
            java.lang.String r7 = "delete lockId = "
            r6.<init>(r7)
            r6.append(r11)
            java.lang.String r7 = " by provider"
            r6.append(r7)
            java.lang.String r6 = r6.toString()
            com.honeyspace.common.log.LogTagBuildersKt.info(r4, r6)
            com.honeyspace.ui.honeypots.tasklist.data.db.TaskLockDB r6 = r4.f7271h
            if (r6 == 0) goto L79
            fe.g r6 = r6.r()
            if (r6 == 0) goto L79
            ee.c r7 = new ee.c
            java.lang.String r8 = ""
            r7.<init>(r11, r8)
            r10.f3792e = r5
            r10.f3793h = r4
            r10.f3794i = r3
            r10.f3795j = r1
            r10.f3796k = r2
            java.lang.Object r11 = r6.f11185h
            f3.d0 r11 = (f3.d0) r11
            fe.f r8 = new fe.f
            r8.<init>(r6, r7, r2)
            java.lang.Object r11 = gi.k.w(r11, r8, r10)
            if (r11 != r0) goto L79
            return r0
        L79:
            int r3 = r3 + r2
            goto L2e
        L7b:
            mm.n r10 = mm.n.f17980a
            return r10
        */
        throw new UnsupportedOperationException("Method not decompiled: be.b.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
