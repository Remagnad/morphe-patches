package lk;

import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f17240e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CopyOnWriteArrayList f17241h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public t f17242i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f17243j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ComponentKey f17244k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f17245l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ t f17246m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(t tVar, Continuation continuation) {
        super(2, continuation);
        this.f17246m = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f17246m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x006b  */
    /* JADX WARN: Code duplicated, block: B:15:0x009a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:16:0x009b  */
    /* JADX WARN: Code duplicated, block: B:22:0x0078 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:24:? A[LOOP:0: B:9:0x0065->B:24:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x009b -> B:17:0x009d). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r22) {
        /*
            r21 = this;
            r0 = r21
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.f17245l
            r3 = 1
            if (r2 == 0) goto L28
            if (r2 != r3) goto L20
            com.honeyspace.sdk.source.entity.ComponentKey r2 = r0.f17244k
            java.util.Iterator r4 = r0.f17243j
            lk.t r5 = r0.f17242i
            java.util.concurrent.CopyOnWriteArrayList r6 = r0.f17241h
            java.util.ArrayList r7 = r0.f17240e
            uh.a.l0(r22)
            r10 = r2
            r2 = r7
            r7 = r22
            goto L9d
        L20:
            java.lang.IllegalStateException r0 = new java.lang.IllegalStateException
            java.lang.String r1 = "call to 'resume' before 'invoke' with coroutine"
            r0.<init>(r1)
            throw r0
        L28:
            uh.a.l0(r22)
            java.util.HashMap r2 = pi.i.f20387a
            lk.t r2 = r0.f17246m
            android.content.Context r4 = r2.f17261e
            com.honeyspace.sdk.source.GlobalSettingsDataSource r5 = r2.f17266l
            java.util.ArrayList r4 = pi.i.b(r4, r5)
            java.util.ArrayList r5 = new java.util.ArrayList
            r5.<init>()
            com.honeyspace.sdk.source.HoneySpacePackageSource r6 = r2.f17265k
            java.util.List r7 = r6.getActiveItems()
            java.util.List r7 = nm.m.E0(r7)
            r5.addAll(r7)
            com.honeyspace.sdk.database.field.HiddenType r7 = com.honeyspace.sdk.database.field.HiddenType.USER_AND_GAME
            java.util.List r6 = r6.getHiddenItems(r7)
            java.util.List r6 = nm.m.E0(r6)
            r5.addAll(r6)
            java.util.concurrent.CopyOnWriteArrayList r6 = new java.util.concurrent.CopyOnWriteArrayList
            r6.<init>()
            java.util.Iterator r5 = r5.iterator()
            r20 = r5
            r5 = r2
            r2 = r4
            r4 = r20
        L65:
            boolean r7 = r4.hasNext()
            if (r7 == 0) goto Lbd
            java.lang.Object r7 = r4.next()
            r15 = r7
            com.honeyspace.sdk.source.entity.ComponentKey r15 = (com.honeyspace.sdk.source.entity.ComponentKey) r15
            boolean r7 = r2.contains(r15)
            if (r7 == 0) goto L65
            com.honeyspace.ui.common.model.AppItemCreator r7 = r5.f17263i
            r8 = -1
            r9 = 0
            r11 = 0
            r12 = 0
            r14 = 24
            r16 = 0
            r0.f17240e = r2
            r0.f17241h = r6
            r0.f17242i = r5
            r0.f17243j = r4
            r0.f17244k = r15
            r0.f17245l = r3
            r10 = r15
            r13 = r0
            r17 = r15
            r15 = r16
            java.lang.Object r7 = com.honeyspace.ui.common.model.AppItemCreator.create$default(r7, r8, r9, r10, r11, r12, r13, r14, r15)
            if (r7 != r1) goto L9b
            return r1
        L9b:
            r10 = r17
        L9d:
            r9 = r7
            com.honeyspace.sdk.source.entity.IconItem r9 = (com.honeyspace.sdk.source.entity.IconItem) r9
            r11 = 0
            r12 = 0
            r13 = 0
            r14 = 0
            r15 = 0
            r18 = 508(0x1fc, float:7.12E-43)
            r19 = 0
            com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem r7 = new com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem
            r16 = 0
            r17 = 0
            r8 = r7
            r8.<init>(r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19)
            boolean r8 = r7.isValid()
            if (r8 == 0) goto L65
            r6.add(r7)
            goto L65
        Lbd:
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: lk.n.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
