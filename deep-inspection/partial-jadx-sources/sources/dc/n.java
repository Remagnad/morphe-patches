package dc;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object[] f8727e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public r f8728h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f8729i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f8730j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f8731k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f8732l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ r f8733m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(r rVar, Continuation continuation) {
        super(2, continuation);
        this.f8733m = rVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n nVar = new n(this.f8733m, continuation);
        nVar.f8732l = obj;
        return nVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x007a A[Catch: RemoteException -> 0x003d, TRY_ENTER, TryCatch #0 {RemoteException -> 0x003d, blocks: (B:15:0x0038, B:36:0x00af, B:29:0x007a, B:31:0x0086, B:33:0x0092, B:37:0x00b1), top: B:47:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:31:0x0086 A[Catch: RemoteException -> 0x003d, TryCatch #0 {RemoteException -> 0x003d, blocks: (B:15:0x0038, B:36:0x00af, B:29:0x007a, B:31:0x0086, B:33:0x0092, B:37:0x00b1), top: B:47:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:33:0x0092 A[Catch: RemoteException -> 0x003d, TryCatch #0 {RemoteException -> 0x003d, blocks: (B:15:0x0038, B:36:0x00af, B:29:0x007a, B:31:0x0086, B:33:0x0092, B:37:0x00b1), top: B:47:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x00ae A[RETURN] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0 */
    /* JADX WARN: Type inference failed for: r10v1, types: [kotlinx.coroutines.flow.FlowCollector] */
    /* JADX WARN: Type inference failed for: r10v10 */
    /* JADX WARN: Type inference failed for: r10v11 */
    /* JADX WARN: Type inference failed for: r10v12 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r10v4, types: [java.lang.Object, kotlinx.coroutines.flow.FlowCollector] */
    /* JADX WARN: Type inference failed for: r10v5 */
    /* JADX WARN: Type inference failed for: r10v7, types: [kotlinx.coroutines.flow.FlowCollector] */
    /* JADX WARN: Type inference failed for: r10v8 */
    /* JADX WARN: Type inference failed for: r10v9 */
    /* JADX WARN: Type inference failed for: r1v0, types: [int] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x0084 -> B:36:0x00af). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:32:0x0090 -> B:36:0x00af). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:34:0x00ac -> B:36:0x00af). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r14) {
        /*
            Method dump skipped, instruction units count: 231
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: dc.n.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
