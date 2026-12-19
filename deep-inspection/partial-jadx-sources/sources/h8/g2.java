package h8;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class g2 extends p2 implements LogTag {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f12834i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public g2(GlobalSettingsDataSource globalSettingsDataSource, CoroutineScope coroutineScope) {
        super(Boolean.FALSE, 0);
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(coroutineScope, "scope");
        this.f12834i = "IsNewDex";
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()), new f2(this, null)), coroutineScope);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12834i;
    }
}
