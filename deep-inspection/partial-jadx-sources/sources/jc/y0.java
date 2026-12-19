package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class y0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15434e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterable f15435h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f15436i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public fc.i f15437j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f15438k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f15439l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15440m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ um.a f15441n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y0(HotseatViewModel hotseatViewModel, um.a aVar, Continuation continuation) {
        super(2, continuation);
        this.f15440m = hotseatViewModel;
        this.f15441n = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y0(this.f15440m, this.f15441n, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0037  */
    /* JADX WARN: Code duplicated, block: B:13:0x003f  */
    /* JADX WARN: Code duplicated, block: B:15:0x004f  */
    /* JADX WARN: Code duplicated, block: B:17:0x006d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:18:0x006e  */
    /* JADX WARN: Code duplicated, block: B:22:0x0079  */
    /* JADX WARN: Code duplicated, block: B:24:0x007e  */
    /* JADX WARN: Code duplicated, block: B:25:0x0088  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:18:0x006e -> B:19:0x0071). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r12) {
        /*
            r11 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r11.f15439l
            r2 = 0
            r3 = 1
            if (r1 == 0) goto L22
            if (r1 != r3) goto L1a
            int r1 = r11.f15438k
            fc.i r4 = r11.f15437j
            java.util.Iterator r5 = r11.f15436i
            java.lang.Iterable r6 = r11.f15435h
            com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel r7 = r11.f15434e
            uh.a.l0(r12)
            goto L71
        L1a:
            java.lang.IllegalStateException r11 = new java.lang.IllegalStateException
            java.lang.String r12 = "call to 'resume' before 'invoke' with coroutine"
            r11.<init>(r12)
            throw r11
        L22:
            uh.a.l0(r12)
            com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel r12 = r11.f15440m
            java.util.ArrayList r1 = r12.P
            java.util.Iterator r4 = r1.iterator()
            r7 = r12
            r6 = r1
            r12 = r2
            r5 = r4
        L31:
            boolean r1 = r5.hasNext()
            if (r1 == 0) goto L97
            java.lang.Object r1 = r5.next()
            int r4 = r12 + 1
            if (r12 < 0) goto L92
            fc.i r1 = (fc.i) r1
            r1.d(r12)
            com.honeyspace.sdk.source.entity.IconItem r12 = r1.b()
            int r12 = r12.getId()
            r8 = -1
            if (r12 == r8) goto L79
            gc.a r12 = r7.f6992k
            com.honeyspace.sdk.source.entity.IconItem r8 = r1.b()
            int r8 = r8.getId()
            r11.f15434e = r7
            r11.f15435h = r6
            r11.f15436i = r5
            r11.f15437j = r1
            r11.f15438k = r4
            r11.f15439l = r3
            dc.m r12 = (dc.m) r12
            java.lang.Object r12 = r12.d(r8, r11)
            if (r12 != r0) goto L6e
            return r0
        L6e:
            r10 = r4
            r4 = r1
            r1 = r10
        L71:
            if (r12 == 0) goto L76
            r12 = r1
            r1 = r3
            goto L7c
        L76:
            r10 = r4
            r4 = r1
            r1 = r10
        L79:
            r12 = r4
            r4 = r1
            r1 = r2
        L7c:
            if (r1 == 0) goto L88
            gc.a r1 = r7.f6992k
            int r8 = r7.L
            r9 = 12
            uh.a.o0(r1, r4, r8, r2, r9)
            goto L31
        L88:
            gc.a r1 = r7.f6992k
            int r8 = r7.L
            dc.m r1 = (dc.m) r1
            r1.h(r8, r4)
            goto L31
        L92:
            uh.a.k0()
            r11 = 0
            throw r11
        L97:
            um.a r11 = r11.f15441n
            if (r11 == 0) goto L9e
            r11.mo181invoke()
        L9e:
            mm.n r11 = mm.n.f17980a
            return r11
        */
        throw new UnsupportedOperationException("Method not decompiled: jc.y0.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
