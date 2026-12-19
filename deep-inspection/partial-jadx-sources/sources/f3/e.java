package f3;

import java.util.concurrent.Callable;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.channels.Channel;
import kotlinx.coroutines.channels.ChannelIterator;

/* JADX INFO: loaded from: classes.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ChannelIterator f10182e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10183h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ d0 f10184i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ f f10185j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Channel f10186k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Callable f10187l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ Channel f10188m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(d0 d0Var, f fVar, Channel channel, Callable callable, Channel channel2, Continuation continuation) {
        super(2, continuation);
        this.f10184i = d0Var;
        this.f10185j = fVar;
        this.f10186k = channel;
        this.f10187l = callable;
        this.f10188m = channel2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f10184i, this.f10185j, this.f10186k, this.f10187l, this.f10188m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x003f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:19:0x0040  */
    /* JADX WARN: Code duplicated, block: B:22:0x004b A[Catch: all -> 0x006d, TRY_LEAVE, TryCatch #0 {all -> 0x006d, blocks: (B:7:0x0010, B:16:0x0035, B:20:0x0043, B:22:0x004b, B:12:0x001f, B:15:0x002f), top: B:30:0x0008 }] */
    /* JADX WARN: Code duplicated, block: B:24:0x0060 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:25:0x0061  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x005e -> B:8:0x0013). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r7) {
        /*
            r6 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r6.f10183h
            r2 = 2
            r3 = 1
            if (r1 == 0) goto L23
            if (r1 == r3) goto L1d
            if (r1 != r2) goto L15
            kotlinx.coroutines.channels.ChannelIterator r1 = r6.f10182e
            uh.a.l0(r7)     // Catch: java.lang.Throwable -> L6d
        L13:
            r7 = r1
            goto L35
        L15:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r7 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r7)
            throw r6
        L1d:
            kotlinx.coroutines.channels.ChannelIterator r1 = r6.f10182e
            uh.a.l0(r7)     // Catch: java.lang.Throwable -> L6d
            goto L43
        L23:
            uh.a.l0(r7)
            f3.d0 r7 = r6.f10184i
            f3.u r7 = r7.f10174e
            f3.f r1 = r6.f10185j
            r7.a(r1)
            kotlinx.coroutines.channels.Channel r7 = r6.f10186k     // Catch: java.lang.Throwable -> L6d
            kotlinx.coroutines.channels.ChannelIterator r7 = r7.iterator()     // Catch: java.lang.Throwable -> L6d
        L35:
            r6.f10182e = r7     // Catch: java.lang.Throwable -> L6d
            r6.f10183h = r3     // Catch: java.lang.Throwable -> L6d
            java.lang.Object r1 = r7.hasNext(r6)     // Catch: java.lang.Throwable -> L6d
            if (r1 != r0) goto L40
            return r0
        L40:
            r5 = r1
            r1 = r7
            r7 = r5
        L43:
            java.lang.Boolean r7 = (java.lang.Boolean) r7     // Catch: java.lang.Throwable -> L6d
            boolean r7 = r7.booleanValue()     // Catch: java.lang.Throwable -> L6d
            if (r7 == 0) goto L61
            r1.next()     // Catch: java.lang.Throwable -> L6d
            java.util.concurrent.Callable r7 = r6.f10187l     // Catch: java.lang.Throwable -> L6d
            java.lang.Object r7 = r7.call()     // Catch: java.lang.Throwable -> L6d
            kotlinx.coroutines.channels.Channel r4 = r6.f10188m     // Catch: java.lang.Throwable -> L6d
            r6.f10182e = r1     // Catch: java.lang.Throwable -> L6d
            r6.f10183h = r2     // Catch: java.lang.Throwable -> L6d
            java.lang.Object r7 = r4.send(r7, r6)     // Catch: java.lang.Throwable -> L6d
            if (r7 != r0) goto L13
            return r0
        L61:
            f3.d0 r7 = r6.f10184i
            f3.u r7 = r7.f10174e
            f3.f r6 = r6.f10185j
            r7.c(r6)
            mm.n r6 = mm.n.f17980a
            return r6
        L6d:
            r7 = move-exception
            f3.d0 r0 = r6.f10184i
            f3.u r0 = r0.f10174e
            f3.f r6 = r6.f10185j
            r0.c(r6)
            throw r7
        */
        throw new UnsupportedOperationException("Method not decompiled: f3.e.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
