package hc;

import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.data.SharedDataConstants;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13268e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderItem f13269h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ CharSequence f13270i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(FolderItem folderItem, CharSequence charSequence, Continuation continuation) {
        super(2, continuation);
        this.f13269h = folderItem;
        this.f13270i = charSequence;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f0(this.f13269h, this.f13270i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13268e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow<CharSequence> updateLabel = this.f13269h.getFolderEvent().getUpdateLabel();
            CharSequence charSequence = this.f13270i;
            gi.k.l(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            this.f13268e = 1;
            if (updateLabel.emit(charSequence, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
