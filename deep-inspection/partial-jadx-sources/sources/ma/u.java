package ma;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17686e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f17687h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f17688i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17689j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f17690k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17691l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(ApplistViewModel applistViewModel, List list, Continuation continuation) {
        super(2, continuation);
        this.f17690k = list;
        this.f17691l = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u(this.f17691l, this.f17690k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0033  */
    /* JADX WARN: Code duplicated, block: B:13:0x003b  */
    /* JADX WARN: Code duplicated, block: B:17:0x005a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:18:0x005b A[EDGE_INSN: B:18:0x005b->B:19:0x005c BREAK  A[LOOP:0: B:9:0x002d->B:23:0x0066]] */
    /* JADX WARN: Code duplicated, block: B:23:0x0066 A[LOOP:0: B:9:0x002d->B:23:0x0066, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:30:0x004a A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:18:0x005b -> B:19:0x005c). Please report as a decompilation issue!!! */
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
            int r1 = r9.f17689j
            mm.n r2 = mm.n.f17980a
            r3 = 1
            if (r1 == 0) goto L1f
            if (r1 != r3) goto L17
            int r1 = r9.f17688i
            java.util.Iterator r4 = r9.f17687h
            com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel r5 = r9.f17686e
            uh.a.l0(r10)
            goto L5c
        L17:
            java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
            java.lang.String r10 = "call to 'resume' before 'invoke' with coroutine"
            r9.<init>(r10)
            throw r9
        L1f:
            uh.a.l0(r10)
            java.util.List r10 = r9.f17690k
            java.util.Iterator r10 = r10.iterator()
            r1 = 0
            com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel r4 = r9.f17691l
            r5 = r4
            r4 = r10
        L2d:
            boolean r10 = r4.hasNext()
            if (r10 == 0) goto L6d
            java.lang.Object r10 = r4.next()
            int r6 = r1 + 1
            if (r1 < 0) goto L68
            ha.e r10 = (ha.e) r10
            androidx.databinding.ObservableArrayList r7 = r5.C
            r7.add(r10)
            int r10 = r5.f6660j0
            int r7 = r5.f6663k0
            int r10 = r10 * r7
            int r1 = r1 % r10
            if (r1 != 0) goto L66
            r9.f17686e = r5
            r9.f17687h = r4
            r9.f17688i = r6
            r9.f17689j = r3
            r7 = 1
            java.lang.Object r10 = kotlinx.coroutines.DelayKt.delay(r7, r9)
            if (r10 != r0) goto L5b
            return r0
        L5b:
            r1 = r6
        L5c:
            boolean r10 = r5.f6682q1
            if (r10 == 0) goto L2d
            java.lang.String r9 = "loadRemainedPage cancelToLoad"
            com.honeyspace.common.log.LogTagBuildersKt.info(r5, r9)
            return r2
        L66:
            r1 = r6
            goto L2d
        L68:
            uh.a.k0()
            r9 = 0
            throw r9
        L6d:
            com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel r9 = r9.f17691l
            r9.D0(r3)
            r9.f0()
            return r2
        */
        throw new UnsupportedOperationException("Method not decompiled: ma.u.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
