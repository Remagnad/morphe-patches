package com.honeyspace.ui.common;

import android.util.SparseArray;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.android.systemui.plugins.subscreen.SubRoom;
import com.honeyspace.ui.common.databinding.DeepShortcutContainerBindingImpl;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBindingImpl;
import com.honeyspace.ui.common.databinding.PageIndicatorBindingImpl;
import com.honeyspace.ui.common.databinding.QuickoptionNotificationBindingImpl;
import com.honeyspace.ui.common.databinding.SyncOnGuideLayoutBindingImpl;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {
    private static final SparseIntArray INTERNAL_LAYOUT_ID_LOOKUP;
    private static final int LAYOUT_DEEPSHORTCUTCONTAINER = 1;
    private static final int LAYOUT_MULTISELECTPANEL = 2;
    private static final int LAYOUT_PAGEINDICATOR = 3;
    private static final int LAYOUT_QUICKOPTIONNOTIFICATION = 4;
    private static final int LAYOUT_SYNCONGUIDELAYOUT = 5;

    public static class InnerBrLookup {
        static final SparseArray<String> sKeys;

        static {
            SparseArray<String> sparseArray = new SparseArray<>(4);
            sKeys = sparseArray;
            sparseArray.put(0, "_all");
            sparseArray.put(1, "deepShortcuts");
            sparseArray.put(2, SubRoom.EXTRA_VALUE_NOTIFICATION);
            sparseArray.put(3, "vm");
        }

        private InnerBrLookup() {
        }
    }

    public static class InnerLayoutIdLookup {
        static final HashMap<String, Integer> sKeys;

        static {
            HashMap<String, Integer> map = new HashMap<>(5);
            sKeys = map;
            map.put("layout/deep_shortcut_container_0", Integer.valueOf(R.layout.deep_shortcut_container));
            map.put("layout/multi_select_panel_0", Integer.valueOf(R.layout.multi_select_panel));
            map.put("layout/page_indicator_0", Integer.valueOf(R.layout.page_indicator));
            map.put("layout/quickoption_notification_0", Integer.valueOf(R.layout.quickoption_notification));
            map.put("layout/sync_on_guide_layout_0", Integer.valueOf(R.layout.sync_on_guide_layout));
        }

        private InnerLayoutIdLookup() {
        }
    }

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(5);
        INTERNAL_LAYOUT_ID_LOOKUP = sparseIntArray;
        sparseIntArray.put(R.layout.deep_shortcut_container, 1);
        sparseIntArray.put(R.layout.multi_select_panel, 2);
        sparseIntArray.put(R.layout.page_indicator, 3);
        sparseIntArray.put(R.layout.quickoption_notification, 4);
        sparseIntArray.put(R.layout.sync_on_guide_layout, 5);
    }

    @Override // androidx.databinding.DataBinderMapper
    public List<DataBinderMapper> collectDependencies() {
        ArrayList arrayList = new ArrayList(1);
        arrayList.add(new androidx.databinding.library.baseAdapters.DataBinderMapperImpl());
        return arrayList;
    }

    @Override // androidx.databinding.DataBinderMapper
    public String convertBrIdToString(int i6) {
        return InnerBrLookup.sKeys.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = INTERNAL_LAYOUT_ID_LOOKUP.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        if (i10 == 1) {
            if ("layout/deep_shortcut_container_0".equals(tag)) {
                return new DeepShortcutContainerBindingImpl(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(android.support.v4.media.e.p("The tag for deep_shortcut_container is invalid. Received: ", tag));
        }
        if (i10 == 2) {
            if ("layout/multi_select_panel_0".equals(tag)) {
                return new MultiSelectPanelBindingImpl(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(android.support.v4.media.e.p("The tag for multi_select_panel is invalid. Received: ", tag));
        }
        if (i10 == 3) {
            if ("layout/page_indicator_0".equals(tag)) {
                return new PageIndicatorBindingImpl(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(android.support.v4.media.e.p("The tag for page_indicator is invalid. Received: ", tag));
        }
        if (i10 == 4) {
            if ("layout/quickoption_notification_0".equals(tag)) {
                return new QuickoptionNotificationBindingImpl(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(android.support.v4.media.e.p("The tag for quickoption_notification is invalid. Received: ", tag));
        }
        if (i10 != 5) {
            return null;
        }
        if ("layout/sync_on_guide_layout_0".equals(tag)) {
            return new SyncOnGuideLayoutBindingImpl(dataBindingComponent, view);
        }
        throw new IllegalArgumentException(android.support.v4.media.e.p("The tag for sync_on_guide_layout is invalid. Received: ", tag));
    }

    @Override // androidx.databinding.DataBinderMapper
    public int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = InnerLayoutIdLookup.sKeys.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || INTERNAL_LAYOUT_ID_LOOKUP.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
