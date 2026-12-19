package q4;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.t2;
import com.android.homescreen.settings.SettingsFragment;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20573e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f20574h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f20575i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20576j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(RecyclerView recyclerView, int i6, SettingsFragment settingsFragment, Continuation continuation) {
        super(2, continuation);
        this.f20574h = recyclerView;
        this.f20575i = i6;
        this.f20576j = settingsFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q0(this.f20574h, this.f20575i, this.f20576j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20573e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f20573e = 1;
            if (DelayKt.delay(600L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        t2 t2VarFindViewHolderForAdapterPosition = this.f20574h.findViewHolderForAdapterPosition(this.f20575i);
        if (t2VarFindViewHolderForAdapterPosition != null) {
            View view = t2VarFindViewHolderForAdapterPosition.itemView;
            gi.k.l(view, "it.itemView");
            int i10 = SettingsFragment.T;
            this.f20576j.getClass();
            view.getBackground().setHotspot(view.getWidth() / 2, view.getHeight() / 2);
            view.setPressed(true);
            view.setPressed(false);
        }
        return mm.n.f17980a;
    }
}
