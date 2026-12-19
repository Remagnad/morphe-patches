package lk;

import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CopyOnWriteArrayList f17234e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public t f17235h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f17236i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ComponentKey f17237j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17238k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ t f17239l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(t tVar, Continuation continuation) {
        super(2, continuation);
        this.f17239l = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f17239l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0049  */
    /* JADX WARN: Code duplicated, block: B:13:0x0068  */
    /* JADX WARN: Code duplicated, block: B:16:0x006f  */
    /* JADX WARN: Code duplicated, block: B:19:0x009e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:20:0x009f  */
    /* JADX WARN: Code duplicated, block: B:23:0x00bb  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x009f -> B:21:0x00a0). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r21) {
        /*
            r20 = this;
            r0 = r20
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.f17238k
            r3 = 1
            if (r2 == 0) goto L26
            if (r2 != r3) goto L1e
            com.honeyspace.sdk.source.entity.ComponentKey r2 = r0.f17237j
            java.util.Iterator r4 = r0.f17236i
            lk.t r5 = r0.f17235h
            java.util.concurrent.CopyOnWriteArrayList r6 = r0.f17234e
            uh.a.l0(r21)
            r9 = r2
            r2 = r6
            r6 = r21
            goto La0
        L1e:
            java.lang.IllegalStateException r0 = new java.lang.IllegalStateException
            java.lang.String r1 = "call to 'resume' before 'invoke' with coroutine"
            r0.<init>(r1)
            throw r0
        L26:
            uh.a.l0(r21)
            java.util.concurrent.CopyOnWriteArrayList r2 = new java.util.concurrent.CopyOnWriteArrayList
            r2.<init>()
            lk.t r4 = r0.f17239l
            mk.a r5 = lk.t.b(r4)
            mk.b r5 = (mk.b) r5
            java.util.ArrayList r5 = r5.a()
            java.util.Iterator r5 = r5.iterator()
            r19 = r5
            r5 = r4
            r4 = r19
        L43:
            boolean r6 = r4.hasNext()
            if (r6 == 0) goto Lbf
            java.lang.Object r6 = r4.next()
            mk.c r6 = (mk.c) r6
            com.honeyspace.sdk.source.entity.ComponentKey r15 = new com.honeyspace.sdk.source.entity.ComponentKey
            android.content.Context r7 = lk.t.c(r5)
            android.content.pm.PackageManager r7 = r7.getPackageManager()
            java.lang.String r8 = "context.packageManager"
            gi.k.l(r7, r8)
            java.lang.String r8 = r6.a()
            android.content.ComponentName r7 = tm.a.z(r7, r8)
            if (r7 == 0) goto L6f
            java.lang.String r7 = r7.flattenToShortString()
            if (r7 == 0) goto L6f
            goto L71
        L6f:
            java.lang.String r7 = ""
        L71:
            int r6 = r6.b()
            android.os.UserHandle r6 = android.os.UserHandle.semOf(r6)
            java.lang.String r8 = "semOf(it.userId)"
            gi.k.l(r6, r8)
            r15.<init>(r7, r6)
            com.honeyspace.ui.common.model.AppItemCreator r6 = lk.t.a(r5)
            r7 = -1
            r8 = 0
            r10 = 0
            r11 = 0
            r13 = 24
            r14 = 0
            r0.f17234e = r2
            r0.f17235h = r5
            r0.f17236i = r4
            r0.f17237j = r15
            r0.f17238k = r3
            r9 = r15
            r12 = r0
            java.lang.Object r6 = com.honeyspace.ui.common.model.AppItemCreator.create$default(r6, r7, r8, r9, r10, r11, r12, r13, r14)
            if (r6 != r1) goto L9f
            return r1
        L9f:
            r9 = r15
        La0:
            r8 = r6
            com.honeyspace.sdk.source.entity.IconItem r8 = (com.honeyspace.sdk.source.entity.IconItem) r8
            r10 = 0
            r11 = 0
            r12 = 0
            r13 = 0
            r14 = 0
            r17 = 508(0x1fc, float:7.12E-43)
            r18 = 0
            com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem r6 = new com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem
            r15 = 0
            r16 = 0
            r7 = r6
            r7.<init>(r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18)
            boolean r7 = r6.isValid()
            if (r7 == 0) goto L43
            r2.add(r6)
            goto L43
        Lbf:
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: lk.m.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
