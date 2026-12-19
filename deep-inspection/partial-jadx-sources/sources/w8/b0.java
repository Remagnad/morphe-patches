package w8;

import android.graphics.Bitmap;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends f3.m {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24806d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ c0 f24807e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b0(c0 c0Var, f3.d0 d0Var, int i6) {
        super(d0Var, 0);
        this.f24806d = i6;
        this.f24807e = c0Var;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24806d) {
            case 0:
                return "DELETE FROM `item` WHERE `id` = ?";
            case 1:
                return "DELETE FROM `item_group` WHERE `id` = ?";
            case 2:
                return "DELETE FROM `multi_display_position` WHERE `id` = ?";
            case 3:
                return "UPDATE OR ABORT `item` SET `id` = ?,`type` = ?,`title` = ?,`intent` = ?,`component` = ?,`app_widget_id` = ?,`icon` = ?,`icon_package` = ?,`icon_resource` = ?,`options` = ?,`color` = ?,`profile_id` = ?,`restored` = ?,`hidden` = ?,`spanX` = ?,`spanY` = ?,`rank` = ?,`item_position` = ?,`position_x` = ?,`position_y` = ?,`container_type` = ?,`container_id` = ?,`alpha` = ?,`scale` = ?,`angle` = ?,`reference_package_name` = ?,`extend_style` = ? WHERE `id` = ?";
            case 4:
                return "UPDATE OR ABORT `item_group` SET `id` = ?,`type` = ?,`container_id` = ?,`item_group_position` = ?,`grid_x` = ?,`grid_y` = ?,`rank` = ?,`display_type` = ?,`background` = ?,`arrangement` = ?,`alpha` = ?,`scale` = ?,`angle` = ?,`reference_package_name` = ?,`extend_style` = ? WHERE `id` = ?";
            default:
                return "UPDATE OR ABORT `multi_display_position` SET `id` = ?,`item_id` = ?,`display_type` = ?,`container_type` = ?,`container_id` = ?,`position_x` = ?,`position_y` = ?,`rank` = ? WHERE `id` = ?";
        }
    }

    @Override // f3.m
    public final /* bridge */ /* synthetic */ void i(k3.j jVar, Object obj) {
        switch (this.f24806d) {
            case 0:
                m(jVar, (ItemData) obj);
                break;
            case 1:
                n(jVar, (ItemGroupData) obj);
                break;
            case 2:
                o(jVar, (MultiDisplayPosition) obj);
                break;
            case 3:
                m(jVar, (ItemData) obj);
                break;
            case 4:
                n(jVar, (ItemGroupData) obj);
                break;
            default:
                o(jVar, (MultiDisplayPosition) obj);
                break;
        }
    }

    public final void m(k3.j jVar, ItemData itemData) {
        switch (this.f24806d) {
            case 0:
                jVar.x(1, itemData.getId());
                break;
            default:
                jVar.x(1, itemData.getId());
                c0 c0Var = this.f24807e;
                y yVar = (y) c0Var.f24813e;
                ItemType type = itemData.getType();
                yVar.getClass();
                gi.k.m(type, "value");
                String value = type.getValue();
                if (value == null) {
                    jVar.L(2);
                } else {
                    jVar.i(2, value);
                }
                if (itemData.getTitle() == null) {
                    jVar.L(3);
                } else {
                    jVar.i(3, itemData.getTitle());
                }
                if (itemData.getIntent() == null) {
                    jVar.L(4);
                } else {
                    jVar.i(4, itemData.getIntent());
                }
                if (itemData.getComponent() == null) {
                    jVar.L(5);
                } else {
                    jVar.i(5, itemData.getComponent());
                }
                jVar.x(6, itemData.getAppWidgetId());
                oc.a aVar = (oc.a) c0Var.f24814f;
                Bitmap icon = itemData.getIcon();
                aVar.getClass();
                byte[] bArrB = oc.a.B(icon);
                if (bArrB == null) {
                    jVar.L(7);
                } else {
                    jVar.B(7, bArrB);
                }
                if (itemData.getIconPackage() == null) {
                    jVar.L(8);
                } else {
                    jVar.i(8, itemData.getIconPackage());
                }
                if (itemData.getIconResource() == null) {
                    jVar.L(9);
                } else {
                    jVar.i(9, itemData.getIconResource());
                }
                jVar.x(10, itemData.getOptions());
                jVar.x(11, itemData.getColor());
                jVar.x(12, itemData.getProfileId());
                jVar.x(13, itemData.getRestored());
                y yVar2 = (y) c0Var.f24813e;
                HiddenType hidden = itemData.getHidden();
                yVar2.getClass();
                gi.k.m(hidden, "value");
                jVar.x(14, hidden.getValue());
                jVar.x(15, itemData.getSpanX());
                jVar.x(16, itemData.getSpanY());
                jVar.x(17, itemData.getRank());
                HoneyPositionData positionData = itemData.getPositionData();
                yVar2.getClass();
                jVar.i(18, y.c(positionData));
                jVar.x(19, itemData.getPositionX());
                jVar.x(20, itemData.getPositionY());
                ContainerType containerType = itemData.getContainerType();
                yVar2.getClass();
                jVar.x(21, y.a(containerType));
                jVar.x(22, itemData.getContainerId());
                jVar.p(23, itemData.getAlpha());
                jVar.p(24, itemData.getScale());
                jVar.p(25, itemData.getAngle());
                if (itemData.getRefPackageName() == null) {
                    jVar.L(26);
                } else {
                    jVar.i(26, itemData.getRefPackageName());
                }
                jVar.x(27, itemData.getExtendStyle());
                jVar.x(28, itemData.getId());
                break;
        }
    }

    public final void n(k3.j jVar, ItemGroupData itemGroupData) {
        switch (this.f24806d) {
            case 1:
                jVar.x(1, itemGroupData.getId());
                break;
            default:
                jVar.x(1, itemGroupData.getId());
                if (itemGroupData.getType() == null) {
                    jVar.L(2);
                } else {
                    jVar.i(2, itemGroupData.getType());
                }
                jVar.x(3, itemGroupData.getContainerId());
                c0 c0Var = this.f24807e;
                y yVar = (y) c0Var.f24813e;
                HoneyPositionData positionData = itemGroupData.getPositionData();
                yVar.getClass();
                jVar.i(4, y.c(positionData));
                jVar.x(5, itemGroupData.getGridX());
                jVar.x(6, itemGroupData.getGridY());
                jVar.x(7, itemGroupData.getRank());
                y yVar2 = (y) c0Var.f24813e;
                DisplayType displayType = itemGroupData.getDisplayType();
                yVar2.getClass();
                jVar.x(8, y.b(displayType));
                oc.a aVar = (oc.a) c0Var.f24814f;
                Bitmap background = itemGroupData.getBackground();
                aVar.getClass();
                byte[] bArrB = oc.a.B(background);
                if (bArrB == null) {
                    jVar.L(9);
                } else {
                    jVar.B(9, bArrB);
                }
                jVar.x(10, itemGroupData.getArrangement());
                jVar.p(11, itemGroupData.getAlpha());
                jVar.p(12, itemGroupData.getScale());
                jVar.p(13, itemGroupData.getAngle());
                if (itemGroupData.getRefPackageName() == null) {
                    jVar.L(14);
                } else {
                    jVar.i(14, itemGroupData.getRefPackageName());
                }
                jVar.x(15, itemGroupData.getExtendStyle());
                jVar.x(16, itemGroupData.getId());
                break;
        }
    }

    public final void o(k3.j jVar, MultiDisplayPosition multiDisplayPosition) {
        switch (this.f24806d) {
            case 2:
                jVar.x(1, multiDisplayPosition.getId());
                break;
            default:
                jVar.x(1, multiDisplayPosition.getId());
                jVar.x(2, multiDisplayPosition.getItemId());
                c0 c0Var = this.f24807e;
                y yVar = (y) c0Var.f24813e;
                DisplayType displayType = multiDisplayPosition.getDisplayType();
                yVar.getClass();
                jVar.x(3, y.b(displayType));
                y yVar2 = (y) c0Var.f24813e;
                ContainerType containerType = multiDisplayPosition.getContainerType();
                yVar2.getClass();
                jVar.x(4, y.a(containerType));
                jVar.x(5, multiDisplayPosition.getContainerId());
                jVar.x(6, multiDisplayPosition.getPositionX());
                jVar.x(7, multiDisplayPosition.getPositionY());
                jVar.x(8, multiDisplayPosition.getRank());
                jVar.x(9, multiDisplayPosition.getId());
                break;
        }
    }
}
