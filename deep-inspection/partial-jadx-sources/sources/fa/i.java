package fa;

import com.honeyspace.sdk.database.field.DisplayType;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f10869e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Map f10870h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public q f10871i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public DisplayType f10872j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Iterator f10873k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10874l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ q f10875m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ List f10876n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ DisplayType f10877o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(q qVar, List list, DisplayType displayType, Continuation continuation) {
        super(2, continuation);
        this.f10875m = qVar;
        this.f10876n = list;
        this.f10877o = displayType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f10875m, this.f10876n, this.f10877o, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0083  */
    /* JADX WARN: Code duplicated, block: B:22:0x009a  */
    /* JADX WARN: Code duplicated, block: B:27:0x00d7 A[Catch: all -> 0x00fb, TryCatch #0 {all -> 0x00fb, blocks: (B:7:0x001b, B:25:0x00c2, B:27:0x00d7, B:29:0x00de), top: B:44:0x001b }] */
    /* JADX WARN: Code duplicated, block: B:28:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:31:0x00f6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:48:0x00c2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x00a0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x0098 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x007d A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x00f4 -> B:32:0x00f7). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r19) {
        /*
            Method dump skipped, instruction units count: 305
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: fa.i.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
