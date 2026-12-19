package w8;

import com.honeyspace.sdk.database.entity.PostPositionAppsData;
import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.entity.PostPositionHomeData;

/* JADX INFO: loaded from: classes.dex */
public final class w extends f3.m {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f24899d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ w(f3.d0 d0Var, int i6) {
        super(d0Var, 0);
        this.f24899d = i6;
    }

    @Override // k.d
    public final String e() {
        switch (this.f24899d) {
            case 0:
                return "UPDATE OR ABORT `apps` SET `component_name` = ?,`is_preloaded_folder` = ?,`folder_name` = ?,`page_index` = ?,`result_state` = ? WHERE `component_name` = ?";
            case 1:
                return "UPDATE OR ABORT `home` SET `component_name` = ?,`item_type` = ?,`is_preloaded_folder` = ?,`folder_name` = ?,`is_new_page_needed` = ?,`is_replaceable` = ?,`page_index` = ?,`cell_x` = ?,`cell_y` = ?,`span_x` = ?,`span_y` = ?,`shortcut_title` = ?,`shortcut_icon` = ?,`result_state` = ? WHERE `component_name` = ?";
            default:
                return "UPDATE OR ABORT `frontHome` SET `component_name` = ?,`item_type` = ?,`is_preloaded_folder` = ?,`folder_name` = ?,`is_new_page_needed` = ?,`is_replaceable` = ?,`page_index` = ?,`cell_x` = ?,`cell_y` = ?,`span_x` = ?,`span_y` = ?,`shortcut_title` = ?,`shortcut_icon` = ?,`result_state` = ? WHERE `component_name` = ?";
        }
    }

    @Override // f3.m
    public final void i(k3.j jVar, Object obj) {
        switch (this.f24899d) {
            case 0:
                PostPositionAppsData postPositionAppsData = (PostPositionAppsData) obj;
                if (postPositionAppsData.getComponentName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, postPositionAppsData.getComponentName());
                }
                jVar.x(2, postPositionAppsData.isPreloadedFolder() ? 1L : 0L);
                if (postPositionAppsData.getFolderName() == null) {
                    jVar.L(3);
                } else {
                    jVar.i(3, postPositionAppsData.getFolderName());
                }
                jVar.x(4, postPositionAppsData.getPageIndex());
                jVar.x(5, postPositionAppsData.getResultState() ? 1L : 0L);
                if (postPositionAppsData.getComponentName() != null) {
                    jVar.i(6, postPositionAppsData.getComponentName());
                } else {
                    jVar.L(6);
                }
                break;
            case 1:
                PostPositionHomeData postPositionHomeData = (PostPositionHomeData) obj;
                if (postPositionHomeData.getComponentName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, postPositionHomeData.getComponentName());
                }
                jVar.x(2, postPositionHomeData.getItemType());
                jVar.x(3, postPositionHomeData.isPreloadedFolder() ? 1L : 0L);
                if (postPositionHomeData.getFolderName() == null) {
                    jVar.L(4);
                } else {
                    jVar.i(4, postPositionHomeData.getFolderName());
                }
                jVar.x(5, postPositionHomeData.isNewPageNeeded() ? 1L : 0L);
                jVar.x(6, postPositionHomeData.isReplaceable() ? 1L : 0L);
                jVar.x(7, postPositionHomeData.getPageIndex());
                jVar.x(8, postPositionHomeData.getCellX());
                jVar.x(9, postPositionHomeData.getCellY());
                jVar.x(10, postPositionHomeData.getSpanX());
                jVar.x(11, postPositionHomeData.getSpanY());
                if (postPositionHomeData.getShortcutTitle() == null) {
                    jVar.L(12);
                } else {
                    jVar.i(12, postPositionHomeData.getShortcutTitle());
                }
                if (postPositionHomeData.getShortcutIcon() == null) {
                    jVar.L(13);
                } else {
                    jVar.B(13, postPositionHomeData.getShortcutIcon());
                }
                jVar.x(14, postPositionHomeData.getResultState() ? 1L : 0L);
                if (postPositionHomeData.getComponentName() != null) {
                    jVar.i(15, postPositionHomeData.getComponentName());
                } else {
                    jVar.L(15);
                }
                break;
            default:
                PostPositionFrontHomeData postPositionFrontHomeData = (PostPositionFrontHomeData) obj;
                if (postPositionFrontHomeData.getComponentName() == null) {
                    jVar.L(1);
                } else {
                    jVar.i(1, postPositionFrontHomeData.getComponentName());
                }
                jVar.x(2, postPositionFrontHomeData.getItemType());
                jVar.x(3, postPositionFrontHomeData.isPreloadedFolder() ? 1L : 0L);
                if (postPositionFrontHomeData.getFolderName() == null) {
                    jVar.L(4);
                } else {
                    jVar.i(4, postPositionFrontHomeData.getFolderName());
                }
                jVar.x(5, postPositionFrontHomeData.isNewPageNeeded() ? 1L : 0L);
                jVar.x(6, postPositionFrontHomeData.isReplaceable() ? 1L : 0L);
                jVar.x(7, postPositionFrontHomeData.getPageIndex());
                jVar.x(8, postPositionFrontHomeData.getCellX());
                jVar.x(9, postPositionFrontHomeData.getCellY());
                jVar.x(10, postPositionFrontHomeData.getSpanX());
                jVar.x(11, postPositionFrontHomeData.getSpanY());
                if (postPositionFrontHomeData.getShortcutTitle() == null) {
                    jVar.L(12);
                } else {
                    jVar.i(12, postPositionFrontHomeData.getShortcutTitle());
                }
                if (postPositionFrontHomeData.getShortcutIcon() == null) {
                    jVar.L(13);
                } else {
                    jVar.B(13, postPositionFrontHomeData.getShortcutIcon());
                }
                jVar.x(14, postPositionFrontHomeData.getResultState() ? 1L : 0L);
                if (postPositionFrontHomeData.getComponentName() != null) {
                    jVar.i(15, postPositionFrontHomeData.getComponentName());
                } else {
                    jVar.L(15);
                }
                break;
        }
    }
}
