package t4;

import android.content.Context;
import com.android.launcher3.LauncherFacadeProviderID;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.EntryPointAccessors;
import f3.b0;
import gl.t;
import javax.inject.Provider;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class d extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22747e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LauncherFacadeProviderID f22748h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(LauncherFacadeProviderID launcherFacadeProviderID, int i6) {
        super(0);
        this.f22747e = i6;
        this.f22748h = launcherFacadeProviderID;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f22747e;
        LauncherFacadeProviderID launcherFacadeProviderID = this.f22748h;
        switch (i6) {
            case 0:
                Context context = launcherFacadeProviderID.getContext();
                gi.k.j(context);
                return ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(context.getApplicationContext(), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
            case 1:
                EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
                Context context2 = launcherFacadeProviderID.getContext();
                gi.k.j(context2);
                Context applicationContext = context2.getApplicationContext();
                gi.k.l(applicationContext, "context!!.applicationContext");
                return (v4.b) ((t) ((v4.a) EntryPointAccessors.fromApplication(applicationContext, v4.a.class))).Z.get();
            case 2:
                Context contextRequireContext = launcherFacadeProviderID.requireContext();
                gi.k.l(contextRequireContext, "requireContext()");
                b0 b0VarR = k9.c.r(contextRequireContext, SpaceDB.class, "OneUI.db");
                b0VarR.b();
                return (SpaceDB) b0VarR.a();
            default:
                EntryPointAccessors entryPointAccessors2 = EntryPointAccessors.INSTANCE;
                Context context3 = launcherFacadeProviderID.getContext();
                gi.k.j(context3);
                Context applicationContext2 = context3.getApplicationContext();
                gi.k.l(applicationContext2, "context!!.applicationContext");
                Object obj = ((t) ((j8.b) EntryPointAccessors.fromApplication(applicationContext2, j8.b.class))).l0().get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
                if (obj != null) {
                    return (PreferenceDataSource) ((Provider) obj).get();
                }
                throw new IllegalArgumentException("Required value was null.".toString());
        }
    }
}
