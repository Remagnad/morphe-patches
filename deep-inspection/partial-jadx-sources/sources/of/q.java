package of;

import androidx.appcompat.widget.SwitchCompat;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneSwitch;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SwitchCompat f19224e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneSwitch f19225h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(SwitchCompat switchCompat, MinusOneSwitch minusOneSwitch, Continuation continuation) {
        super(2, continuation);
        this.f19224e = switchCompat;
        this.f19225h = minusOneSwitch;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f19224e, this.f19225h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q qVar = (q) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        qVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19224e.setChecked(this.f19225h.getCommonDataSource().get(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE));
        return mm.n.f17980a;
    }
}
