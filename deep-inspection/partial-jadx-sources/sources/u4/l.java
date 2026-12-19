package u4;

import android.content.ComponentName;
import android.os.Bundle;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.field.DisplayType;

/* JADX INFO: loaded from: classes.dex */
public final class l extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23616s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23617t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ComponentName f23618u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f23619v;
    public int w;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23616s = nVar;
        this.f23617t = bundle;
        this.f23619v = true;
        this.w = -1;
        this.f23638j = "delete_post_position_item";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23617t;
        if (bundle == null || !j()) {
            return -4;
        }
        ComponentName componentName = (ComponentName) bundle.getParcelable("component", ComponentName.class);
        this.f23618u = componentName;
        if (componentName == null) {
            k("component name is null");
            return -4;
        }
        int i6 = bundle.getInt("screenType", -1);
        this.w = i6;
        if (i6 == -1) {
            return -4;
        }
        this.f23619v = bundle.getBoolean("target_apps_screen", true);
        return 0;
    }

    @Override // u4.p
    public final void l() {
        PostPositionDataSource postPositionDataSource = ((n) this.f23616s).postPositionDataSource;
        if (postPositionDataSource == null) {
            gi.k.Z("postPositionDataSource");
            throw null;
        }
        ComponentName componentName = this.f23618u;
        if (componentName != null) {
            if (this.f23619v) {
                String strFlattenToShortString = componentName.flattenToShortString();
                gi.k.l(strFlattenToShortString, "it.flattenToShortString()");
                postPositionDataSource.deleteFromApps(strFlattenToShortString);
            } else if (this.w == DisplayType.MAIN.getValue()) {
                String strFlattenToShortString2 = componentName.flattenToShortString();
                gi.k.l(strFlattenToShortString2, "it.flattenToShortString()");
                postPositionDataSource.deleteFromHome(strFlattenToShortString2);
            } else {
                String strFlattenToShortString3 = componentName.flattenToShortString();
                gi.k.l(strFlattenToShortString3, "it.flattenToShortString()");
                postPositionDataSource.deleteFromFrontHome(strFlattenToShortString3);
            }
        }
    }
}
