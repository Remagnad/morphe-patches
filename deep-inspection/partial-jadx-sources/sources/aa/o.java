package aa;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import o9.b0;
import o9.c0;
import o9.k0;
import o9.r;
import o9.v;

/* JADX INFO: loaded from: classes.dex */
public final class o extends p {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f294l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final r f295m;

    public o(k0 k0Var, int i6) {
        this.f294l = i6;
        if (i6 != 1) {
            gi.k.m(k0Var, "searchDataManager");
            this.f295m = k0Var;
            i9.c.f14208e.i(SALogging.Constants.Event.LAUNCH_SECOND_APP, "INPUT_TEXT");
        } else {
            gi.k.m(k0Var, "searchDataManager");
            this.f295m = k0Var;
            i9.c.f14208e.i(SALogging.Constants.Event.LAUNCH_WIDGET, "RESULT_ALL");
        }
    }

    @Override // aa.p
    public final void b(String str) {
        int i6 = this.f294l;
        r rVar = this.f295m;
        switch (i6) {
            case 0:
                gi.k.m(str, "keyword");
                LogTagBuildersKt.info(this, "InputState: onSearch");
                k0 k0Var = (k0) rVar;
                k0Var.getClass();
                k0Var.e();
                k0Var.f18693r = 1;
                int length = str.length();
                CoroutineScope coroutineScope = k0Var.f18687l;
                LogTagBuildersKt.info(k0Var, "loadLightSearch: " + length + " " + coroutineScope + " " + (coroutineScope != null ? Boolean.valueOf(CoroutineScopeKt.isActive(coroutineScope)) : null));
                CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));
                k0Var.f18687l = CoroutineScope;
                if (CoroutineScope != null) {
                    BuildersKt__Builders_commonKt.launch$default(CoroutineScope, null, null, new c0(k0Var, str, null), 3, null);
                }
                break;
            default:
                gi.k.m(str, "keyword");
                LogTagBuildersKt.info(this, "ResultState: onSearch");
                k0 k0Var2 = (k0) rVar;
                k0Var2.getClass();
                int length2 = str.length();
                CoroutineScope coroutineScope2 = k0Var2.f18687l;
                LogTagBuildersKt.info(k0Var2, "loadFullSearch: " + length2 + " " + coroutineScope2 + " " + (coroutineScope2 != null ? Boolean.valueOf(CoroutineScopeKt.isActive(coroutineScope2)) : null));
                if (k0Var2.f18693r != 0) {
                    CoroutineScope coroutineScope3 = k0Var2.f18687l;
                    if (coroutineScope3 != null) {
                        BuildersKt__Builders_commonKt.launch$default(coroutineScope3, null, null, new v(k0Var2, str, null), 3, null);
                    }
                } else {
                    k0Var2.e();
                    CoroutineScope CoroutineScope2 = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));
                    k0Var2.f18691p = new g9.v(k0Var2.f18682e, k0Var2.f18686k, CoroutineScope2, k0Var2.f18685j);
                    k0Var2.f18687l = CoroutineScope2;
                    k0Var2.f18693r = 2;
                    BuildersKt__Builders_commonKt.launch$default(CoroutineScope2, null, null, new b0(k0Var2, str, null), 3, null);
                }
                break;
        }
    }
}
