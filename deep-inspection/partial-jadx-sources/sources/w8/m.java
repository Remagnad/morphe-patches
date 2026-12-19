package w8;

import android.graphics.Bitmap;
import com.honeyspace.data.db.IconDB;
import com.honeyspace.sdk.database.entity.IconData;

/* JADX INFO: loaded from: classes.dex */
public final class m extends f3.m {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24874d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o f24875e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ m(o oVar, IconDB iconDB, int i6) {
        super(iconDB, 0);
        this.f24874d = i6;
        this.f24875e = oVar;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24874d) {
            case 0:
                return "DELETE FROM `icon` WHERE `component_name` = ? AND `profile_id` = ?";
            default:
                return "UPDATE OR ABORT `icon` SET `component_name` = ?,`profile_id` = ?,`last_updated` = ?,`version` = ?,`icon` = ?,`icon_color` = ?,`label` = ?,`system_state` = ?,`theme` = ? WHERE `component_name` = ? AND `profile_id` = ?";
        }
    }

    @Override // f3.m
    public final /* bridge */ /* synthetic */ void i(k3.j jVar, Object obj) {
        switch (this.f24874d) {
            case 0:
                m(jVar, (IconData) obj);
                break;
            default:
                m(jVar, (IconData) obj);
                break;
        }
    }

    public final void m(k3.j jVar, IconData iconData) {
        switch (this.f24874d) {
            case 0:
                if (iconData.getComponentName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, iconData.getComponentName());
                }
                jVar.x(2, iconData.getProfileId());
                break;
            default:
                if (iconData.getComponentName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, iconData.getComponentName());
                }
                jVar.x(2, iconData.getProfileId());
                jVar.x(3, iconData.getLastUpdated());
                jVar.x(4, iconData.getVersion());
                oc.a aVar = this.f24875e.f24879c;
                Bitmap icon = iconData.getIcon();
                aVar.getClass();
                byte[] bArrB = oc.a.B(icon);
                if (bArrB == null) {
                    jVar.L(5);
                } else {
                    jVar.B(5, bArrB);
                }
                jVar.x(6, iconData.getIconColor());
                if (iconData.getLabel() == null) {
                    jVar.L(7);
                } else {
                    jVar.i(7, iconData.getLabel());
                }
                if (iconData.getSystemState() == null) {
                    jVar.L(8);
                } else {
                    jVar.i(8, iconData.getSystemState());
                }
                if (iconData.getTheme() == null) {
                    jVar.L(9);
                } else {
                    jVar.i(9, iconData.getTheme());
                }
                if (iconData.getComponentName() == null) {
                    jVar.L(10);
                } else {
                    jVar.i(10, iconData.getComponentName());
                }
                jVar.x(11, iconData.getProfileId());
                break;
        }
    }
}
