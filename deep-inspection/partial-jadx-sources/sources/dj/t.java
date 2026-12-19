package dj;

import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f9034e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public y f9035h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f9036i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Item f9037j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Map f9038k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f9039l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Item f9040m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f9041n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f9042o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f9043p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ y f9044q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ List f9045r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(y yVar, List list, Continuation continuation) {
        super(2, continuation);
        this.f9044q = yVar;
        this.f9045r = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f9044q, this.f9045r, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:112:0x022a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:51:0x01ad  */
    /* JADX WARN: Code duplicated, block: B:53:0x01b0  */
    /* JADX WARN: Code duplicated, block: B:54:0x01da  */
    /* JADX WARN: Code duplicated, block: B:63:0x0216  */
    /* JADX WARN: Code duplicated, block: B:66:0x0255 A[LOOP:0: B:61:0x0210->B:66:0x0255, LOOP_END] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1, types: [kotlin.coroutines.Continuation] */
    /* JADX WARN: Type inference failed for: r4v17 */
    /* JADX WARN: Type inference failed for: r4v18, types: [kotlin.coroutines.Continuation] */
    /* JADX WARN: Type inference failed for: r4v19 */
    /* JADX WARN: Type inference failed for: r4v2, types: [com.samsung.app.honeyspace.edge.appsedge.data.entity.item.Item, java.util.Iterator, java.util.Map] */
    /* JADX WARN: Type inference failed for: r4v20 */
    /* JADX WARN: Type inference failed for: r4v21 */
    /* JADX WARN: Type inference failed for: r4v22 */
    /* JADX WARN: Type inference failed for: r4v23 */
    /* JADX WARN: Type inference failed for: r4v5 */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:36:0x0129 -> B:37:0x0141). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:44:0x018f -> B:45:0x0196). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:68:0x0264 -> B:69:0x0265). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:98:0x036a -> B:99:0x036e). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r36) {
        /*
            Method dump skipped, instruction units count: 984
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: dj.t.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
