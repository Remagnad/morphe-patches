package ja;

import com.sec.android.app.launcher.plugins.monetize.Monetize;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements Monetize.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f15152a;

    public a(d dVar) {
        this.f15152a = dVar;
    }

    @Override // com.sec.android.app.launcher.plugins.monetize.Monetize.Callback
    public final void setEnabled(boolean z2) {
    }

    @Override // com.sec.android.app.launcher.plugins.monetize.Monetize.Callback
    public final void showBadge(boolean z2) {
        d dVar = this.f15152a;
        BuildersKt__Builders_commonKt.launch$default(dVar.f15160h, null, null, new b(dVar, z2, null), 3, null);
    }
}
