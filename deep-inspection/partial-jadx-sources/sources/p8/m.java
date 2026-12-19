package p8;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.icon.IconSettingProviderPlugin;
import java.util.HashMap;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class m implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashMap f19813e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final um.a f19814h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final um.a f19815i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f19816j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f19817k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f19818l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f19819m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f19820n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final k f19821o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final k f19822p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final k f19823q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final k f19824r;

    public m(HashMap map, s sVar, s sVar2) {
        gi.k.m(map, "pluginMap");
        this.f19813e = map;
        this.f19814h = sVar;
        this.f19815i = sVar2;
        this.f19816j = "IconSettingConsumer";
        this.f19818l = 1.0f;
        this.f19819m = true;
        this.f19820n = true;
        this.f19821o = new k(this, 0);
        this.f19822p = new k(this, 1);
        this.f19823q = new k(this, 2);
        this.f19824r = new k(this, 3);
    }

    public final void a() {
        x xVar = (x) this.f19813e.get(1);
        if (xVar != null) {
            Plugin plugin = xVar.f19899b;
            if ((plugin instanceof IconSettingProviderPlugin ? (IconSettingProviderPlugin) plugin : null) != null) {
                if (!((PreferenceDataSource) this.f19815i.mo181invoke()).getHomeUp().getEnabled().getValue().getEnabled()) {
                    this.f19817k = false;
                    this.f19818l = 1.0f;
                    this.f19819m = true;
                    this.f19820n = true;
                }
                CoroutineScope coroutineScope = (CoroutineScope) this.f19814h.mo181invoke();
                if (coroutineScope != null) {
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new l(this, null), 3, null);
                }
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19816j;
    }
}
