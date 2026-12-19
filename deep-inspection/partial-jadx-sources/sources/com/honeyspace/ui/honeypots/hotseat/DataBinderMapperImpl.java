package com.honeyspace.ui.honeypots.hotseat;

import android.support.v4.media.e;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import bc.a;
import com.sec.android.app.launcher.R;
import ec.b;
import ec.d;
import ec.f;
import ec.h;
import ec.j;
import ec.l;
import ec.n;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f6956a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(7);
        f6956a = sparseIntArray;
        sparseIntArray.put(R.layout.hotseat_pot_view, 1);
        sparseIntArray.put(R.layout.more_task_item, 2);
        sparseIntArray.put(R.layout.more_task_pot_main, 3);
        sparseIntArray.put(R.layout.preview_window_item, 4);
        sparseIntArray.put(R.layout.preview_window_pot_main, 5);
        sparseIntArray.put(R.layout.running_task_item, 6);
        sparseIntArray.put(R.layout.running_task_pot_main, 7);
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
        return (String) a.f3748a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f6956a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        switch (i10) {
            case 1:
                if ("layout/hotseat_pot_view_0".equals(tag)) {
                    return new b(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for hotseat_pot_view is invalid. Received: ", tag));
            case 2:
                if ("layout/more_task_item_0".equals(tag)) {
                    return new d(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for more_task_item is invalid. Received: ", tag));
            case 3:
                if ("layout/more_task_pot_main_0".equals(tag)) {
                    return new f(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for more_task_pot_main is invalid. Received: ", tag));
            case 4:
                if ("layout/preview_window_item_0".equals(tag)) {
                    return new h(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for preview_window_item is invalid. Received: ", tag));
            case 5:
                if ("layout/preview_window_pot_main_0".equals(tag)) {
                    return new j(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for preview_window_pot_main is invalid. Received: ", tag));
            case 6:
                if ("layout/running_task_item_0".equals(tag)) {
                    return new l(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for running_task_item is invalid. Received: ", tag));
            case 7:
                if ("layout/running_task_pot_main_0".equals(tag)) {
                    return new n(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for running_task_pot_main is invalid. Received: ", tag));
            default:
                return null;
        }
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) bc.b.f3749a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f6956a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
