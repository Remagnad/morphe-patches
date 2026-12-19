package jf;

import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.x;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f15605e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Map f15606h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public z f15607i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public x f15608j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public List f15609k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public q f15610l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Iterator f15611m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ComponentKey f15612n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f15613o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ q f15614p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ List f15615q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(q qVar, List list, Continuation continuation) {
        super(2, continuation);
        this.f15614p = qVar;
        this.f15615q = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f15614p, this.f15615q, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0084  */
    /* JADX WARN: Code duplicated, block: B:26:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:28:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:31:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:33:0x0103  */
    /* JADX WARN: Code duplicated, block: B:37:0x012a  */
    /* JADX WARN: Code duplicated, block: B:38:0x01e2  */
    /* JADX WARN: Code duplicated, block: B:40:0x0093 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x0123 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:0x007e A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x00c8 -> B:24:0x00cc). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:13:0x007e
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r57) {
        /*
            Method dump skipped, instruction units count: 484
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jf.n.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
