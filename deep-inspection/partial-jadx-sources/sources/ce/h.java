package ce;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f4571e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f4572h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public FlowCollector f4573i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f4574j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f4575k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ List f4576l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ j f4577m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(List list, j jVar, Continuation continuation) {
        super(2, continuation);
        this.f4576l = list;
        this.f4577m = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f4576l, this.f4577m, continuation);
        hVar.f4575k = obj;
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x004a  */
    /* JADX WARN: Code duplicated, block: B:15:0x0067 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:16:0x0068  */
    /* JADX WARN: Code duplicated, block: B:19:0x007a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:20:0x007b  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x007b -> B:11:0x0044). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r10) {
        /*
            r9 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r9.f4574j
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L34
            if (r1 == r3) goto L22
            if (r1 != r2) goto L1a
            java.util.Iterator r1 = r9.f4572h
            ce.j r4 = r9.f4571e
            java.lang.Object r5 = r9.f4575k
            kotlinx.coroutines.flow.FlowCollector r5 = (kotlinx.coroutines.flow.FlowCollector) r5
            uh.a.l0(r10)
            goto L44
        L1a:
            java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
            java.lang.String r10 = "call to 'resume' before 'invoke' with coroutine"
            r9.<init>(r10)
            throw r9
        L22:
            kotlinx.coroutines.flow.FlowCollector r1 = r9.f4573i
            java.util.Iterator r4 = r9.f4572h
            ce.j r5 = r9.f4571e
            java.lang.Object r6 = r9.f4575k
            kotlinx.coroutines.flow.FlowCollector r6 = (kotlinx.coroutines.flow.FlowCollector) r6
            uh.a.l0(r10)
            r8 = r5
            r5 = r1
            r1 = r4
            r4 = r8
            goto L69
        L34:
            uh.a.l0(r10)
            java.lang.Object r10 = r9.f4575k
            r5 = r10
            kotlinx.coroutines.flow.FlowCollector r5 = (kotlinx.coroutines.flow.FlowCollector) r5
            java.util.List r10 = r9.f4576l
            java.util.Iterator r1 = r10.iterator()
            ce.j r4 = r9.f4577m
        L44:
            boolean r10 = r1.hasNext()
            if (r10 == 0) goto L7d
            java.lang.Object r10 = r1.next()
            com.android.systemui.shared.recents.model.Task r10 = (com.android.systemui.shared.recents.model.Task) r10
            com.android.systemui.shared.recents.model.Task$TaskKey r10 = r10.key
            java.lang.String r6 = "it.key"
            gi.k.l(r10, r6)
            r9.f4575k = r5
            r9.f4571e = r4
            r9.f4572h = r1
            r9.f4573i = r5
            r9.f4574j = r3
            java.lang.Object r10 = ce.j.a(r4, r10, r9)
            if (r10 != r0) goto L68
            return r0
        L68:
            r6 = r5
        L69:
            r9.f4575k = r6
            r9.f4571e = r4
            r9.f4572h = r1
            r7 = 0
            r9.f4573i = r7
            r9.f4574j = r2
            java.lang.Object r10 = r5.emit(r10, r9)
            if (r10 != r0) goto L7b
            return r0
        L7b:
            r5 = r6
            goto L44
        L7d:
            mm.n r9 = mm.n.f17980a
            return r9
        */
        throw new UnsupportedOperationException("Method not decompiled: ce.h.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
