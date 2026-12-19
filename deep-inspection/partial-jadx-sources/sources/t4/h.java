package t4;

import android.content.Context;
import com.android.launcher3.SearchIndexProvider;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.DeviceStatusSource;
import dagger.hilt.EntryPoints;
import gl.t;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class h extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22753e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchIndexProvider f22754h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h(SearchIndexProvider searchIndexProvider, int i6) {
        super(0);
        this.f22753e = i6;
        this.f22754h = searchIndexProvider;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f22753e;
        SearchIndexProvider searchIndexProvider = this.f22754h;
        switch (i6) {
            case 0:
                Context context = searchIndexProvider.getContext();
                gi.k.j(context);
                return (CoroutineScope) ((t) ((j) EntryPoints.get(context.getApplicationContext(), j.class))).f12498l.get();
            case 1:
                Context context2 = searchIndexProvider.getContext();
                gi.k.j(context2);
                return (DeviceStatusSource) ((t) ((j) EntryPoints.get(context2.getApplicationContext(), j.class))).w.get();
            case 2:
                Context context3 = searchIndexProvider.getContext();
                gi.k.j(context3);
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context3), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            default:
                Context context4 = searchIndexProvider.getContext();
                gi.k.j(context4);
                return (q8.k) ((t) ((j) EntryPoints.get(context4.getApplicationContext(), j.class))).f12530t.get();
        }
    }
}
