package gl;

import android.util.SparseArray;
import com.android.systemui.plugins.subscreen.SubRoom;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.samsung.android.gtscell.data.FieldName;

/* JADX INFO: loaded from: classes2.dex */
public abstract class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseArray f12556a;

    static {
        SparseArray sparseArray = new SparseArray(73);
        f12556a = sparseArray;
        sparseArray.put(0, "_all");
        sparseArray.put(1, "alphaUpdater");
        sparseArray.put(2, "appItem");
        sparseArray.put(3, "appPickerVM");
        sparseArray.put(4, "appWidgetId");
        sparseArray.put(5, "appsSearchBarClickListener");
        sparseArray.put(6, "buttonInfo");
        sparseArray.put(7, "buttonName");
        sparseArray.put(8, "buttonStyleSet");
        sparseArray.put(9, "card");
        sparseArray.put(10, "cellLayoutItem");
        sparseArray.put(11, "cellType");
        sparseArray.put(12, "clearAllBlocked");
        sparseArray.put(13, "clearAllEnabled");
        sparseArray.put(14, "clickBlocked");
        sparseArray.put(15, FieldName.CONFIG);
        sparseArray.put(16, "contentVM");
        sparseArray.put(17, "data");
        sparseArray.put(18, "deepShortcuts");
        sparseArray.put(19, "dwbRemainingTime");
        sparseArray.put(20, "emptyMessageEnabled");
        sparseArray.put(21, "expandVm");
        sparseArray.put(22, "fRVModel");
        sparseArray.put(23, "fastRecyclerViewModel");
        sparseArray.put(24, "fgsNum");
        sparseArray.put(25, "folderItem");
        sparseArray.put(26, "frvModel");
        sparseArray.put(27, "guideType");
        sparseArray.put(28, "handOffItem");
        sparseArray.put(29, "homeGridViewModel");
        sparseArray.put(30, "honeySharedData");
        sparseArray.put(31, "index");
        sparseArray.put(32, "inputVM");
        sparseArray.put(33, "inset");
        sparseArray.put(34, "insets");
        sparseArray.put(35, "isFgsLayoutFixed");
        sparseArray.put(36, "isSettingTag");
        sparseArray.put(37, "isTablet");
        sparseArray.put(38, "isTabletModel");
        sparseArray.put(39, ParserConstants.TAG_ITEM);
        sparseArray.put(40, "layoutStyle");
        sparseArray.put(41, "listVm");
        sparseArray.put(42, "maxLines");
        sparseArray.put(43, "maxWidth");
        sparseArray.put(44, "minWidth");
        sparseArray.put(45, SubRoom.EXTRA_VALUE_NOTIFICATION);
        sparseArray.put(46, "onCellLayoutClicked");
        sparseArray.put(47, ParserConstants.ATTR_PACKAGE_NAME);
        sparseArray.put(48, "pageEditPanelManager");
        sparseArray.put(49, "pageId");
        sparseArray.put(50, "pageReorder");
        sparseArray.put(51, "parentHoneyPot");
        sparseArray.put(52, "privacyVisibility");
        sparseArray.put(53, "resourceData");
        sparseArray.put(54, "settingsEnabled");
        sparseArray.put(55, "taskChangerEnabled");
        sparseArray.put(56, "taskData");
        sparseArray.put(57, "taskListVM");
        sparseArray.put(58, "taskMenuItem");
        sparseArray.put(59, "taskSwitcherItems");
        sparseArray.put(60, "taskVM");
        sparseArray.put(61, "topMargin");
        sparseArray.put(62, "topMarginRatio");
        sparseArray.put(63, ExternalMethodEvent.USER_ID);
        sparseArray.put(64, "vibratorUtil");
        sparseArray.put(65, "viewModel");
        sparseArray.put(66, "visibility");
        sparseArray.put(67, "vm");
        sparseArray.put(68, "widgetItem");
        sparseArray.put(69, "widthGuideLineEnd");
        sparseArray.put(70, "widthGuideLineStart");
        sparseArray.put(71, "widthRatio");
        sparseArray.put(72, "workspaceFRVModel");
    }
}
