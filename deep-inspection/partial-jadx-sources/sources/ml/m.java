package ml;

import android.content.Context;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.gts.GtsConstants;
import com.honeyspace.sdk.gts.HoneySpaceGtsItem;
import com.samsung.android.gtscell.ResultCallback;
import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsItem;
import com.samsung.android.gtscell.data.GtsItemSupplier;
import com.samsung.android.gtscell.data.result.GtsItemResult;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements HoneySpaceGtsItem, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f17951e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f17952h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f17953i;

    public m(i iVar) {
        gi.k.m(iVar, "refsSupplier");
        this.f17951e = iVar;
        this.f17952h = "HomeScreenLayoutItem";
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final GtsItemSupplier getGtsItemSupplier(Context context) {
        gi.k.m(context, "context");
        boolean zIsHomeOnlySpace = ((o) this.f17951e).a().isHomeOnlySpace();
        return new GtsItemSupplier(GtsConstants.KEY_GTS_HOME_ONLY, new l(context, zIsHomeOnlySpace), new androidx.picker.features.observable.a(zIsHomeOnlySpace), null, 8, null);
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final String getKey() {
        return GtsConstants.KEY_GTS_HOME_ONLY;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17952h;
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final boolean isEnabled(Context context) {
        gi.k.m(context, "context");
        i iVar = this.f17951e;
        return ((o) iVar).a().isOneUiSpace() || ((o) iVar).a().isHomeOnlySpace();
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final boolean onSetGtsItemFinished() {
        if (!this.f17953i) {
            return false;
        }
        i iVar = this.f17951e;
        boolean zIsOneUiSpace = ((o) iVar).a().isOneUiSpace();
        LogTagBuildersKt.info(this, "onSetGtsItemFinished - change space " + zIsOneUiSpace);
        ((o) iVar).f17956e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putString(HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY, zIsOneUiSpace ? HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME : HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME).apply();
        return true;
    }

    @Override // com.honeyspace.sdk.gts.HoneySpaceGtsItem
    public final void setGtsItem(Context context, GtsItem gtsItem, GtsConfiguration gtsConfiguration, ResultCallback resultCallback) {
        gi.k.m(context, "context");
        gi.k.m(gtsItem, "gtsItem");
        gi.k.m(gtsConfiguration, "gtsConfiguration");
        gi.k.m(resultCallback, "resultCallback");
        boolean zBooleanValue = ((Boolean) gtsItem.getTypedValue()).booleanValue();
        i iVar = this.f17951e;
        if (((o) iVar).a().isHomeOnlySpace() == zBooleanValue) {
            String str = "same with current home screen layout " + zBooleanValue;
            LogTagBuildersKt.info(this, str);
            resultCallback.onResult(new GtsItemResult.Ignore(gtsItem.getKey(), str));
            return;
        }
        LogTagBuildersKt.info(this, "setGtsItem " + zBooleanValue);
        this.f17953i = true;
        String str2 = zBooleanValue ? HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME : HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME;
        o oVar = (o) iVar;
        oVar.getClass();
        oVar.f17963n = str2;
        resultCallback.onResult(new GtsItemResult.Pass(gtsItem.getKey()));
    }
}
