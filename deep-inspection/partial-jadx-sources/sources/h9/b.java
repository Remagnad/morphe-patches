package h9;

import android.content.res.Configuration;
import android.util.Log;
import gi.k;
import java.util.Locale;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f12921a = "ConfigurationSource";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final MutableSharedFlow f12922b = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Locale f12923c;

    @Inject
    public b() {
    }

    public final void a(Configuration configuration) {
        k.m(configuration, "configuration");
        Log.i(this.f12921a, "onConfigurationChanged: " + configuration);
        Locale locale = configuration.getLocales().get(0);
        String languageTag = locale.toLanguageTag();
        Locale locale2 = this.f12923c;
        if (!k.d(languageTag, locale2 != null ? locale2.toLanguageTag() : null)) {
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new a(this, locale, null), 3, null);
        }
        this.f12923c = locale;
    }
}
