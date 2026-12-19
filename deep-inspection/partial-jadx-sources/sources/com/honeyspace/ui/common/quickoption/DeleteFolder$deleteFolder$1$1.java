package com.honeyspace.ui.common.quickoption;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@DebugMetadata(c = "com.honeyspace.ui.common.quickoption.DeleteFolder$deleteFolder$1$1", f = "DeleteFolder.kt", i = {}, l = {149}, m = "invokeSuspend", n = {}, s = {})
public final class DeleteFolder$deleteFolder$1$1 extends SuspendLambda implements e {
    int label;
    final /* synthetic */ DeleteFolder this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeleteFolder$deleteFolder$1$1(DeleteFolder deleteFolder, Continuation<? super DeleteFolder$deleteFolder$1$1> continuation) {
        super(2, continuation);
        this.this$0 = deleteFolder;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new DeleteFolder$deleteFolder$1$1(this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.this$0.honeySharedData, "RemoveFolder");
            if (event != null) {
                BaseItem itemInfo = this.this$0.getItemInfo().getItemInfo();
                this.label = 1;
                if (event.emit(itemInfo, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
        return ((DeleteFolder$deleteFolder$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
