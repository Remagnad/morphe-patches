package ml;

import android.content.Context;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.gts.HoneySpaceGtsItem;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.android.gtscell.ResultCallback;
import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsItem;
import com.samsung.android.gtscell.data.GtsItemSupplier;
import com.samsung.android.gtscell.data.result.GtsItemResult;
import java.util.Map;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c implements HoneySpaceGtsItem, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f17923e;

    public c(i iVar) {
        gi.k.m(iVar, "refsSupplier");
        this.f17923e = iVar;
    }

    public abstract String a();

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final GtsItemSupplier getGtsItemSupplier(Context context) {
        gi.k.m(context, "context");
        return new GtsItemSupplier(((e) this).getKey(), new a(this, context), new b(this), null, 8, null);
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final boolean onSetGtsItemFinished() {
        return false;
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final void setGtsItem(Context context, GtsItem gtsItem, GtsConfiguration gtsConfiguration, ResultCallback resultCallback) {
        int i6;
        PreferenceDataSource preferenceDataSourceB;
        GtsItem gtsItem2;
        gi.k.m(context, "context");
        gi.k.m(gtsItem, "gtsItem");
        gi.k.m(gtsConfiguration, "gtsConfiguration");
        gi.k.m(resultCallback, "resultCallback");
        Map<String, GtsItem> embeddedItems = gtsItem.getEmbeddedItems();
        int iIntValue = (embeddedItems == null || (gtsItem2 = embeddedItems.get("device_type")) == null) ? 0 : ((Number) gtsItem2.getTypedValue()).intValue();
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isFoldModel()) {
            i6 = 1;
        } else {
            i6 = companion.isTabletModel() ? 2 : 0;
        }
        if (iIntValue != i6) {
            LogTagBuildersKt.info(this, "Not matched device : " + iIntValue);
            resultCallback.onResult(new GtsItemResult.Error(gtsItem.getKey(), GtsItemResult.ErrorReason.UNSUPPORTED_FORM_FACTOR, android.support.v4.media.e.l("Not matched device : ", iIntValue), null));
            return;
        }
        String str = (String) gtsItem.getTypedValue();
        LogTagBuildersKt.info(this, "setGtsItem " + str);
        o oVar = (o) this.f17923e;
        String name = oVar.a().getName();
        String name2 = oVar.f17963n;
        if (name2 == null) {
            HoneySpaceInfo honeySpaceInfo = oVar.f17960k;
            if (honeySpaceInfo == null) {
                gi.k.Z("spaceInfo");
                throw null;
            }
            name2 = honeySpaceInfo.getName();
        }
        if (gi.k.d(name, name2)) {
            preferenceDataSourceB = oVar.b();
        } else {
            preferenceDataSourceB = oVar.f17962m;
            if (preferenceDataSourceB == null) {
                gi.k.Z("otherSettingsData");
                throw null;
            }
        }
        e eVar = (e) this;
        int i10 = eVar.f17928h;
        i iVar = eVar.f17929i;
        switch (i10) {
            case 0:
                gi.k.m(str, "gridString");
                int i11 = Integer.parseInt((String) dn.n.D0(str, new String[]{"X"}).get(0));
                int i12 = Integer.parseInt((String) dn.n.D0(str, new String[]{"X"}).get(1));
                LogTagBuildersKt.info(eVar, "updateGrid " + i11 + " X " + i12);
                BuildersKt__Builders_commonKt.launch$default(((o) iVar).f17957h, null, null, new d(preferenceDataSourceB, i11, i12, null), 3, null);
                break;
            case 1:
                gi.k.m(str, "gridString");
                int i13 = Integer.parseInt((String) dn.n.D0(str, new String[]{"X"}).get(0));
                int i14 = Integer.parseInt((String) dn.n.D0(str, new String[]{"X"}).get(1));
                LogTagBuildersKt.info(eVar, "updateGrid " + i13 + " X " + i14);
                BuildersKt__Builders_commonKt.launch$default(((o) iVar).f17957h, null, null, new f(preferenceDataSourceB, i13, i14, null), 3, null);
                break;
            case 2:
                gi.k.m(str, "gridString");
                String strY0 = dn.n.y0(str, " ( by Home Up )", "");
                LogTagBuildersKt.info(eVar, "updateGrid ".concat(strY0));
                BuildersKt__Builders_commonKt.launch$default(((o) iVar).f17957h, null, null, new g(preferenceDataSourceB, strY0, null), 3, null);
                break;
            case 3:
                gi.k.m(str, "gridString");
                String strY1 = dn.n.y0(str, " ( by Home Up )", "");
                LogTagBuildersKt.info(eVar, "updateGrid ".concat(strY1));
                BuildersKt__Builders_commonKt.launch$default(((o) iVar).f17957h, null, null, new h(preferenceDataSourceB, strY1, null), 3, null);
                break;
            case 4:
                gi.k.m(str, "gridString");
                int i15 = Integer.parseInt((String) dn.n.D0(str, new String[]{"X"}).get(0));
                int i16 = Integer.parseInt((String) dn.n.D0(str, new String[]{"X"}).get(1));
                LogTagBuildersKt.info(eVar, "updateGrid " + i15 + " X " + i16);
                BuildersKt__Builders_commonKt.launch$default(((o) iVar).f17957h, null, null, new j(preferenceDataSourceB, i15, i16, null), 3, null);
                break;
            default:
                gi.k.m(str, "gridString");
                int i17 = Integer.parseInt((String) dn.n.D0(str, new String[]{"X"}).get(0));
                int i18 = Integer.parseInt((String) dn.n.D0(str, new String[]{"X"}).get(1));
                LogTagBuildersKt.info(eVar, "updateGrid " + i17 + " X " + i18);
                BuildersKt__Builders_commonKt.launch$default(((o) iVar).f17957h, null, null, new k(preferenceDataSourceB, i17, i18, null), 3, null);
                break;
        }
        resultCallback.onResult(new GtsItemResult.Pass(gtsItem.getKey()));
    }
}
