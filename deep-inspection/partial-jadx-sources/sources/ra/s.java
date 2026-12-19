package ra;

import android.view.View;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LoggingConstants;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21555e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g0 f21556h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ s(g0 g0Var, int i6) {
        super(1);
        this.f21555e = i6;
        this.f21556h = g0Var;
    }

    public final void invoke(View view) {
        int i6 = this.f21555e;
        g0 g0Var = this.f21556h;
        switch (i6) {
            case 0:
                gi.k.m(view, LoggingConstants.VALUE_A);
                g0Var.p(view);
                break;
            default:
                gi.k.m(view, LoggingConstants.VALUE_A);
                g0Var.p(view);
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f21555e) {
            case 0:
                invoke((View) obj);
                break;
            case 1:
                invoke((View) obj);
                break;
            default:
                ((Boolean) obj).booleanValue();
                g0 g0Var = this.f21556h;
                g0Var.getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean("CleanUpPageAlert", false).apply();
                BuildersKt__Builders_commonKt.launch$default(g0Var.getHoneyPotScope(), null, null, new f0(g0Var, null), 3, null);
                break;
        }
        return nVar;
    }
}
