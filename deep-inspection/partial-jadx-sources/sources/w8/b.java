package w8;

import android.graphics.Bitmap;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;

/* JADX INFO: loaded from: classes.dex */
public final class b extends f3.m {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24804d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ d f24805e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(d dVar, f3.d0 d0Var, int i6) {
        super(d0Var, 0);
        this.f24804d = i6;
        this.f24805e = dVar;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24804d) {
            case 0:
                return "UPDATE OR ABORT `item` SET `id` = ?,`type` = ?,`title` = ?,`intent` = ?,`component` = ?,`app_widget_id` = ?,`icon` = ?,`icon_package` = ?,`icon_resource` = ?,`options` = ?,`color` = ?,`profile_id` = ?,`restored` = ?,`hidden` = ?,`spanX` = ?,`spanY` = ?,`rank` = ?,`item_position` = ?,`position_x` = ?,`position_y` = ?,`container_type` = ?,`container_id` = ?,`alpha` = ?,`scale` = ?,`angle` = ?,`reference_package_name` = ?,`extend_style` = ? WHERE `id` = ?";
            default:
                return "UPDATE OR ABORT `item_group` SET `id` = ?,`type` = ?,`container_id` = ?,`item_group_position` = ?,`grid_x` = ?,`grid_y` = ?,`rank` = ?,`display_type` = ?,`background` = ?,`arrangement` = ?,`alpha` = ?,`scale` = ?,`angle` = ?,`reference_package_name` = ?,`extend_style` = ? WHERE `id` = ?";
        }
    }

    @Override // f3.m
    public final void i(k3.j jVar, Object obj) {
        int i6 = this.f24804d;
        d dVar = this.f24805e;
        switch (i6) {
            case 0:
                ItemData itemData = (ItemData) obj;
                jVar.x(1, itemData.getId());
                y yVar = (y) dVar.f24830e;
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
                oc.a aVar = (oc.a) dVar.f24831f;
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
                y yVar2 = (y) dVar.f24830e;
                HiddenType hidden = itemData.getHidden();
                yVar2.getClass();
                gi.k.m(hidden, "value");
                jVar.x(14, hidden.getValue());
                jVar.x(15, itemData.getSpanX());
                jVar.x(16, itemData.getSpanY());
                jVar.x(17, itemData.getRank());
                y yVar3 = (y) dVar.f24830e;
                HoneyPositionData positionData = itemData.getPositionData();
                yVar3.getClass();
                jVar.i(18, y.c(positionData));
                jVar.x(19, itemData.getPositionX());
                jVar.x(20, itemData.getPositionY());
                y yVar4 = (y) dVar.f24830e;
                ContainerType containerType = itemData.getContainerType();
                yVar4.getClass();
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
            default:
                ItemGroupData itemGroupData = (ItemGroupData) obj;
                jVar.x(1, itemGroupData.getId());
                if (itemGroupData.getType() == null) {
                    jVar.L(2);
                } else {
                    jVar.i(2, itemGroupData.getType());
                }
                jVar.x(3, itemGroupData.getContainerId());
                y yVar5 = (y) dVar.f24830e;
                HoneyPositionData positionData2 = itemGroupData.getPositionData();
                yVar5.getClass();
                jVar.i(4, y.c(positionData2));
                jVar.x(5, itemGroupData.getGridX());
                jVar.x(6, itemGroupData.getGridY());
                jVar.x(7, itemGroupData.getRank());
                y yVar6 = (y) dVar.f24830e;
                DisplayType displayType = itemGroupData.getDisplayType();
                yVar6.getClass();
                jVar.x(8, y.b(displayType));
                oc.a aVar2 = (oc.a) dVar.f24831f;
                Bitmap background = itemGroupData.getBackground();
                aVar2.getClass();
                byte[] bArrB2 = oc.a.B(background);
                if (bArrB2 == null) {
                    jVar.L(9);
                } else {
                    jVar.B(9, bArrB2);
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
}
