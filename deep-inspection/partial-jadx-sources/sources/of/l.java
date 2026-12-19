package of;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.minusonepage.ResourceData;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditContent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19146e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneEditContent f19147h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(MinusOneEditContent minusOneEditContent, Continuation continuation) {
        super(2, continuation);
        this.f19147h = minusOneEditContent;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f19147h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19146e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MinusOneEditContent minusOneEditContent = this.f19147h;
            ResourceData resourceData = minusOneEditContent.getResourceData();
            if (resourceData != null) {
                String strF = MinusOneEditContent.f(resourceData);
                CommonSettingsDataSource commonDataSource = minusOneEditContent.getCommonDataSource();
                this.f19146e = 1;
                if (commonDataSource.save(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE_PACKAGE, strF, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
