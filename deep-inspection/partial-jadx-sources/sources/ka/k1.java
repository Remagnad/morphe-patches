package ka;

import android.widget.Toast;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.NoSuchElementException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f16288e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16289h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16289h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k1 k1Var = new k1(this.f16289h, continuation);
        k1Var.f16288e = ((Number) obj).intValue();
        return k1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k1 k1Var = (k1) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        k1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ia.a aVar;
        Object next;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f16288e;
        int i10 = 3;
        boolean z2 = true;
        y1 y1Var = this.f16289h;
        if (i6 == 0) {
            ApplistViewModel applistViewModelH = y1Var.h();
            ObservableArrayList observableArrayList = applistViewModelH.C;
            Iterator<T> it = observableArrayList.iterator();
            if (!it.hasNext()) {
                throw new NoSuchElementException();
            }
            int iD = ((ha.e) it.next()).d();
            while (it.hasNext()) {
                int iD2 = ((ha.e) it.next()).d();
                if (iD < iD2) {
                    iD = iD2;
                }
            }
            int i11 = 0;
            while (true) {
                if (i11 >= iD) {
                    z2 = false;
                    break;
                }
                if (!applistViewModelH.Y(i11, observableArrayList)) {
                    break;
                }
                i11++;
            }
            if (z2) {
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(y1Var.getHoneyScreenManager(), AppScreen.CleanUp.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                y1Var.p(300L, new d1(y1Var, i10));
            } else {
                Toast.makeText(y1Var.getContext(), R.string.no_changes, 0).show();
            }
        } else if (i6 == 1) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(y1Var.getHoneyScreenManager(), AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            y1Var.p(300L, new d1(y1Var, 4));
        } else if (i6 == 2) {
            ApplistViewModel applistViewModelH2 = y1Var.h();
            Iterator it2 = applistViewModelH2.f6687s0.iterator();
            while (true) {
                boolean zHasNext = it2.hasNext();
                aVar = applistViewModelH2.f6654h;
                if (!zHasNext) {
                    break;
                }
                ha.l lVar = (ha.l) it2.next();
                Iterator<T> it3 = applistViewModelH2.C.iterator();
                do {
                    if (!it3.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it3.next();
                } while (!(((ha.e) next).c().getId() == lVar.f12950a));
                ha.e eVar = (ha.e) next;
                if (eVar != null) {
                    eVar.g(lVar.f12951b);
                    eVar.h(lVar.f12952c);
                    ((fa.q) aVar).t(eVar);
                }
            }
            ((fa.q) aVar).f();
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(y1Var.getHoneyScreenManager(), AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        } else if (i6 == 3) {
            y1Var.h().t();
        }
        return mm.n.f17980a;
    }
}
