package ce;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f4578e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f4579h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public FlowCollector f4580i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f4581j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f4582k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f4583l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ List f4584m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ j f4585n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ boolean f4586o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(List list, j jVar, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f4584m = list;
        this.f4585n = jVar;
        this.f4586o = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f4584m, this.f4585n, this.f4586o, continuation);
        iVar.f4583l = obj;
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0050  */
    /* JADX WARN: Code duplicated, block: B:15:0x0068 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:16:0x0069  */
    /* JADX WARN: Code duplicated, block: B:19:0x007d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:20:0x007e  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x007e -> B:11:0x004a). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r11) {
        /*
            r10 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r10.f4582k
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L38
            if (r1 == r3) goto L24
            if (r1 != r2) goto L1c
            boolean r1 = r10.f4581j
            java.util.Iterator r4 = r10.f4579h
            ce.j r5 = r10.f4578e
            java.lang.Object r6 = r10.f4583l
            kotlinx.coroutines.flow.FlowCollector r6 = (kotlinx.coroutines.flow.FlowCollector) r6
            uh.a.l0(r11)
            goto L4a
        L1c:
            java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
            java.lang.String r11 = "call to 'resume' before 'invoke' with coroutine"
            r10.<init>(r11)
            throw r10
        L24:
            boolean r1 = r10.f4581j
            kotlinx.coroutines.flow.FlowCollector r4 = r10.f4580i
            java.util.Iterator r5 = r10.f4579h
            ce.j r6 = r10.f4578e
            java.lang.Object r7 = r10.f4583l
            kotlinx.coroutines.flow.FlowCollector r7 = (kotlinx.coroutines.flow.FlowCollector) r7
            uh.a.l0(r11)
            r9 = r6
            r6 = r4
            r4 = r5
            r5 = r9
            goto L6a
        L38:
            uh.a.l0(r11)
            java.lang.Object r11 = r10.f4583l
            r6 = r11
            kotlinx.coroutines.flow.FlowCollector r6 = (kotlinx.coroutines.flow.FlowCollector) r6
            java.util.List r11 = r10.f4584m
            java.util.Iterator r4 = r11.iterator()
            ce.j r5 = r10.f4585n
            boolean r1 = r10.f4586o
        L4a:
            boolean r11 = r4.hasNext()
            if (r11 == 0) goto L80
            java.lang.Object r11 = r4.next()
            com.android.systemui.shared.recents.model.Task r11 = (com.android.systemui.shared.recents.model.Task) r11
            r10.f4583l = r6
            r10.f4578e = r5
            r10.f4579h = r4
            r10.f4580i = r6
            r10.f4581j = r1
            r10.f4582k = r3
            java.lang.Object r11 = ce.j.b(r5, r11, r1, r10)
            if (r11 != r0) goto L69
            return r0
        L69:
            r7 = r6
        L6a:
            r10.f4583l = r7
            r10.f4578e = r5
            r10.f4579h = r4
            r8 = 0
            r10.f4580i = r8
            r10.f4581j = r1
            r10.f4582k = r2
            java.lang.Object r11 = r6.emit(r11, r10)
            if (r11 != r0) goto L7e
            return r0
        L7e:
            r6 = r7
            goto L4a
        L80:
            mm.n r10 = mm.n.f17980a
            return r10
        */
        throw new UnsupportedOperationException("Method not decompiled: ce.i.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
