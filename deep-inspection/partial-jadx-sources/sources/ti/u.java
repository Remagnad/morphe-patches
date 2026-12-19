package ti;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23209e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f23210h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public mm.f f23211i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23212j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23213k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ List f23214l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ w f23215m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ int f23216n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(List list, w wVar, int i6, Continuation continuation) {
        super(1, continuation);
        this.f23214l = list;
        this.f23215m = wVar;
        this.f23216n = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Continuation continuation) {
        return new u(this.f23214l, this.f23215m, this.f23216n, continuation);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        return ((u) create((Continuation) obj)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0045  */
    /* JADX WARN: Code duplicated, block: B:15:0x0067 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:16:0x0068  */
    /* JADX WARN: Code duplicated, block: B:19:0x0071  */
    /* JADX WARN: Code duplicated, block: B:20:0x0074  */
    /* JADX WARN: Code duplicated, block: B:22:0x0095 A[RETURN] */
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
            int r1 = r9.f23213k
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L32
            if (r1 == r3) goto L23
            if (r1 != r2) goto L1b
            int r1 = r9.f23212j
            java.util.Iterator r4 = r9.f23210h
            ti.w r5 = r9.f23209e
            uh.a.l0(r10)
            r10 = r4
            r4 = r1
            r1 = r5
            goto L3f
        L1b:
            java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
            java.lang.String r10 = "call to 'resume' before 'invoke' with coroutine"
            r9.<init>(r10)
            throw r9
        L23:
            int r1 = r9.f23212j
            mm.f r4 = r9.f23211i
            java.util.Iterator r5 = r9.f23210h
            ti.w r6 = r9.f23209e
            uh.a.l0(r10)
            r8 = r6
            r6 = r1
            r1 = r8
            goto L6d
        L32:
            uh.a.l0(r10)
            java.util.List r10 = r9.f23214l
            java.util.Iterator r10 = r10.iterator()
            ti.w r1 = r9.f23215m
            int r4 = r9.f23216n
        L3f:
            boolean r5 = r10.hasNext()
            if (r5 == 0) goto L96
            java.lang.Object r5 = r10.next()
            mm.f r5 = (mm.f) r5
            ui.b r6 = r1.f23222e
            java.lang.Object r7 = r5.f17966e
            java.lang.Number r7 = (java.lang.Number) r7
            int r7 = r7.intValue()
            r9.f23209e = r1
            r9.f23210h = r10
            r9.f23211i = r5
            r9.f23212j = r4
            r9.f23213k = r3
            ui.h r6 = (ui.h) r6
            java.lang.Object r6 = r6.f(r7, r4, r9)
            if (r6 != r0) goto L68
            return r0
        L68:
            r8 = r5
            r5 = r10
            r10 = r6
            r6 = r4
            r4 = r8
        L6d:
            ui.i r10 = (ui.i) r10
            if (r10 != 0) goto L74
        L71:
            r10 = r5
            r4 = r6
            goto L3f
        L74:
            java.lang.Object r4 = r4.f17967h
            java.lang.Number r4 = (java.lang.Number) r4
            int r4 = r4.intValue()
            r10.f24126d = r4
            r10.f24124b = r6
            ui.b r4 = r1.f23222e
            r9.f23209e = r1
            r9.f23210h = r5
            r7 = 0
            r9.f23211i = r7
            r9.f23212j = r6
            r9.f23213k = r2
            ui.h r4 = (ui.h) r4
            java.lang.Object r10 = r4.h(r10, r9)
            if (r10 != r0) goto L71
            return r0
        L96:
            mm.n r9 = mm.n.f17980a
            return r9
        */
        throw new UnsupportedOperationException("Method not decompiled: ti.u.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
