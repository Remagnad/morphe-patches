package com.honeyspace.ui.common.iconview;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.iconview.LiveIconSupplier$Companion$createTimer$2", f = "LiveIconSupplier.kt", i = {}, l = {171, 175, 178}, m = "invokeSuspend", n = {}, s = {})
public final class LiveIconSupplier$Companion$createTimer$2 extends SuspendLambda implements e {
    int label;

    public LiveIconSupplier$Companion$createTimer$2(Continuation<? super LiveIconSupplier$Companion$createTimer$2> continuation) {
        super(2, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new LiveIconSupplier$Companion$createTimer$2(continuation);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0051 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:20:0x006f A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:19:0x006d -> B:15:0x003c). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:20:0x006f
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r12) {
        /*
            r11 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r11.label
            r2 = 3
            r3 = 2
            r4 = 1
            r5 = 1000(0x3e8, double:4.94E-321)
            if (r1 == 0) goto L24
            if (r1 == r4) goto L20
            if (r1 == r3) goto L1c
            if (r1 != r2) goto L14
            goto L20
        L14:
            java.lang.IllegalStateException r11 = new java.lang.IllegalStateException
            java.lang.String r12 = "call to 'resume' before 'invoke' with coroutine"
            r11.<init>(r12)
            throw r11
        L1c:
            uh.a.l0(r12)
            goto L52
        L20:
            uh.a.l0(r12)
            goto L3c
        L24:
            uh.a.l0(r12)
            java.time.LocalDateTime r12 = java.time.LocalDateTime.now()
            int r12 = r12.getSecond()
            int r12 = 60 - r12
            long r7 = (long) r12
            long r7 = r7 * r5
            r11.label = r4
            java.lang.Object r12 = kotlinx.coroutines.DelayKt.delay(r7, r11)
            if (r12 != r0) goto L3c
            return r0
        L3c:
            java.util.Calendar r12 = java.util.Calendar.getInstance()
            r1 = 14
            int r12 = r12.get(r1)
            long r7 = (long) r12
            long r7 = r5 - r7
            r11.label = r3
            java.lang.Object r12 = kotlinx.coroutines.DelayKt.delay(r7, r11)
            if (r12 != r0) goto L52
            return r0
        L52:
            java.time.LocalDateTime r12 = java.time.LocalDateTime.now()
            kotlinx.coroutines.flow.MutableStateFlow r1 = com.honeyspace.ui.common.iconview.LiveIconSupplier.access$getUpdateEvent$cp()
            r1.setValue(r12)
            int r12 = r12.getSecond()
            long r7 = (long) r12
            long r7 = r7 * r5
            r9 = 60000(0xea60, double:2.9644E-319)
            long r9 = r9 - r7
            r11.label = r2
            java.lang.Object r12 = kotlinx.coroutines.DelayKt.delay(r9, r11)
            if (r12 != r0) goto L3c
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.iconview.LiveIconSupplier$Companion$createTimer$2.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((LiveIconSupplier$Companion$createTimer$2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
