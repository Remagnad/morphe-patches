package com.honeyspace.ui.common.preference;

import com.honeyspace.ui.common.data.SharedDataConstants;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.preference.BasePreferenceDataSource$homeUpDataSource$2$1", f = "BasePreferenceDataSource.kt", i = {1, 1}, l = {562, 567, 578, 583, 588, 593, 598, 603, 608, 613, 618, 623}, m = SharedDataConstants.SAVE_GRID_CHANGE, n = {"this", "value"}, s = {"L$0", "L$1"})
public final class BasePreferenceDataSource$homeUpDataSource$2$1$save$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ BasePreferenceDataSource$homeUpDataSource$2.AnonymousClass1 this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public BasePreferenceDataSource$homeUpDataSource$2$1$save$1(BasePreferenceDataSource$homeUpDataSource$2.AnonymousClass1 anonymousClass1, Continuation<? super BasePreferenceDataSource$homeUpDataSource$2$1$save$1> continuation) {
        super(continuation);
        this.this$0 = anonymousClass1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return this.this$0.save(null, this);
    }
}
