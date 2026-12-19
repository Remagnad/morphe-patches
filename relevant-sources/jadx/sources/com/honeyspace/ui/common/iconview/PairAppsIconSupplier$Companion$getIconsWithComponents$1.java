package com.honeyspace.ui.common.iconview;

import android.content.Context;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.InstallSessionHelper;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.f;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.iconview.PairAppsIconSupplier$Companion$getIconsWithComponents$1", f = "PairAppsIconSupplier.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2}, l = {501, 508, 516}, m = "invokeSuspend", n = {"icons", "title", "it", "sessionInfo", "icons", "title", "it", "sessionInfo", "icons", "title", "it"}, s = {"L$0", "L$1", "L$6", "L$7", "L$0", "L$1", "L$6", "L$7", "L$0", "L$1", "L$6"})
public final class PairAppsIconSupplier$Companion$getIconsWithComponents$1 extends SuspendLambda implements e {
    final /* synthetic */ Context $context;
    final /* synthetic */ IconSource $iconSource;
    final /* synthetic */ PairAppsItem $item;
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PairAppsIconSupplier$Companion$getIconsWithComponents$1(PairAppsItem pairAppsItem, IconSource iconSource, Context context, Continuation<? super PairAppsIconSupplier$Companion$getIconsWithComponents$1> continuation) {
        super(2, continuation);
        this.$item = pairAppsItem;
        this.$iconSource = iconSource;
        this.$context = context;
    }

    private static final InstallSessionHelper invokeSuspend$lambda$2$lambda$0(mm.d dVar) {
        return (InstallSessionHelper) dVar.getValue();
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new PairAppsIconSupplier$Companion$getIconsWithComponents$1(this.$item, this.$iconSource, this.$context, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:18:0x00df  */
    /* JADX WARN: Code duplicated, block: B:20:0x0116 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:21:0x0117  */
    /* JADX WARN: Code duplicated, block: B:24:0x0121  */
    /* JADX WARN: Code duplicated, block: B:28:0x0131 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:29:0x0133  */
    /* JADX WARN: Code duplicated, block: B:32:0x0142  */
    /* JADX WARN: Code duplicated, block: B:35:0x0180 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:36:0x0181  */
    /* JADX WARN: Code duplicated, block: B:39:0x0187  */
    /* JADX WARN: Code duplicated, block: B:41:0x018d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:42:0x018f  */
    /* JADX WARN: Code duplicated, block: B:43:0x0193  */
    /* JADX WARN: Code duplicated, block: B:45:0x0196  */
    /* JADX WARN: Code duplicated, block: B:48:0x01aa  */
    /* JADX WARN: Code duplicated, block: B:49:0x01ac  */
    /* JADX WARN: Code duplicated, block: B:51:0x01af  */
    /* JADX WARN: Code duplicated, block: B:52:0x01c2  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:54:0x01fa -> B:56:0x01fd). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r19) {
        /*
            Method dump skipped, instruction units count: 694
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.iconview.PairAppsIconSupplier$Companion$getIconsWithComponents$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<f>> continuation) {
        return ((PairAppsIconSupplier$Companion$getIconsWithComponents$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
