package q4;

import androidx.lifecycle.LifecycleOwnerKt;
import com.android.homescreen.settings.AboutPageActivity;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class d extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20513e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AboutPageActivity f20514h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(AboutPageActivity aboutPageActivity, int i6) {
        super(0);
        this.f20513e = i6;
        this.f20514h = aboutPageActivity;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f20513e;
        AboutPageActivity aboutPageActivity = this.f20514h;
        switch (i6) {
            case 0:
                BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(aboutPageActivity), null, null, new c(aboutPageActivity, null), 3, null);
                return mm.n.f17980a;
            default:
                return aboutPageActivity.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
        }
    }
}
