package hl;

import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13933e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppPickerActivity f13934h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f13935i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(AppPickerActivity appPickerActivity, String str, Continuation continuation) {
        super(2, continuation);
        this.f13934h = appPickerActivity;
        this.f13935i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f13934h, this.f13935i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13933e;
        if (i6 == 0) {
            uh.a.l0(obj);
            int i10 = AppPickerActivity.f8132o;
            MutableSharedFlow event = HoneySharedDataKt.getEvent((HoneySharedData) this.f13934h.f8136m.getValue(), "GetVoiceSearchText");
            if (event != null) {
                String string = this.f13935i.toString();
                this.f13933e = 1;
                if (event.emit(string, this) == coroutine_suspended) {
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
}
