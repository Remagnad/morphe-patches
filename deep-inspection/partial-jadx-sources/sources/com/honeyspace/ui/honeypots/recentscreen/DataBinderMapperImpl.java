package com.honeyspace.ui.honeypots.recentscreen;

import android.support.v4.media.e;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import qc.a;
import sc.b;
import sc.d;
import sc.f;
import sc.g;
import sc.i;
import sc.k;
import sc.m;
import sc.n;
import sc.p;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f7060a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(7);
        f7060a = sparseIntArray;
        sparseIntArray.put(R.layout.fgs_button_layout, 1);
        sparseIntArray.put(R.layout.hand_off_layout, 2);
        sparseIntArray.put(R.layout.more_option_layout, 3);
        sparseIntArray.put(R.layout.more_option_layout_tablet, 4);
        sparseIntArray.put(R.layout.recentscreen_pot_view, 5);
        sparseIntArray.put(R.layout.search_layout, 6);
        sparseIntArray.put(R.layout.search_layout_tablet, 7);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final List collectDependencies() {
        ArrayList arrayList = new ArrayList(3);
        arrayList.add(new androidx.databinding.library.baseAdapters.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.common.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.recents.DataBinderMapperImpl());
        return arrayList;
    }

    @Override // androidx.databinding.DataBinderMapper
    public final String convertBrIdToString(int i6) {
        return (String) a.f20842a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f7060a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        switch (i10) {
            case 1:
                if ("layout/fgs_button_layout_0".equals(tag)) {
                    return new b(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for fgs_button_layout is invalid. Received: ", tag));
            case 2:
                if ("layout/hand_off_layout_0".equals(tag)) {
                    return new d(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for hand_off_layout is invalid. Received: ", tag));
            case 3:
                if ("layout-land/more_option_layout_0".equals(tag)) {
                    return new g(dataBindingComponent, view);
                }
                if ("layout/more_option_layout_0".equals(tag)) {
                    return new f(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for more_option_layout is invalid. Received: ", tag));
            case 4:
                if ("layout/more_option_layout_tablet_0".equals(tag)) {
                    return new i(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for more_option_layout_tablet is invalid. Received: ", tag));
            case 5:
                if ("layout/recentscreen_pot_view_0".equals(tag)) {
                    return new k(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for recentscreen_pot_view is invalid. Received: ", tag));
            case 6:
                if ("layout-land/search_layout_0".equals(tag)) {
                    return new n(dataBindingComponent, view);
                }
                if ("layout/search_layout_0".equals(tag)) {
                    return new m(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for search_layout is invalid. Received: ", tag));
            case 7:
                if ("layout/search_layout_tablet_0".equals(tag)) {
                    return new p(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for search_layout_tablet is invalid. Received: ", tag));
            default:
                return null;
        }
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) qc.b.f20843a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f7060a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
