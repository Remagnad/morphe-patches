package com.sec.android.app.launcher;

import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import gl.x;
import gl.y;
import java.util.ArrayList;
import java.util.List;
import jl.b;
import jl.c;
import jl.e;

/* JADX INFO: loaded from: classes2.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f8122a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(2);
        f8122a = sparseIntArray;
        sparseIntArray.put(R.layout.about_page_contents, 1);
        sparseIntArray.put(R.layout.recents_settings_activity, 2);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final List collectDependencies() {
        ArrayList arrayList = new ArrayList(38);
        arrayList.add(new androidx.databinding.library.baseAdapters.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.core.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.data.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.dexservice.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.geature.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.search.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.search.data.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.search.datamodel.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.search.ui.setting.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.common.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.applist.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.appscreen.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.appspicker.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.folder.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.history.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.homescreen.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.hotseat.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.overlayapps.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.recentscreen.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.stackedwidget.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.suggestedapps.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.taskbar.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.tasklist.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.taskswitcher.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.widgetlist.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeypots.workspace.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.honeys.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.space.dex.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.space.easy.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.space.homeonly.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.space.oneui.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.edge.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.edge.appsedge.app.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.edge.appsedge.common.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.edge.appsedge.ui.folder.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.edge.appsedge.ui.panel.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.edge.fromrecent.DataBinderMapperImpl());
        arrayList.add(new com.samsung.app.honeyspace.recents.DataBinderMapperImpl());
        return arrayList;
    }

    @Override // androidx.databinding.DataBinderMapper
    public final String convertBrIdToString(int i6) {
        return (String) x.f12556a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f8122a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        if (i10 != 1) {
            if (i10 != 2) {
                return null;
            }
            if ("layout/recents_settings_activity_0".equals(tag)) {
                return new e(dataBindingComponent, view);
            }
            throw new IllegalArgumentException(android.support.v4.media.e.p("The tag for recents_settings_activity is invalid. Received: ", tag));
        }
        if ("layout/about_page_contents_0".equals(tag)) {
            return new b(dataBindingComponent, view);
        }
        if ("layout-land/about_page_contents_0".equals(tag)) {
            return new c(dataBindingComponent, view);
        }
        throw new IllegalArgumentException(android.support.v4.media.e.p("The tag for about_page_contents is invalid. Received: ", tag));
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) y.f12557a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f8122a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
