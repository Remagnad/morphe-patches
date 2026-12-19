package com.honeyspace.ui.common.iconview;

import android.view.View;
import android.view.ViewParent;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.time.LocalDateTime;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.iconview.LiveIconSupplier$1$onViewAttachedToWindow$1", f = "LiveIconSupplier.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class LiveIconSupplier$1$onViewAttachedToWindow$1 extends SuspendLambda implements e {
    final /* synthetic */ View $view;
    /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ LiveIconSupplier this$0;
    final /* synthetic */ LiveIconSupplier.AnonymousClass1 this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LiveIconSupplier$1$onViewAttachedToWindow$1(LiveIconSupplier liveIconSupplier, View view, LiveIconSupplier.AnonymousClass1 anonymousClass1, Continuation<? super LiveIconSupplier$1$onViewAttachedToWindow$1> continuation) {
        super(2, continuation);
        this.this$0 = liveIconSupplier;
        this.$view = view;
        this.this$1 = anonymousClass1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        LiveIconSupplier$1$onViewAttachedToWindow$1 liveIconSupplier$1$onViewAttachedToWindow$1 = new LiveIconSupplier$1$onViewAttachedToWindow$1(this.this$0, this.$view, this.this$1, continuation);
        liveIconSupplier$1$onViewAttachedToWindow$1.L$0 = obj;
        return liveIconSupplier$1$onViewAttachedToWindow$1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        String str = this.this$0.type.formatter().format((LocalDateTime) this.L$0);
        ViewParent parent = this.$view.getParent();
        n nVar = n.f17980a;
        if ((parent == null && this.$view.getVisibility() != 0) || k.d(str, this.this$0.lastUpdatedTime)) {
            return nVar;
        }
        LiveIconSupplier liveIconSupplier = this.this$0;
        int id2 = liveIconSupplier.appItem.getId();
        LiveIconSupplier.Type type = this.this$0.type;
        String str2 = this.this$0.lastUpdatedTime;
        int iHashCode = this.this$1.hashCode();
        StringBuilder sb2 = new StringBuilder("time tick - ");
        sb2.append(id2);
        sb2.append(", ");
        sb2.append(type);
        sb2.append(", ");
        android.support.v4.media.e.A(sb2, str, " - ", str2, ", ");
        sb2.append(iHashCode);
        LogTagBuildersKt.info(liveIconSupplier, sb2.toString());
        this.this$0.updateIcon(this.$view);
        return nVar;
    }

    @Override // um.e
    public final Object invoke(LocalDateTime localDateTime, Continuation<? super n> continuation) {
        return ((LiveIconSupplier$1$onViewAttachedToWindow$1) create(localDateTime, continuation)).invokeSuspend(n.f17980a);
    }
}
