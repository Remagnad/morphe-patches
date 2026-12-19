package com.honeyspace.ui.honeypots.folder;

import android.support.v4.media.e;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import bb.b;
import bb.d;
import bb.f;
import bb.h;
import bb.j;
import bb.l;
import bb.n;
import bb.p;
import bb.r;
import bb.t;
import bb.v;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;
import za.a;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f6779a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(11);
        f6779a = sparseIntArray;
        sparseIntArray.put(R.layout.dialog_folder_container, 1);
        sparseIntArray.put(R.layout.drag_out_guide, 2);
        sparseIntArray.put(R.layout.drag_out_guide_bottom, 3);
        sparseIntArray.put(R.layout.folder_icon, 4);
        sparseIntArray.put(R.layout.open_folder_cell_layout, 5);
        sparseIntArray.put(R.layout.open_folder_color_palette, 6);
        sparseIntArray.put(R.layout.open_folder_preview, 7);
        sparseIntArray.put(R.layout.open_folder_title, 8);
        sparseIntArray.put(R.layout.open_full_folder_container, 9);
        sparseIntArray.put(R.layout.open_popup_folder_container, 10);
        sparseIntArray.put(R.layout.open_popup_folder_title, 11);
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
        return (String) a.f26264a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f6779a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        switch (i10) {
            case 1:
                if ("layout/dialog_folder_container_0".equals(tag)) {
                    return new b(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for dialog_folder_container is invalid. Received: ", tag));
            case 2:
                if ("layout/drag_out_guide_0".equals(tag)) {
                    return new d(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for drag_out_guide is invalid. Received: ", tag));
            case 3:
                if ("layout/drag_out_guide_bottom_0".equals(tag)) {
                    return new f(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for drag_out_guide_bottom is invalid. Received: ", tag));
            case 4:
                if ("layout/folder_icon_0".equals(tag)) {
                    return new h(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for folder_icon is invalid. Received: ", tag));
            case 5:
                if ("layout/open_folder_cell_layout_0".equals(tag)) {
                    return new j(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for open_folder_cell_layout is invalid. Received: ", tag));
            case 6:
                if ("layout/open_folder_color_palette_0".equals(tag)) {
                    return new l(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for open_folder_color_palette is invalid. Received: ", tag));
            case 7:
                if ("layout/open_folder_preview_0".equals(tag)) {
                    return new n(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for open_folder_preview is invalid. Received: ", tag));
            case 8:
                if ("layout/open_folder_title_0".equals(tag)) {
                    return new p(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for open_folder_title is invalid. Received: ", tag));
            case 9:
                if ("layout/open_full_folder_container_0".equals(tag)) {
                    return new r(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for open_full_folder_container is invalid. Received: ", tag));
            case 10:
                if ("layout/open_popup_folder_container_0".equals(tag)) {
                    return new t(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for open_popup_folder_container is invalid. Received: ", tag));
            case 11:
                if ("layout/open_popup_folder_title_0".equals(tag)) {
                    return new v(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for open_popup_folder_title is invalid. Received: ", tag));
            default:
                return null;
        }
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) za.b.f26265a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f6779a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
