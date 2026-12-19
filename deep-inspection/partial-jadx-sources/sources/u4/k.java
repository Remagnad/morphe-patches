package u4;

import android.os.Binder;
import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes.dex */
public final class k extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23610s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f23611t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(n nVar, String str, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23610s = nVar;
        this.f23611t = str;
        this.f23638j = "appWidgetReset";
        this.f23642n = 1;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        int callingUid = Binder.getCallingUid();
        q qVar = this.f23610s;
        boolean zD = gi.k.d(((n) qVar).f23623e.getPackageManager().getNameForUid(callingUid), "com.tmobile.dm.cm");
        Bundle bundle = this.f23644p;
        if (zD || gi.k.d(((n) qVar).f23623e.getPackageManager().getNameForUid(callingUid), "com.sprint.w.installer")) {
            LogTagBuildersKt.info(this, "LauncherFacade Calling uid either content manager or MCM");
            bundle.putString(this.f23611t, "SUCCESS");
        }
        return bundle;
    }

    @Override // u4.p
    public final void l() {
        ((gl.q) ((v0) ((n) this.f23610s).f23627k.getValue())).getHoneyAppWidgetHostHolder().getCurrentHost().startListening();
    }
}
