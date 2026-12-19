package f9;

import android.content.Context;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10712a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final MutableSharedFlow f10713b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final MutableSharedFlow f10714c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final MutableSharedFlow f10715d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MutableSharedFlow f10716e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final MutableSharedFlow f10717f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final MutableSharedFlow f10718g;

    @Inject
    public t0(@ApplicationContext Context context) {
        gi.k.m(context, "appContext");
        this.f10712a = context;
        this.f10713b = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f10714c = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f10715d = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f10716e = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f10717f = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f10718g = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    }

    public final boolean a() {
        return this.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_app_options_searches", true);
    }

    public final boolean b() {
        return this.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_downloads_screenshots", true);
    }

    public final boolean c() {
        return this.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_search_history", true);
    }

    public final boolean d() {
        return this.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_search_suggestions", true);
    }

    public final boolean e() {
        return this.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_suggested_settings", true);
    }

    public final boolean f() {
        return this.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_suggestion_apps", true);
    }

    public final void g(boolean z2) {
        this.f10712a.getSharedPreferences("pref_default", 0).edit().putBoolean("show_app_options_searches", z2).commit();
    }

    public final void h(boolean z2) {
        this.f10712a.getSharedPreferences("pref_default", 0).edit().putBoolean("show_downloads_screenshots", z2).commit();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new n0(this, z2, null), 3, null);
    }

    public final void i(boolean z2) {
        this.f10712a.getSharedPreferences("pref_default", 0).edit().putBoolean("show_hidden_apps", z2).commit();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new o0(this, z2, null), 3, null);
    }

    public final void j(boolean z2) {
        this.f10712a.getSharedPreferences("pref_default", 0).edit().putBoolean("show_hot_words", z2).commit();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new p0(this, z2, null), 3, null);
    }

    public final void k(boolean z2) {
        this.f10712a.getSharedPreferences("pref_default", 0).edit().putBoolean("show_search_history", z2).commit();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new q0(this, z2, null), 3, null);
    }

    public final void l(boolean z2) {
        this.f10712a.getSharedPreferences("pref_default", 0).edit().putBoolean("show_search_suggestions", z2).commit();
    }

    public final void m(boolean z2) {
        this.f10712a.getSharedPreferences("pref_default", 0).edit().putBoolean("show_suggested_settings", z2).commit();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new r0(this, z2, null), 3, null);
    }

    public final void n(boolean z2) {
        this.f10712a.getSharedPreferences("pref_default", 0).edit().putBoolean("show_suggestion_apps", z2).commit();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new s0(this, z2, null), 3, null);
    }
}
