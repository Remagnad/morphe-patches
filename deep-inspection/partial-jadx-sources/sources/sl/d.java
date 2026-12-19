package sl;

import android.view.View;
import android.widget.FrameLayout;
import androidx.fragment.app.n0;
import cl.j;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.FinderScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.sec.android.app.launcher.search.SearchActivity;
import gi.k;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22633e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HoneySpaceManager f22634h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ SearchActivity f22635i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(HoneySpaceManager honeySpaceManager, SearchActivity searchActivity, Continuation continuation) {
        super(2, continuation);
        this.f22634h = honeySpaceManager;
        this.f22635i = searchActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f22634h, this.f22635i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objCreateHoneyList$default;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22633e;
        if (i6 == 0) {
            uh.a.l0(obj);
            HoneySpaceManager honeySpaceManager = this.f22634h;
            SearchActivity searchActivity = this.f22635i;
            String type = HoneyType.FINDER.getType();
            this.f22633e = 1;
            objCreateHoneyList$default = HoneySpaceManager.DefaultImpls.createHoneyList$default(honeySpaceManager, searchActivity, type, null, this, 4, null);
            if (objCreateHoneyList$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            objCreateHoneyList$default = obj;
        }
        List list = (List) objCreateHoneyList$default;
        SearchActivity searchActivity2 = this.f22635i;
        LogTagBuildersKt.info(searchActivity2, "onCreate: getHoneyList=" + list + " " + searchActivity2.f8181k);
        boolean zIsEmpty = list.isEmpty();
        n nVar = n.f17980a;
        if (zIsEmpty) {
            LogTagBuildersKt.info(searchActivity2, "honeyList is empty");
            Honey honeyCreateAloneHoney = this.f22634h.createAloneHoney(searchActivity2, new ItemGroupData(-101, HoneyType.FINDER.getType(), -101, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32760, null));
            if (honeyCreateAloneHoney == null) {
                return nVar;
            }
            LogTagBuildersKt.info(searchActivity2, "SearchHoneyPot is created");
            searchActivity2.f8181k = (r9.n) honeyCreateAloneHoney;
        } else {
            searchActivity2.f8181k = (r9.n) list.get(0);
        }
        r9.n nVar2 = searchActivity2.f8181k;
        if (nVar2 != null) {
            View view = nVar2.getView();
            LogTagBuildersKt.info(nVar2, "onCreate: searchHoney " + nVar2);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            view.setVisibility(0);
            View decorView = searchActivity2.getWindow().getDecorView();
            k.l(decorView, "window.decorView");
            ViewExtensionKt.addView(decorView, view, layoutParams);
            nVar2.G = new j(2, searchActivity2);
            n0 n0Var = searchActivity2.f8189s;
            k.m(n0Var, "<set-?>");
            nVar2.D = n0Var;
            HoneyScreen.DefaultImpls.show$default(nVar2, FinderScreen.Normal.INSTANCE, false, null, 6, null);
            nVar2.preShown(true);
            nVar2.onShown();
        }
        return nVar;
    }
}
