package f9;

import android.content.Context;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class k2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10608a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10609b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10610c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f10611d;

    @Inject
    public ClassicDexModeHelper dexModeHelper;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MutableSharedFlow f10612e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f10613f;

    @Inject
    public k2(@ApplicationContext Context context) {
        gi.k.m(context, "appContext");
        this.f10608a = context;
        this.f10609b = 1;
        this.f10610c = 3;
        this.f10612e = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    }

    public final boolean a() {
        if (this.f10608a.getSharedPreferences("pref_default", 0).getBoolean("branch_key_feature_disabled_state", false)) {
            return false;
        }
        return o.c();
    }

    public final void b(boolean z2) {
        this.f10608a.getSharedPreferences("pref_search_locations", 0).edit().putBoolean("BRANCH", z2).commit();
    }

    public final void c() {
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new h2(this, null), 3, null);
    }
}
