package ab;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f302e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i f303h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f304i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f305j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f306k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f307l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ i f308m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(int i6, i iVar, Continuation continuation) {
        super(2, continuation);
        this.f307l = i6;
        this.f308m = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f307l, this.f308m, continuation);
        bVar.f306k = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:26:0x00c2 A[Catch: all -> 0x0118, TryCatch #0 {all -> 0x0118, blocks: (B:14:0x0048, B:24:0x00bc, B:26:0x00c2, B:31:0x00dc, B:32:0x0103, B:33:0x0107, B:38:0x011a, B:39:0x011e, B:21:0x0076, B:23:0x0089), top: B:56:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:28:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:29:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:30:0x00da A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:31:0x00dc A[Catch: all -> 0x0118, TryCatch #0 {all -> 0x0118, blocks: (B:14:0x0048, B:24:0x00bc, B:26:0x00c2, B:31:0x00dc, B:32:0x0103, B:33:0x0107, B:38:0x011a, B:39:0x011e, B:21:0x0076, B:23:0x0089), top: B:56:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:32:0x0103 A[Catch: all -> 0x0118, TryCatch #0 {all -> 0x0118, blocks: (B:14:0x0048, B:24:0x00bc, B:26:0x00c2, B:31:0x00dc, B:32:0x0103, B:33:0x0107, B:38:0x011a, B:39:0x011e, B:21:0x0076, B:23:0x0089), top: B:56:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:33:0x0107 A[Catch: all -> 0x0118, TryCatch #0 {all -> 0x0118, blocks: (B:14:0x0048, B:24:0x00bc, B:26:0x00c2, B:31:0x00dc, B:32:0x0103, B:33:0x0107, B:38:0x011a, B:39:0x011e, B:21:0x0076, B:23:0x0089), top: B:56:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x0117 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:38:0x011a A[Catch: all -> 0x0118, TryCatch #0 {all -> 0x0118, blocks: (B:14:0x0048, B:24:0x00bc, B:26:0x00c2, B:31:0x00dc, B:32:0x0103, B:33:0x0107, B:38:0x011a, B:39:0x011e, B:21:0x0076, B:23:0x0089), top: B:56:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:39:0x011e A[Catch: all -> 0x0118, TRY_LEAVE, TryCatch #0 {all -> 0x0118, blocks: (B:14:0x0048, B:24:0x00bc, B:26:0x00c2, B:31:0x00dc, B:32:0x0103, B:33:0x0107, B:38:0x011a, B:39:0x011e, B:21:0x0076, B:23:0x0089), top: B:56:0x0016 }] */
    /* JADX WARN: Code duplicated, block: B:41:0x012e A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:31:0x00dc -> B:42:0x012f). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:32:0x0103 -> B:42:0x012f). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:34:0x0115 -> B:42:0x012f). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:38:0x011a -> B:42:0x012f). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:40:0x012c -> B:42:0x012f). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r17) {
        /*
            Method dump skipped, instruction units count: 380
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ab.b.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
