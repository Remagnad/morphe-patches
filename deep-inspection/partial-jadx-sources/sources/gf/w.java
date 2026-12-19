package gf;

import android.widget.EditText;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import ef.e0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12205e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a0 f12206h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(a0 a0Var, Continuation continuation) {
        super(2, continuation);
        this.f12206h = a0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w(this.f12206h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((w) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12205e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f12205e = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        a0 a0Var = this.f12206h;
        if (a0Var.c().K) {
            InputMethodManagerHelper inputMethodManagerHelper = InputMethodManagerHelper.INSTANCE;
            e0 e0Var = a0Var.f12131o;
            if (e0Var == null) {
                gi.k.Z("listViewBinding");
                throw null;
            }
            EditText editText = e0Var.f9738i.f9774i;
            gi.k.l(editText, "listViewBinding.searchBar.searchEdit");
            inputMethodManagerHelper.showKeyboard(editText);
            e0 e0Var2 = a0Var.f12131o;
            if (e0Var2 == null) {
                gi.k.Z("listViewBinding");
                throw null;
            }
            e0Var2.f9738i.f9774i.setSelection(a0Var.c().L);
        }
        return mm.n.f17980a;
    }
}
