package s9;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.entity.HoneyPot;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class m extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22218e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c9.i0 f22219h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f22220i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m(int i6, c9.i0 i0Var, i0 i0Var2) {
        super(2);
        this.f22218e = i6;
        this.f22219h = i0Var;
        this.f22220i = i0Var2;
    }

    public final void a(View view, u9.c cVar) {
        HoneyPot honeyPotA;
        int i6 = this.f22218e;
        i0 i0Var = this.f22220i;
        c9.i0 i0Var2 = this.f22219h;
        switch (i6) {
            case 0:
                gi.k.m(view, "v");
                gi.k.m(cVar, "cardItem");
                StateFlow stateFlow = cVar.f23717k;
                mm.n nVar = null;
                MutableLiveData mutableLiveData = new MutableLiveData(stateFlow != null ? (Drawable) stateFlow.getValue() : null);
                MutableLiveData mutableLiveData2 = new MutableLiveData(cVar.f23710d);
                MutableLiveData mutableLiveData3 = new MutableLiveData(0);
                IconStyle iconStyle = new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null);
                iconStyle.setIconSize(view.getHeight());
                c9.b bVar = (c9.b) i0Var2;
                AppItem appItem = new AppItem(-1, mutableLiveData, mutableLiveData2, null, mutableLiveData3, null, new MutableLiveData(iconStyle), null, null, null, null, null, null, new ComponentKey(new ComponentName(bVar.f4176m, bVar.f4177n), UserHandleWrapper.INSTANCE.getUserHandle(bVar.f4178o)), null, false, 0, 122792, null);
                boolean zD = i0Var.f22182i.d();
                e eVar = i0Var.f22182i;
                if (!zD) {
                    eVar.getClass();
                    view.getContext();
                    o9.g gVar = eVar.f22136k.f18655a;
                    HoneyPot honeyPot = (gVar == null || (honeyPotA = gVar.a()) == null) ? null : honeyPotA;
                    if (honeyPot != null) {
                        Context context = view.getContext();
                        gi.k.l(context, "view.context");
                        QuickOptionUtil.DefaultImpls.showForIcon$default(eVar.f22135j, new c(context, appItem, eVar.f22133h), view, honeyPot, null, true, false, 40, null);
                        eVar.b();
                        nVar = mm.n.f17980a;
                    }
                    if (nVar == null) {
                        LogTagBuildersKt.info(eVar, "showForIcon: invalid honeyPot");
                    }
                } else {
                    eVar.getClass();
                    new y3.d().d(view, appItem);
                }
                break;
            default:
                gi.k.m(view, "v");
                gi.k.m(cVar, "cardItem");
                Intent intent = i0Var2.f4212i;
                Context context2 = view.getContext();
                gi.k.l(context2, "v.context");
                uh.a.N(i0Var2, intent, context2, i0Var.f22182i);
                break;
        }
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22218e) {
            case 0:
                a((View) obj, (u9.c) obj2);
                break;
            default:
                a((View) obj, (u9.c) obj2);
                break;
        }
        return nVar;
    }
}
