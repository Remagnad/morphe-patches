package di;

import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import ti.w;

/* JADX INFO: loaded from: classes2.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w f8892a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final GlobalSettingsDataSource f8893b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CoroutineDispatcher f8894c;

    @Inject
    public g(w wVar, GlobalSettingsDataSource globalSettingsDataSource, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(wVar, "dbHelper");
        gi.k.m(globalSettingsDataSource, "settingsDataSource");
        gi.k.m(coroutineDispatcher, "ioDispatcher");
        this.f8892a = wVar;
        this.f8893b = globalSettingsDataSource;
        this.f8894c = coroutineDispatcher;
    }
}
