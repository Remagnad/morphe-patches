package com.honeyspace.ui.honeypots.appscreen;

import android.support.v4.media.e;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import na.a;
import oa.b;
import oa.d;
import oa.f;
import oa.h;
import oa.j;
import oa.l;
import oa.n;
import oa.p;
import oa.r;
import oa.t;
import oa.v;
import oa.x;
import oa.z;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f6708a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(13);
        f6708a = sparseIntArray;
        sparseIntArray.put(R.layout.app_search_wrapper, 1);
        sparseIntArray.put(R.layout.app_search_wrapper_land, 2);
        sparseIntArray.put(R.layout.appscreen, 3);
        sparseIntArray.put(R.layout.appscreen_grid_panel, 4);
        sparseIntArray.put(R.layout.clean_up_button, 5);
        sparseIntArray.put(R.layout.drag_guide_bottom_panel, 6);
        sparseIntArray.put(R.layout.drag_guide_top_panel, 7);
        sparseIntArray.put(R.layout.grid_button, 8);
        sparseIntArray.put(R.layout.more_icon_button, 9);
        sparseIntArray.put(R.layout.more_icon_button_land, 10);
        sparseIntArray.put(R.layout.search_bar, 11);
        sparseIntArray.put(R.layout.search_icon_button_land, 12);
        sparseIntArray.put(R.layout.sort_popup, 13);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final List collectDependencies() {
        ArrayList arrayList = new ArrayList(3);
        arrayList.add(new androidx.databinding.library.baseAdapters.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.transition.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.common.DataBinderMapperImpl());
        return arrayList;
    }

    @Override // androidx.databinding.DataBinderMapper
    public final String convertBrIdToString(int i6) {
        return (String) a.f18122a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f6708a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        switch (i10) {
            case 1:
                if ("layout/app_search_wrapper_0".equals(tag)) {
                    return new b(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for app_search_wrapper is invalid. Received: ", tag));
            case 2:
                if ("layout/app_search_wrapper_land_0".equals(tag)) {
                    return new d(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for app_search_wrapper_land is invalid. Received: ", tag));
            case 3:
                if ("layout/appscreen_0".equals(tag)) {
                    return new f(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for appscreen is invalid. Received: ", tag));
            case 4:
                if ("layout/appscreen_grid_panel_0".equals(tag)) {
                    return new h(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for appscreen_grid_panel is invalid. Received: ", tag));
            case 5:
                if ("layout/clean_up_button_0".equals(tag)) {
                    return new j(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for clean_up_button is invalid. Received: ", tag));
            case 6:
                if ("layout/drag_guide_bottom_panel_0".equals(tag)) {
                    return new l(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for drag_guide_bottom_panel is invalid. Received: ", tag));
            case 7:
                if ("layout/drag_guide_top_panel_0".equals(tag)) {
                    return new n(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for drag_guide_top_panel is invalid. Received: ", tag));
            case 8:
                if ("layout/grid_button_0".equals(tag)) {
                    return new p(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for grid_button is invalid. Received: ", tag));
            case 9:
                if ("layout/more_icon_button_0".equals(tag)) {
                    return new r(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for more_icon_button is invalid. Received: ", tag));
            case 10:
                if ("layout/more_icon_button_land_0".equals(tag)) {
                    return new t(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for more_icon_button_land is invalid. Received: ", tag));
            case 11:
                if ("layout/search_bar_0".equals(tag)) {
                    return new v(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for search_bar is invalid. Received: ", tag));
            case 12:
                if ("layout/search_icon_button_land_0".equals(tag)) {
                    return new x(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for search_icon_button_land is invalid. Received: ", tag));
            case 13:
                if ("layout/sort_popup_0".equals(tag)) {
                    return new z(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for sort_popup is invalid. Received: ", tag));
            default:
                return null;
        }
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) na.b.f18123a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f6708a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
