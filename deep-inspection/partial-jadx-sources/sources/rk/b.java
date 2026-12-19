package rk;

import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.lifecycle.MutableLiveData;
import androidx.recyclerview.widget.t2;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.sec.android.app.launcher.R;
import gi.k;
import pi.h;
import qk.j;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends t2 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f21789n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f21790e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MutableLiveData f21791h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final MutableLiveData f21792i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final MutableLiveData f21793j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final qk.d f21794k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f21795l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Honey f21796m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(View view, HoneyPot honeyPot, MutableLiveData mutableLiveData, MutableLiveData mutableLiveData2, MutableLiveData mutableLiveData3, qk.d dVar, j jVar) {
        super(view);
        k.m(honeyPot, "pot");
        k.m(mutableLiveData, "iconStyle");
        k.m(mutableLiveData2, "itemLayout");
        k.m(mutableLiveData3, "searchText");
        k.m(jVar, "keyAction");
        this.f21790e = view;
        this.f21791h = mutableLiveData;
        this.f21792i = mutableLiveData2;
        this.f21793j = mutableLiveData3;
        this.f21794k = dVar;
        this.f21795l = jVar;
        Honey honeyCreateHoney = honeyPot.createHoney(null, HoneyType.APPICON.getType(), -1, uh.a.Q(ItemType.APP.getValue(), h.a()));
        if (honeyCreateHoney != null) {
            FrameLayout frameLayout = (FrameLayout) view.findViewById(R.id.icon_container);
            View view2 = honeyCreateHoney.getView();
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -1);
            layoutParams.gravity = 1;
            frameLayout.addView(view2, layoutParams);
        }
        this.f21796m = honeyCreateHoney;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void q() {
        Integer numValueOf;
        ViewGroup.LayoutParams layoutParams = ((FrameLayout) this.f21790e.findViewById(R.id.icon_container)).getLayoutParams();
        MutableLiveData mutableLiveData = this.f21792i;
        ni.b bVar = (ni.b) mutableLiveData.getValue();
        Integer numValueOf2 = null;
        if (bVar != null && bVar.f18218b == 0) {
            numValueOf = -1;
        } else {
            ni.b bVar2 = (ni.b) mutableLiveData.getValue();
            numValueOf = bVar2 != null ? Integer.valueOf(bVar2.f18218b) : null;
        }
        layoutParams.height = numValueOf != null ? numValueOf.intValue() : -1;
        ni.b bVar3 = (ni.b) mutableLiveData.getValue();
        if (bVar3 != null && bVar3.f18217a == 0) {
            numValueOf2 = -1;
        } else {
            ni.b bVar4 = (ni.b) mutableLiveData.getValue();
            if (bVar4 != null) {
                numValueOf2 = Integer.valueOf(bVar4.f18217a);
            }
        }
        layoutParams.width = numValueOf2 != null ? numValueOf2.intValue() : -1;
    }
}
