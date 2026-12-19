package com.honeyspace.ui.honeypots.tasklist;

import ae.a;
import android.support.v4.media.e;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;
import de.b;
import de.d;
import de.f;
import de.h;
import de.j;
import de.l;
import de.n;
import de.p;
import de.r;
import de.t;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f7269a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(10);
        f7269a = sparseIntArray;
        sparseIntArray.put(R.layout.clear_all_layout, 1);
        sparseIntArray.put(R.layout.digital_well_being_layout, 2);
        sparseIntArray.put(R.layout.empty_message_layout, 3);
        sparseIntArray.put(R.layout.slim_list_task_layout, 4);
        sparseIntArray.put(R.layout.task_layout, 5);
        sparseIntArray.put(R.layout.task_list_pot_view, 6);
        sparseIntArray.put(R.layout.task_lock_layout, 7);
        sparseIntArray.put(R.layout.task_menu_item_layout, 8);
        sparseIntArray.put(R.layout.task_menu_layout, 9);
        sparseIntArray.put(R.layout.vertical_list_task_layout, 10);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final List collectDependencies() {
        ArrayList arrayList = new ArrayList(5);
        arrayList.add(new androidx.databinding.library.baseAdapters.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.core.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.transition.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.common.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.recents.DataBinderMapperImpl());
        return arrayList;
    }

    @Override // androidx.databinding.DataBinderMapper
    public final String convertBrIdToString(int i6) {
        return (String) a.f406a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f7269a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        switch (i10) {
            case 1:
                if ("layout/clear_all_layout_0".equals(tag)) {
                    return new b(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for clear_all_layout is invalid. Received: ", tag));
            case 2:
                if ("layout/digital_well_being_layout_0".equals(tag)) {
                    return new d(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for digital_well_being_layout is invalid. Received: ", tag));
            case 3:
                if ("layout/empty_message_layout_0".equals(tag)) {
                    return new f(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for empty_message_layout is invalid. Received: ", tag));
            case 4:
                if ("layout/slim_list_task_layout_0".equals(tag)) {
                    return new h(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for slim_list_task_layout is invalid. Received: ", tag));
            case 5:
                if ("layout/task_layout_0".equals(tag)) {
                    return new j(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for task_layout is invalid. Received: ", tag));
            case 6:
                if ("layout/task_list_pot_view_0".equals(tag)) {
                    return new l(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for task_list_pot_view is invalid. Received: ", tag));
            case 7:
                if ("layout/task_lock_layout_0".equals(tag)) {
                    return new n(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for task_lock_layout is invalid. Received: ", tag));
            case 8:
                if ("layout/task_menu_item_layout_0".equals(tag)) {
                    return new p(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for task_menu_item_layout is invalid. Received: ", tag));
            case 9:
                if ("layout/task_menu_layout_0".equals(tag)) {
                    return new r(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for task_menu_layout is invalid. Received: ", tag));
            case 10:
                if ("layout/vertical_list_task_layout_0".equals(tag)) {
                    return new t(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for vertical_list_task_layout is invalid. Received: ", tag));
            default:
                return null;
        }
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) ae.b.f407a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f7269a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
