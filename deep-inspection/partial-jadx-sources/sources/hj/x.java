package hj;

import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeScrollView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13813e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f13814h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f13815i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public AppsEdgeScrollView f13816j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13817k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f13818l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeScrollView f13819m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ int f13820n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(int i6, AppsEdgeScrollView appsEdgeScrollView, int i10, Continuation continuation) {
        super(2, continuation);
        this.f13818l = i6;
        this.f13819m = appsEdgeScrollView;
        this.f13820n = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x(this.f13818l, this.f13819m, this.f13820n, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:10:0x002e  */
    /* JADX WARN: Code duplicated, block: B:12:0x0040 A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:11:0x003e -> B:13:0x0041). Please report as a decompilation issue!!! */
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
            int r1 = r9.f13817k
            r2 = 0
            r3 = 1
            if (r1 == 0) goto L20
            if (r1 != r3) goto L18
            int r1 = r9.f13815i
            int r4 = r9.f13814h
            int r5 = r9.f13813e
            com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeScrollView r6 = r9.f13816j
            uh.a.l0(r10)
            goto L41
        L18:
            java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
            java.lang.String r10 = "call to 'resume' before 'invoke' with coroutine"
            r9.<init>(r10)
            throw r9
        L20:
            uh.a.l0(r10)
            int r10 = r9.f13818l
            com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeScrollView r1 = r9.f13819m
            int r4 = r9.f13820n
            r5 = r10
            r6 = r1
            r1 = r2
        L2c:
            if (r1 >= r5) goto L48
            r9.f13816j = r6
            r9.f13813e = r5
            r9.f13814h = r4
            r9.f13815i = r1
            r9.f13817k = r3
            r7 = 10
            java.lang.Object r10 = kotlinx.coroutines.DelayKt.delay(r7, r9)
            if (r10 != r0) goto L41
            return r0
        L41:
            r10 = 50
            r6.x(r2, r4, r10)
            int r1 = r1 + r3
            goto L2c
        L48:
            mm.n r9 = mm.n.f17980a
            return r9
        */
        throw new UnsupportedOperationException("Method not decompiled: hj.x.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
