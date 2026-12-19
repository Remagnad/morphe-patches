package lj;

import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f17167e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f17168h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public m f17169i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f17170j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Iterator f17171k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ComponentKey f17172l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public List f17173m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f17174n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ m f17175o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ List f17176p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ String f17177q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(m mVar, List list, String str, Continuation continuation) {
        super(2, continuation);
        this.f17175o = mVar;
        this.f17176p = list;
        this.f17177q = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f17175o, this.f17176p, this.f17177q, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:20:0x009b  */
    /* JADX WARN: Code duplicated, block: B:22:0x00ca A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:23:0x00cb  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x00cb -> B:24:0x00d0). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r22) {
        /*
            Method dump skipped, instruction units count: 238
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: lj.l.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
