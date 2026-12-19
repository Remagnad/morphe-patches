package com.honeyspace.ui.honeypots.stackedwidget;

import android.support.v4.media.e;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import bd.b;
import bd.d;
import bd.f;
import bd.h;
import bd.j;
import bd.l;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import zc.a;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f7086a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(6);
        f7086a = sparseIntArray;
        sparseIntArray.put(R.layout.stacked_widget_auto_rotation_container, 1);
        sparseIntArray.put(R.layout.stacked_widget_container, 2);
        sparseIntArray.put(R.layout.stacked_widget_edit_container, 3);
        sparseIntArray.put(R.layout.stacked_widget_edit_plus_page, 4);
        sparseIntArray.put(R.layout.stacked_widget_item, 5);
        sparseIntArray.put(R.layout.stacked_widget_switch, 6);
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
        return (String) a.f26348a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f7086a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        switch (i10) {
            case 1:
                if ("layout/stacked_widget_auto_rotation_container_0".equals(tag)) {
                    return new b(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for stacked_widget_auto_rotation_container is invalid. Received: ", tag));
            case 2:
                if ("layout/stacked_widget_container_0".equals(tag)) {
                    return new d(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for stacked_widget_container is invalid. Received: ", tag));
            case 3:
                if ("layout/stacked_widget_edit_container_0".equals(tag)) {
                    return new f(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for stacked_widget_edit_container is invalid. Received: ", tag));
            case 4:
                if ("layout/stacked_widget_edit_plus_page_0".equals(tag)) {
                    return new h(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for stacked_widget_edit_plus_page is invalid. Received: ", tag));
            case 5:
                if ("layout/stacked_widget_item_0".equals(tag)) {
                    return new j(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for stacked_widget_item is invalid. Received: ", tag));
            case 6:
                if ("layout/stacked_widget_switch_0".equals(tag)) {
                    return new l(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for stacked_widget_switch is invalid. Received: ", tag));
            default:
                return null;
        }
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) zc.b.f26349a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f7086a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
