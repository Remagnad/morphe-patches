package y0;

import android.view.View;
import android.view.ViewGroup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.RestrictedSuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends RestrictedSuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ViewGroup f25831e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f25832h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f25833i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f25834j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f25835k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f25836l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f25837m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(ViewGroup viewGroup, Continuation continuation) {
        super(2, continuation);
        this.f25837m = viewGroup;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c1 c1Var = new c1(this.f25837m, continuation);
        c1Var.f25836l = obj;
        return c1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c1) create((cn.l) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0046  */
    /* JADX WARN: Code duplicated, block: B:14:0x0061 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:15:0x0062  */
    /* JADX WARN: Code duplicated, block: B:18:0x006b  */
    /* JADX WARN: Code duplicated, block: B:20:0x0084 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:21:0x0085  */
    /* JADX WARN: Code duplicated, block: B:23:0x008c  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:21:0x0085 -> B:22:0x0087). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x008c -> B:24:0x008e). Please report as a decompilation issue!!! */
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
            int r1 = r9.f25835k
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L36
            if (r1 == r3) goto L25
            if (r1 != r2) goto L1d
            int r1 = r9.f25834j
            int r4 = r9.f25833i
            android.view.ViewGroup r5 = r9.f25831e
            java.lang.Object r6 = r9.f25836l
            cn.l r6 = (cn.l) r6
            uh.a.l0(r10)
            goto L87
        L1d:
            java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
            java.lang.String r10 = "call to 'resume' before 'invoke' with coroutine"
            r9.<init>(r10)
            throw r9
        L25:
            int r1 = r9.f25834j
            int r4 = r9.f25833i
            android.view.View r5 = r9.f25832h
            android.view.ViewGroup r6 = r9.f25831e
            java.lang.Object r7 = r9.f25836l
            cn.l r7 = (cn.l) r7
            uh.a.l0(r10)
            r10 = r7
            goto L67
        L36:
            uh.a.l0(r10)
            java.lang.Object r10 = r9.f25836l
            cn.l r10 = (cn.l) r10
            android.view.ViewGroup r1 = r9.f25837m
            int r4 = r1.getChildCount()
            r5 = 0
        L44:
            if (r5 >= r4) goto L93
            android.view.View r6 = r1.getChildAt(r5)
            java.lang.String r7 = "getChildAt(index)"
            gi.k.l(r6, r7)
            r9.f25836l = r10
            r9.f25831e = r1
            r9.f25832h = r6
            r9.f25833i = r5
            r9.f25834j = r4
            r9.f25835k = r3
            java.lang.Object r7 = r10.a(r6, r9)
            if (r7 != r0) goto L62
            return r0
        L62:
            r8 = r6
            r6 = r1
            r1 = r4
            r4 = r5
            r5 = r8
        L67:
            boolean r7 = r5 instanceof android.view.ViewGroup
            if (r7 == 0) goto L8c
            android.view.ViewGroup r5 = (android.view.ViewGroup) r5
            y0.b1 r5 = k9.a.H(r5)
            r9.f25836l = r10
            r9.f25831e = r6
            r7 = 0
            r9.f25832h = r7
            r9.f25833i = r4
            r9.f25834j = r1
            r9.f25835k = r2
            java.lang.Object r5 = r10.b(r5, r9)
            if (r5 != r0) goto L85
            return r0
        L85:
            r5 = r6
            r6 = r10
        L87:
            r10 = r6
            r8 = r5
            r5 = r1
            r1 = r8
            goto L8e
        L8c:
            r5 = r1
            r1 = r6
        L8e:
            int r4 = r4 + r3
            r8 = r5
            r5 = r4
            r4 = r8
            goto L44
        L93:
            mm.n r9 = mm.n.f17980a
            return r9
        */
        throw new UnsupportedOperationException("Method not decompiled: y0.c1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
