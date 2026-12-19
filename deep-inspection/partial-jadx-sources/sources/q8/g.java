package q8;

import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentVersion;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.PreferenceDataSource;
import java.util.HashMap;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class g implements HoneyGeneratedComponentManager, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final k f20815e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Provider f20816h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Map f20817i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f20818j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MutableStateFlow f20819k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final StateFlow f20820l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public l f20821m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HashMap f20822n;

    @Inject
    public g(CoroutineScope coroutineScope, k kVar, Provider<HoneySpaceComponent.Builder> provider, Map<String, Provider<PreferenceDataSource>> map) {
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(kVar, "spaceSession");
        gi.k.m(provider, "honeySpaceComponentProvider");
        gi.k.m(map, "preferences");
        this.f20815e = kVar;
        this.f20816h = provider;
        this.f20817i = map;
        this.f20818j = "HoneySpaceComponentManager";
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(HoneySpaceComponentVersion.Companion.next());
        this.f20819k = MutableStateFlow;
        this.f20820l = FlowKt.asStateFlow(MutableStateFlow);
        this.f20821m = (l) kVar.f20835l.getValue();
        HashMap map2 = new HashMap();
        this.f20822n = map2;
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new e(this, null), 3, null);
        map2.put(0, a(0));
    }

    public final HoneySpaceComponent a(int i6) {
        String strC = this.f20815e.c(i6);
        HoneySpaceComponent.Builder spaceInfo = ((HoneySpaceComponent.Builder) this.f20816h.get()).setSpaceInfo(new HoneySpaceInfo(strC));
        Map map = this.f20817i;
        Provider provider = (Provider) map.get(strC);
        if (provider == null) {
            Object obj = map.get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
            if (obj == null) {
                throw new IllegalArgumentException("Required value was null.".toString());
            }
            provider = (Provider) obj;
        }
        Object obj2 = provider.get();
        gi.k.l(obj2, "preferences[name]\n      …                  ).get()");
        return spaceInfo.setSpacePreferences((PreferenceDataSource) obj2).build();
    }

    @Override // com.honeyspace.common.di.HoneyGeneratedComponentManager
    public final Object generatedComponent(int i6) {
        HashMap map = this.f20822n;
        Integer numValueOf = Integer.valueOf(i6);
        Object objA = map.get(numValueOf);
        if (objA == null) {
            objA = a(i6);
            map.put(numValueOf, objA);
        }
        return (HoneySpaceComponent) objA;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20818j;
    }

    @Override // com.honeyspace.common.di.HoneyGeneratedComponentManager
    public final StateFlow getVersionState() {
        return this.f20820l;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.common.di.HoneyGeneratedComponentManager
    public final Object rebuildComponent(int i6, Continuation continuation) {
        f fVar;
        if (continuation instanceof f) {
            fVar = (f) continuation;
            int i10 = fVar.f20814j;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                fVar.f20814j = i10 - Integer.MIN_VALUE;
            } else {
                fVar = new f(this, continuation);
            }
        } else {
            fVar = new f(this, continuation);
        }
        Object obj = fVar.f20812h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = fVar.f20814j;
        if (i11 == 0) {
            uh.a.l0(obj);
            this.f20822n.put(Boxing.boxInt(i6), a(i6));
            HoneySpaceComponentVersion next = HoneySpaceComponentVersion.Companion.next();
            fVar.f20811e = this;
            fVar.f20814j = 1;
            if (this.f20819k.emit(next, fVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            this = fVar.f20811e;
            uh.a.l0(obj);
        }
        LogTagBuildersKt.info(this, "rebuildComponent " + this.f20819k.getValue());
        return n.f17980a;
    }
}
