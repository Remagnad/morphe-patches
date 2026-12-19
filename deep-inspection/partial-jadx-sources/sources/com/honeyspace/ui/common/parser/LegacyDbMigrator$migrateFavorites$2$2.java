package com.honeyspace.ui.common.parser;

import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.parser.LegacyDbMigrator$migrateFavorites$2$2", f = "LegacyDbMigrator.kt", i = {}, l = {346}, m = "invokeSuspend", n = {}, s = {})
public final class LegacyDbMigrator$migrateFavorites$2$2 extends SuspendLambda implements e {
    int label;
    final /* synthetic */ LegacyDbMigrator this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LegacyDbMigrator$migrateFavorites$2$2(LegacyDbMigrator legacyDbMigrator, Continuation<? super LegacyDbMigrator$migrateFavorites$2$2> continuation) {
        super(2, continuation);
        this.this$0 = legacyDbMigrator;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new LegacyDbMigrator$migrateFavorites$2$2(this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            PreferenceDataSource preferenceDataSource = this.this$0.preferenceDataSource;
            Boolean boolBoxBoolean = Boxing.boxBoolean(true);
            this.label = 1;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_APPS_BUTTON_SETTING, boolBoxBoolean, null, this, 4, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((LegacyDbMigrator$migrateFavorites$2$2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
