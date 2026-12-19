package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public um.e f11512e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11513h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ w8.h0 f11514i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(w8.h0 h0Var, Continuation continuation) {
        super(2, continuation);
        this.f11514i = h0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f11514i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x004f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:20:0x005b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:23:0x0068  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:19:0x0059 -> B:21:0x005c). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:17:0x004f
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r6) {
        /*
            r5 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r5.f11513h
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L20
            if (r1 == r3) goto L1a
            if (r1 != r2) goto L12
            uh.a.l0(r6)
            goto L5c
        L12:
            java.lang.IllegalStateException r5 = new java.lang.IllegalStateException
            java.lang.String r6 = "call to 'resume' before 'invoke' with coroutine"
            r5.<init>(r6)
            throw r5
        L1a:
            um.e r1 = r5.f11512e
            uh.a.l0(r6)
            goto L50
        L20:
            uh.a.l0(r6)
            w8.h0 r6 = r5.f11514i
            java.lang.Object r6 = r6.f24863d
            java.util.concurrent.atomic.AtomicInteger r6 = (java.util.concurrent.atomic.AtomicInteger) r6
            int r6 = r6.get()
            if (r6 <= 0) goto L31
            r6 = r3
            goto L32
        L31:
            r6 = 0
        L32:
            if (r6 == 0) goto L6b
        L34:
            w8.h0 r6 = r5.f11514i
            java.lang.Object r1 = r6.f24860a
            kotlinx.coroutines.CoroutineScope r1 = (kotlinx.coroutines.CoroutineScope) r1
            kotlinx.coroutines.CoroutineScopeKt.ensureActive(r1)
            java.lang.Object r1 = r6.f24861b
            um.e r1 = (um.e) r1
            java.lang.Object r6 = r6.f24862c
            kotlinx.coroutines.channels.Channel r6 = (kotlinx.coroutines.channels.Channel) r6
            r5.f11512e = r1
            r5.f11513h = r3
            java.lang.Object r6 = r6.receive(r5)
            if (r6 != r0) goto L50
            return r0
        L50:
            r4 = 0
            r5.f11512e = r4
            r5.f11513h = r2
            java.lang.Object r6 = r1.invoke(r6, r5)
            if (r6 != r0) goto L5c
            return r0
        L5c:
            w8.h0 r6 = r5.f11514i
            java.lang.Object r6 = r6.f24863d
            java.util.concurrent.atomic.AtomicInteger r6 = (java.util.concurrent.atomic.AtomicInteger) r6
            int r6 = r6.decrementAndGet()
            if (r6 != 0) goto L34
            mm.n r5 = mm.n.f17980a
            return r5
        L6b:
            java.lang.IllegalStateException r5 = new java.lang.IllegalStateException
            java.lang.String r6 = "Check failed."
            java.lang.String r6 = r6.toString()
            r5.<init>(r6)
            throw r5
        */
        throw new UnsupportedOperationException("Method not decompiled: g1.m.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
