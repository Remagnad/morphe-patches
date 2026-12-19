package jf;

import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f15560e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f15561h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public q f15562i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f15563j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ComponentKey f15564k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f15565l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public PostPositionFrontHomeData f15566m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f15567n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ DisplayType f15568o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ q f15569p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(DisplayType displayType, q qVar, Continuation continuation) {
        super(2, continuation);
        this.f15568o = displayType;
        this.f15569p = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f15568o, this.f15569p, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x006a  */
    /* JADX WARN: Code duplicated, block: B:25:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:41:0x0170 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:42:0x00cc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:0x00a8 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x0078 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x0084 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x009d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:55:0x0064 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x0064 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x0064 A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:22:0x009d -> B:23:0x00a8). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:35:0x0135 -> B:36:0x013d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:53:0x009d
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r22) {
        /*
            Method dump skipped, instruction units count: 377
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jf.i.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
