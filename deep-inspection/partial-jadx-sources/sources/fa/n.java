package fa;

import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f10911e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public z f10912h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public q f10913i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f10914j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ComponentKey f10915k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10916l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f10917m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f10918n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ q f10919o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ List f10920p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ int f10921q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(q qVar, List list, int i6, Continuation continuation) {
        super(2, continuation);
        this.f10919o = qVar;
        this.f10920p = list;
        this.f10921q = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f10919o, this.f10920p, this.f10921q, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:51:0x0133 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:52:0x0134  */
    /* JADX WARN: Code duplicated, block: B:55:0x0158  */
    /* JADX WARN: Code duplicated, block: B:56:0x015b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:57:0x015d  */
    /* JADX WARN: Code duplicated, block: B:58:0x015f  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:52:0x0134 -> B:53:0x013a). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r24) {
        /*
            Method dump skipped, instruction units count: 375
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: fa.n.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
