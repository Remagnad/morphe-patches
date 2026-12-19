package u4;

import android.content.ComponentName;
import android.graphics.Point;
import android.os.Bundle;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.PostPositionAppsData;
import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import com.honeyspace.sdk.database.field.DisplayType;

/* JADX INFO: loaded from: classes.dex */
public final class g extends p {
    public boolean A;
    public int B;
    public int C;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23574s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23575t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ComponentName f23576u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f23577v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f23578x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public String f23579y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f23580z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23574s = nVar;
        this.f23575t = bundle;
        this.f23577v = -1;
        this.w = -1;
        this.f23578x = -1;
        this.f23579y = "";
        this.f23580z = true;
        this.A = true;
        this.B = -1;
        this.C = -1;
        this.f23638j = "add_post_position_item";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23575t;
        if (bundle == null || !j()) {
            return -4;
        }
        ComponentName componentName = (ComponentName) bundle.getParcelable("component", ComponentName.class);
        this.f23576u = componentName;
        if (componentName == null) {
            k("component name is null");
            return -4;
        }
        this.f23577v = bundle.getInt("page", -1);
        this.B = bundle.getInt("screenType", -1);
        int i6 = bundle.getInt(SALogging.Constants.Detail.KEY_TYPE, -1);
        this.C = i6;
        if (this.f23577v == -1 || this.B == -1 || i6 == -1) {
            return -4;
        }
        Point point = (Point) bundle.getParcelable("coordination_position", Point.class);
        if (this.f23577v != -1 && point != null) {
            this.w = point.x;
            this.f23578x = point.y;
        }
        this.A = bundle.getBoolean("target_apps_screen", true);
        String string = bundle.getString("folder_name", "");
        gi.k.l(string, "param.getString(KEY_FOLDER_NAME, \"\")");
        this.f23579y = string;
        this.f23580z = bundle.getBoolean("preloaded_folder", true);
        return 0;
    }

    @Override // u4.p
    public final void l() {
        PostPositionDataSource postPositionDataSource = ((n) this.f23574s).postPositionDataSource;
        if (postPositionDataSource == null) {
            gi.k.Z("postPositionDataSource");
            throw null;
        }
        ComponentName componentName = this.f23576u;
        if (componentName != null) {
            if (this.A) {
                String strFlattenToShortString = componentName.flattenToShortString();
                gi.k.l(strFlattenToShortString, "it.flattenToShortString()");
                postPositionDataSource.insert(new PostPositionAppsData(strFlattenToShortString, this.f23580z, this.f23579y, this.f23577v, false, 16, null));
            } else if (this.B == DisplayType.MAIN.getValue()) {
                String strFlattenToShortString2 = componentName.flattenToShortString();
                gi.k.l(strFlattenToShortString2, "it.flattenToShortString()");
                postPositionDataSource.insert(new PostPositionHomeData(strFlattenToShortString2, this.C, true, this.f23579y, false, false, this.f23577v, this.w, this.f23578x, 0, 0, null, null, false, 15920, null));
            } else {
                String strFlattenToShortString3 = componentName.flattenToShortString();
                gi.k.l(strFlattenToShortString3, "it.flattenToShortString()");
                postPositionDataSource.insert(new PostPositionFrontHomeData(strFlattenToShortString3, this.C, true, this.f23579y, false, false, this.f23577v, this.w, this.f23578x, 0, 0, null, null, false, 15920, null));
            }
        }
    }
}
