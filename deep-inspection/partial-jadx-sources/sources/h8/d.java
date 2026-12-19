package h8;

import com.honeyspace.sdk.HoneySharedData;
import java.util.Map;
import javax.inject.Inject;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class d implements HoneySharedData {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map f12822a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Map f12823b;

    @Inject
    public d(Map<String, MutableSharedFlow<?>> map, Map<String, MutableStateFlow<?>> map2) {
        gi.k.m(map, "honeySharedEvents");
        gi.k.m(map2, "honeySharedStates");
        this.f12822a = map;
        this.f12823b = map2;
    }

    @Override // com.honeyspace.sdk.HoneySharedData
    public final Map getSharedEvents() {
        return this.f12822a;
    }

    @Override // com.honeyspace.sdk.HoneySharedData
    public final Map getSharedStates() {
        return this.f12823b;
    }
}
