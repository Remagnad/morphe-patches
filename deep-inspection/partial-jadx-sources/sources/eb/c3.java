package eb;

import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class c3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9307e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OpenFullFolderContainer f9308h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f9309i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c3(OpenFullFolderContainer openFullFolderContainer, int i6, Continuation continuation) {
        super(2, continuation);
        this.f9308h = openFullFolderContainer;
        this.f9309i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c3(this.f9308h, this.f9309i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c3) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        bb.o oVar;
        OpenFolderTitle openFolderTitle;
        bb.o oVar2;
        OpenFolderTitle openFolderTitle2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9307e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f9307e = 1;
            if (DelayKt.delay(300L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        OpenFullFolderContainer openFullFolderContainer = this.f9308h;
        bb.q qVar = openFullFolderContainer.f6815s;
        if (qVar != null && (oVar2 = qVar.f3721n) != null && (openFolderTitle2 = oVar2.f3711e) != null) {
            InputMethodManagerHelper.INSTANCE.showKeyboard(openFolderTitle2);
        }
        bb.q qVar2 = openFullFolderContainer.f6815s;
        if (qVar2 != null && (oVar = qVar2.f3721n) != null && (openFolderTitle = oVar.f3711e) != null) {
            openFolderTitle.setSelection(this.f9309i);
        }
        return mm.n.f17980a;
    }
}
