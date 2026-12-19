package ti;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23145e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f23146h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f23147i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23148j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23149k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ w f23150l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ int f23151m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(w wVar, int i6, Continuation continuation) {
        super(1, continuation);
        this.f23150l = wVar;
        this.f23151m = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new j(this.f23150l, this.f23151m, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((j) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:46:0x0109  */
    /* JADX WARN: Code duplicated, block: B:48:0x0111  */
    /* JADX WARN: Code duplicated, block: B:50:0x0128 A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:49:0x0126 -> B:7:0x0023). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r10) {
        /*
            Method dump skipped, instruction units count: 324
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ti.j.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
