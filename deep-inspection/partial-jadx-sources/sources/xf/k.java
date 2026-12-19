package xf;

import android.content.res.Configuration;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySystemController;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p f25676e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f25677h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ CoroutineScope f25678i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Configuration f25679j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f25680k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f25681l;

    public k(p pVar, List list, CoroutineScope coroutineScope, Configuration configuration, int i6, boolean z2) {
        this.f25676e = pVar;
        this.f25677h = list;
        this.f25678i = coroutineScope;
        this.f25679j = configuration;
        this.f25680k = i6;
        this.f25681l = z2;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        if (zBooleanValue) {
            StringBuilder sb2 = new StringBuilder("configurationChanged() finished. postLoadingScreen=");
            final List list = this.f25677h;
            sb2.append(list);
            sb2.append(" ");
            sb2.append(zBooleanValue);
            String string = sb2.toString();
            p pVar = this.f25676e;
            LogTagBuildersKt.info(pVar, string);
            HoneySystemController systemController = pVar.getSystemController();
            final int i6 = this.f25680k;
            final boolean z2 = this.f25681l;
            final Configuration configuration = this.f25679j;
            systemController.runTheRest(new Runnable() { // from class: xf.j
                @Override // java.lang.Runnable
                public final void run() {
                    List list2 = list;
                    gi.k.m(list2, "$postLoadingScreen");
                    Configuration configuration2 = configuration;
                    gi.k.m(configuration2, "$newConfig");
                    Iterator it = list2.iterator();
                    while (it.hasNext()) {
                        ((HoneyScreen) it.next()).configurationChanged(configuration2, i6, z2);
                    }
                }
            });
            CoroutineScopeKt.cancel$default(this.f25678i, null, 1, null);
        }
        return mm.n.f17980a;
    }
}
