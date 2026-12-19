package w8;

import android.graphics.Bitmap;
import com.honeyspace.sdk.database.entity.DenyIconData;
import com.honeyspace.sdk.database.entity.IconData;
import com.honeyspace.sdk.database.entity.SpaceData;

/* JADX INFO: loaded from: classes.dex */
public final class e extends f3.m {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24840d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f24841e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(Object obj, f3.d0 d0Var, int i6) {
        super(d0Var, 1);
        this.f24840d = i6;
        this.f24841e = obj;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24840d) {
            case 0:
                return "INSERT OR REPLACE INTO `denylist` (`component_name`,`icon`,`label`) VALUES (?,?,?)";
            case 1:
                return "INSERT OR REPLACE INTO `icon` (`component_name`,`profile_id`,`last_updated`,`version`,`icon`,`icon_color`,`label`,`system_state`,`theme`) VALUES (?,?,?,?,?,?,?,?,?)";
            case 2:
                return "INSERT OR ABORT INTO `space` (`db_name`,`title`,`unique_key`,`package_name`) VALUES (?,?,?,?)";
            case 3:
                return "INSERT OR REPLACE INTO `tasklock` (`lock_id`,`affinity_name`) VALUES (?,?)";
            case 4:
                return "INSERT OR REPLACE INTO `item` (`id`,`container_id`,`type`,`position`,`component_name`,`user_id`,`label`,`color_index`,`options`,`intent`) VALUES (nullif(?, 0),?,?,?,?,?,?,?,?,?)";
            default:
                return "INSERT OR REPLACE INTO `apps` (`packageName`,`userId`,`count`,`lastUpdate`,`id`) VALUES (?,?,?,?,nullif(?, 0))";
        }
    }

    @Override // f3.m
    public final void i(k3.j jVar, Object obj) {
        int i6 = this.f24840d;
        Object obj2 = this.f24841e;
        switch (i6) {
            case 0:
                DenyIconData denyIconData = (DenyIconData) obj;
                if (denyIconData.getComponentName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, denyIconData.getComponentName());
                }
                oc.a aVar = (oc.a) ((h) obj2).f24856j;
                Bitmap icon = denyIconData.getIcon();
                aVar.getClass();
                byte[] bArrB = oc.a.B(icon);
                if (bArrB == null) {
                    jVar.L(2);
                } else {
                    jVar.B(2, bArrB);
                }
                if (denyIconData.getLabel() != null) {
                    jVar.i(3, denyIconData.getLabel());
                } else {
                    jVar.L(3);
                }
                break;
            case 1:
                IconData iconData = (IconData) obj;
                if (iconData.getComponentName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, iconData.getComponentName());
                }
                jVar.x(2, iconData.getProfileId());
                jVar.x(3, iconData.getLastUpdated());
                jVar.x(4, iconData.getVersion());
                oc.a aVar2 = ((o) obj2).f24879c;
                Bitmap icon2 = iconData.getIcon();
                aVar2.getClass();
                byte[] bArrB2 = oc.a.B(icon2);
                if (bArrB2 == null) {
                    jVar.L(5);
                } else {
                    jVar.B(5, bArrB2);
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
                if (iconData.getTheme() != null) {
                    jVar.i(9, iconData.getTheme());
                } else {
                    jVar.L(9);
                }
                break;
            case 2:
                SpaceData spaceData = (SpaceData) obj;
                if (spaceData.getDbName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, spaceData.getDbName());
                }
                if (spaceData.getTitle() == null) {
                    jVar.L(2);
                } else {
                    jVar.i(2, spaceData.getTitle());
                }
                if (spaceData.getUniqueKey() == null) {
                    jVar.L(3);
                } else {
                    jVar.i(3, spaceData.getUniqueKey());
                }
                if (spaceData.getPackageName() != null) {
                    jVar.i(4, spaceData.getPackageName());
                } else {
                    jVar.L(4);
                }
                break;
            case 3:
                ee.c cVar = (ee.c) obj;
                String str = cVar.f9711a;
                if (str == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, str);
                }
                String str2 = cVar.f9712b;
                if (str2 != null) {
                    jVar.i(2, str2);
                } else {
                    jVar.L(2);
                }
                break;
            case 4:
                ui.i iVar = (ui.i) obj;
                jVar.x(1, iVar.f24123a);
                jVar.x(2, iVar.f24124b);
                jVar.x(3, iVar.f24125c);
                jVar.x(4, iVar.f24126d);
                String str3 = iVar.f24127e;
                if (str3 == null) {
                    jVar.L(5);
                } else {
                    jVar.i(5, str3);
                }
                jVar.x(6, iVar.f24128f);
                String str4 = iVar.f24129g;
                if (str4 == null) {
                    jVar.L(7);
                } else {
                    jVar.i(7, str4);
                }
                jVar.x(8, iVar.f24130h);
                jVar.x(9, iVar.f24131i);
                String str5 = iVar.f24132j;
                if (str5 != null) {
                    jVar.i(10, str5);
                } else {
                    jVar.L(10);
                }
                break;
            default:
                mk.c cVar2 = (mk.c) obj;
                String str6 = cVar2.f17915a;
                if (str6 == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, str6);
                }
                jVar.x(2, cVar2.f17916b);
                jVar.x(3, cVar2.f17917c);
                jVar.x(4, cVar2.f17918d);
                jVar.x(5, cVar2.f17919e);
                break;
        }
    }
}
