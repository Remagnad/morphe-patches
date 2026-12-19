package q4;

import androidx.appcompat.widget.AppCompatButton;
import com.android.homescreen.settings.CoverMainSyncSettingsActivity;
import com.samsung.android.sdk.cover.ScoverState;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ CoverMainSyncSettingsActivity f20567e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f20568h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(CoverMainSyncSettingsActivity coverMainSyncSettingsActivity, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f20567e = coverMainSyncSettingsActivity;
        this.f20568h = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f20567e, this.f20568h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p pVar = (p) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        pVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CoverMainSyncSettingsActivity coverMainSyncSettingsActivity = this.f20567e;
        w8.c0 c0Var = coverMainSyncSettingsActivity.f4778n;
        if (c0Var == null) {
            gi.k.Z("binding");
            throw null;
        }
        AppCompatButton appCompatButton = (AppCompatButton) c0Var.f24811c;
        StateFlow<Boolean> coverMainSync = coverMainSyncSettingsActivity.i().getCoverMainSync();
        boolean z2 = false;
        if (coverMainSync != null && coverMainSync.getValue().booleanValue() == this.f20568h) {
            z2 = true;
        }
        boolean z3 = !z2;
        appCompatButton.setEnabled(z3);
        appCompatButton.getBackground().setAlpha(z3 ? ScoverState.TYPE_NFC_SMART_COVER : 102);
        return mm.n.f17980a;
    }
}
