package we;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object[] f25004e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c f25005h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f25006i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f25007j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f25008k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f25009l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ c f25010m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(c cVar, Continuation continuation) {
        super(2, continuation);
        this.f25010m = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f25010m, continuation);
        aVar.f25009l = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x006a A[Catch: RemoteException -> 0x00af, TryCatch #0 {RemoteException -> 0x00af, blocks: (B:7:0x0013, B:12:0x002c, B:28:0x0095, B:23:0x006a, B:25:0x0076, B:29:0x0097, B:15:0x0034, B:21:0x0051, B:18:0x0040), top: B:36:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:25:0x0076 A[Catch: RemoteException -> 0x00af, TryCatch #0 {RemoteException -> 0x00af, blocks: (B:7:0x0013, B:12:0x002c, B:28:0x0095, B:23:0x006a, B:25:0x0076, B:29:0x0097, B:15:0x0034, B:21:0x0051, B:18:0x0040), top: B:36:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:27:0x0094 A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x0074 -> B:28:0x0095). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:26:0x0092 -> B:28:0x0095). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r13) {
        /*
            r12 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r12.f25008k
            r2 = 2
            r3 = 3
            r4 = 1
            r5 = 0
            r6 = 0
            if (r1 == 0) goto L38
            if (r1 == r4) goto L30
            if (r1 == r2) goto L20
            if (r1 != r3) goto L18
            uh.a.l0(r13)     // Catch: android.os.RemoteException -> Laf
            goto Lac
        L18:
            java.lang.IllegalStateException r12 = new java.lang.IllegalStateException
            java.lang.String r13 = "call to 'resume' before 'invoke' with coroutine"
            r12.<init>(r13)
            throw r12
        L20:
            int r1 = r12.f25007j
            int r5 = r12.f25006i
            we.c r7 = r12.f25005h
            java.lang.Object[] r8 = r12.f25004e
            java.lang.Object r9 = r12.f25009l
            kotlinx.coroutines.flow.FlowCollector r9 = (kotlinx.coroutines.flow.FlowCollector) r9
            uh.a.l0(r13)     // Catch: android.os.RemoteException -> Laf
            goto L95
        L30:
            java.lang.Object r1 = r12.f25009l
            kotlinx.coroutines.flow.FlowCollector r1 = (kotlinx.coroutines.flow.FlowCollector) r1
            uh.a.l0(r13)     // Catch: android.os.RemoteException -> Laf
            goto L51
        L38:
            uh.a.l0(r13)
            java.lang.Object r13 = r12.f25009l
            r1 = r13
            kotlinx.coroutines.flow.FlowCollector r1 = (kotlinx.coroutines.flow.FlowCollector) r1
            com.honeyspace.ui.common.Outcome$Companion r13 = com.honeyspace.ui.common.Outcome.Companion     // Catch: android.os.RemoteException -> Laf
            com.honeyspace.ui.common.Outcome r13 = com.honeyspace.ui.common.Outcome.Companion.start$default(r13, r5, r5, r3, r6)     // Catch: android.os.RemoteException -> Laf
            r12.f25009l = r1     // Catch: android.os.RemoteException -> Laf
            r12.f25008k = r4     // Catch: android.os.RemoteException -> Laf
            java.lang.Object r13 = r1.emit(r13, r12)     // Catch: android.os.RemoteException -> Laf
            if (r13 != r0) goto L51
            return r0
        L51:
            com.android.systemui.shared.system.ActivityManagerWrapper r13 = com.android.systemui.shared.system.ActivityManagerWrapper.getInstance()     // Catch: android.os.RemoteException -> Laf
            r7 = 2147483647(0x7fffffff, float:NaN)
            r8 = -1
            android.app.ActivityManager$RunningTaskInfo[] r13 = r13.getRunningTasks(r7, r5, r8)     // Catch: android.os.RemoteException -> Laf
            java.lang.String r7 = "getInstance().getRunning…LID_DISPLAY\n            )"
            gi.k.l(r13, r7)     // Catch: android.os.RemoteException -> Laf
            we.c r7 = r12.f25010m     // Catch: android.os.RemoteException -> Laf
            int r8 = r13.length     // Catch: android.os.RemoteException -> Laf
            r9 = r1
            r1 = r8
            r8 = r13
        L68:
            if (r5 >= r1) goto L97
            r13 = r8[r5]     // Catch: android.os.RemoteException -> Laf
            android.app.ActivityManager$RunningTaskInfo r13 = (android.app.ActivityManager.RunningTaskInfo) r13     // Catch: android.os.RemoteException -> Laf
            android.content.Intent r10 = r13.baseIntent     // Catch: android.os.RemoteException -> Laf
            android.content.ComponentName r10 = r10.getComponent()     // Catch: android.os.RemoteException -> Laf
            if (r10 == 0) goto L95
            com.honeyspace.ui.common.Outcome$Companion r10 = com.honeyspace.ui.common.Outcome.Companion     // Catch: android.os.RemoteException -> Laf
            java.util.Set r11 = we.c.f25014j     // Catch: android.os.RemoteException -> Laf
            ye.a r13 = r7.b(r13)     // Catch: android.os.RemoteException -> Laf
            com.honeyspace.ui.common.Outcome r13 = r10.loading(r13)     // Catch: android.os.RemoteException -> Laf
            r12.f25009l = r9     // Catch: android.os.RemoteException -> Laf
            r12.f25004e = r8     // Catch: android.os.RemoteException -> Laf
            r12.f25005h = r7     // Catch: android.os.RemoteException -> Laf
            r12.f25006i = r5     // Catch: android.os.RemoteException -> Laf
            r12.f25007j = r1     // Catch: android.os.RemoteException -> Laf
            r12.f25008k = r2     // Catch: android.os.RemoteException -> Laf
            java.lang.Object r13 = r9.emit(r13, r12)     // Catch: android.os.RemoteException -> Laf
            if (r13 != r0) goto L95
            return r0
        L95:
            int r5 = r5 + r4
            goto L68
        L97:
            com.honeyspace.ui.common.Outcome$Companion r13 = com.honeyspace.ui.common.Outcome.Companion     // Catch: android.os.RemoteException -> Laf
            com.honeyspace.ui.common.Outcome r13 = r13.success(r6)     // Catch: android.os.RemoteException -> Laf
            r12.f25009l = r6     // Catch: android.os.RemoteException -> Laf
            r12.f25004e = r6     // Catch: android.os.RemoteException -> Laf
            r12.f25005h = r6     // Catch: android.os.RemoteException -> Laf
            r12.f25008k = r3     // Catch: android.os.RemoteException -> Laf
            java.lang.Object r12 = r9.emit(r13, r12)     // Catch: android.os.RemoteException -> Laf
            if (r12 != r0) goto Lac
            return r0
        Lac:
            mm.n r12 = mm.n.f17980a
            return r12
        Laf:
            java.lang.IllegalStateException r12 = new java.lang.IllegalStateException
            java.lang.String r13 = "Failed to get current tasks"
            java.lang.String r13 = r13.toString()
            r12.<init>(r13)
            throw r12
        */
        throw new UnsupportedOperationException("Method not decompiled: we.a.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
