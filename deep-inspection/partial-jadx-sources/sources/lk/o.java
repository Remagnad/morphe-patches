package lk;

import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CopyOnWriteArrayList f17247e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public t f17248h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f17249i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f17250j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17251k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ List f17252l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ t f17253m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(t tVar, List list, Continuation continuation) {
        super(2, continuation);
        this.f17252l = list;
        this.f17253m = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f17253m, this.f17252l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0035  */
    /* JADX WARN: Code duplicated, block: B:14:0x004d  */
    /* JADX WARN: Code duplicated, block: B:18:0x0069 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:19:0x006a  */
    /* JADX WARN: Code duplicated, block: B:27:0x007f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:28:0x007c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:29:0x0059 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:31:? A[LOOP:0: B:12:0x0047->B:31:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:11:0x0035 -> B:12:0x0047). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:19:0x006a -> B:20:0x006d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:29:0x0059
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r9) {
        /*
            r8 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r8.f17251k
            r2 = 1
            if (r1 == 0) goto L1f
            if (r1 != r2) goto L17
            java.util.Iterator r1 = r8.f17250j
            java.util.Iterator r3 = r8.f17249i
            lk.t r4 = r8.f17248h
            java.util.concurrent.CopyOnWriteArrayList r5 = r8.f17247e
            uh.a.l0(r9)
            goto L6d
        L17:
            java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
            java.lang.String r9 = "call to 'resume' before 'invoke' with coroutine"
            r8.<init>(r9)
            throw r8
        L1f:
            uh.a.l0(r9)
            java.util.concurrent.CopyOnWriteArrayList r9 = new java.util.concurrent.CopyOnWriteArrayList
            r9.<init>()
            java.util.List r1 = r8.f17252l
            java.util.Iterator r1 = r1.iterator()
            lk.t r3 = r8.f17253m
        L2f:
            boolean r4 = r1.hasNext()
            if (r4 == 0) goto L7f
            java.lang.Object r4 = r1.next()
            com.honeyspace.ui.common.util.GroupTask r4 = (com.honeyspace.ui.common.util.GroupTask) r4
            java.util.List r4 = r4.getTasks()
            java.util.Iterator r4 = r4.iterator()
            r7 = r3
            r3 = r1
            r1 = r4
            r4 = r7
        L47:
            boolean r5 = r1.hasNext()
            if (r5 == 0) goto L7c
            java.lang.Object r5 = r1.next()
            com.android.systemui.shared.recents.model.Task r5 = (com.android.systemui.shared.recents.model.Task) r5
            com.android.systemui.shared.recents.model.Task$TaskKey r6 = r5.key
            boolean r6 = r6.originallySupportedSplitScreen
            if (r6 == 0) goto L47
            r8.f17247e = r9
            r8.f17248h = r4
            r8.f17249i = r3
            r8.f17250j = r1
            r8.f17251k = r2
            java.lang.Object r5 = lk.t.e(r4, r5, r8)
            if (r5 != r0) goto L6a
            return r0
        L6a:
            r7 = r5
            r5 = r9
            r9 = r7
        L6d:
            com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem r9 = (com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem) r9
            if (r9 == 0) goto L7a
            boolean r6 = r9.isValid()
            if (r6 == 0) goto L7a
            r5.add(r9)
        L7a:
            r9 = r5
            goto L47
        L7c:
            r1 = r3
            r3 = r4
            goto L2f
        L7f:
            return r9
        */
        throw new UnsupportedOperationException("Method not decompiled: lk.o.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
