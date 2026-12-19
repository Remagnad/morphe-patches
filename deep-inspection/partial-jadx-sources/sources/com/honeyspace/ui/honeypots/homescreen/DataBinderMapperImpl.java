package com.honeyspace.ui.honeypots.homescreen;

import android.support.v4.media.e;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import qb.a;
import rb.b;
import rb.d;
import rb.f;
import rb.h;
import rb.j;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f6868a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(5);
        f6868a = sparseIntArray;
        sparseIntArray.put(R.layout.drop_target_bar, 1);
        sparseIntArray.put(R.layout.homescreen, 2);
        sparseIntArray.put(R.layout.page_edit_panel, 3);
        sparseIntArray.put(R.layout.screen_grid_button, 4);
        sparseIntArray.put(R.layout.screen_grid_panel, 5);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final List collectDependencies() {
        ArrayList arrayList = new ArrayList(2);
        arrayList.add(new androidx.databinding.library.baseAdapters.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.common.DataBinderMapperImpl());
        return arrayList;
    }

    @Override // androidx.databinding.DataBinderMapper
    public final String convertBrIdToString(int i6) {
        return (String) a.f20840a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f6868a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        if (i10 == 1) {
            if ("layout/drop_target_bar_0".equals(tag)) {
                return new b(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(e.p("The tag for drop_target_bar is invalid. Received: ", tag));
        }
        if (i10 == 2) {
            if ("layout/homescreen_0".equals(tag)) {
                return new d(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(e.p("The tag for homescreen is invalid. Received: ", tag));
        }
        if (i10 == 3) {
            if ("layout/page_edit_panel_0".equals(tag)) {
                return new f(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(e.p("The tag for page_edit_panel is invalid. Received: ", tag));
        }
        if (i10 == 4) {
            if ("layout/screen_grid_button_0".equals(tag)) {
                return new h(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(e.p("The tag for screen_grid_button is invalid. Received: ", tag));
        }
        if (i10 != 5) {
            return null;
        }
        if ("layout/screen_grid_panel_0".equals(tag)) {
            return new j(dataBindingComponent, view);
        }
        throw new IllegalArgumentException(e.p("The tag for screen_grid_panel is invalid. Received: ", tag));
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) qb.b.f20841a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f6868a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
