package bi;

import android.app.AlertDialog;
import android.view.ContextThemeWrapper;
import ca.y;
import com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3844e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DeletePairAppActivity f3845h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(DeletePairAppActivity deletePairAppActivity, Continuation continuation) {
        super(2, continuation);
        this.f3845h = deletePairAppActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f3845h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f3844e;
        mm.n nVar = mm.n.f17980a;
        DeletePairAppActivity deletePairAppActivity = this.f3845h;
        int i10 = 2;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar;
        }
        uh.a.l0(obj);
        this.f3844e = 1;
        obj = DeletePairAppActivity.d(deletePairAppActivity, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        if (((Boolean) obj).booleanValue()) {
            this.f3844e = 2;
            int i11 = DeletePairAppActivity.f7707o;
            deletePairAppActivity.getClass();
            AlertDialog.Builder builder = new AlertDialog.Builder(new ContextThemeWrapper(deletePairAppActivity, R.style.AppsEdgeSettingsTheme));
            String string = deletePairAppActivity.getResources().getString(android.R.string.ok);
            gi.k.l(string, "resources.getString(android.R.string.ok)");
            builder.setPositiveButton(string, new y(i10, deletePairAppActivity));
            builder.setOnDismissListener(new n(0, deletePairAppActivity));
            String str = deletePairAppActivity.f7710l;
            if (str == null) {
                gi.k.Z("message");
                throw null;
            }
            builder.setMessage(str);
            Object objWithContext = BuildersKt.withContext(Dispatchers.getMain(), new r(builder, null), this);
            if (objWithContext != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objWithContext = nVar;
            }
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            deletePairAppActivity.finish();
        }
        return nVar;
    }
}
