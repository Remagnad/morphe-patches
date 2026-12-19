package qd;

import android.os.UserHandle;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import gi.k;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyPot f20844e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SuggestedAppsViewModel f20845h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CellLayout f20846i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f20847j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f20848k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f20849l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f20850m;

    public a(HoneyPot honeyPot, SuggestedAppsViewModel suggestedAppsViewModel, CellLayout cellLayout) {
        k.m(honeyPot, "parentHoney");
        k.m(suggestedAppsViewModel, "viewModel");
        this.f20844e = honeyPot;
        this.f20845h = suggestedAppsViewModel;
        this.f20846i = cellLayout;
        this.f20847j = "SuggestedAppsAdapter";
        this.f20848k = new ArrayList();
        this.f20850m = new ArrayList();
    }

    public final void a(int i6) {
        LogTagBuildersKt.info(this, "createHoneyIcons : itemCount = " + i6);
        this.f20844e.clearHoneys();
        ArrayList arrayList = this.f20850m;
        arrayList.clear();
        CellLayout cellLayout = this.f20846i;
        cellLayout.setGridSize(i6, 1);
        int i10 = 0;
        int i11 = 0;
        while (i11 < i6) {
            Object[] objArr = new Object[2];
            objArr[i10] = ItemType.APP.getValue();
            MutableLiveData mutableLiveData = new MutableLiveData(null);
            MutableLiveData mutableLiveData2 = new MutableLiveData(null);
            MutableLiveData mutableLiveData3 = new MutableLiveData(Integer.valueOf(i10));
            MutableLiveData mutableLiveData4 = new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null));
            UserHandle userHandleSemOf = UserHandle.semOf(i10);
            k.l(userHandleSemOf, "semOf(0)");
            objArr[1] = new AppItem(-1, mutableLiveData, mutableLiveData2, null, mutableLiveData3, null, mutableLiveData4, null, null, null, null, null, null, new ComponentKey("", userHandleSemOf), null, false, 0, 122792, null);
            Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f20844e, null, HoneyType.APPICON.getType(), 0, uh.a.Q(objArr), 5, null);
            if (honeyCreateHoney$default != null) {
                cellLayout.addItem(honeyCreateHoney$default.getView(), i11);
            }
            arrayList.add(honeyCreateHoney$default);
            i11++;
            i10 = 0;
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20847j;
    }
}
