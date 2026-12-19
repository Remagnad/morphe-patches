package com.honeyspace.search;

import android.support.v4.media.e;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBinderMapper;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import b9.a;
import com.sec.android.app.launcher.R;
import d9.a1;
import d9.b;
import d9.b0;
import d9.c1;
import d9.d;
import d9.d0;
import d9.e1;
import d9.f;
import d9.f0;
import d9.g1;
import d9.h;
import d9.h0;
import d9.i1;
import d9.j;
import d9.k0;
import d9.k1;
import d9.l;
import d9.m0;
import d9.m1;
import d9.n;
import d9.o0;
import d9.o1;
import d9.p;
import d9.q0;
import d9.q1;
import d9.r;
import d9.s0;
import d9.t;
import d9.u0;
import d9.v;
import d9.w0;
import d9.x;
import d9.y0;
import d9.z;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DataBinderMapperImpl extends DataBinderMapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SparseIntArray f6274a;

    static {
        SparseIntArray sparseIntArray = new SparseIntArray(34);
        f6274a = sparseIntArray;
        sparseIntArray.put(R.layout.activity_permissions_layout, 1);
        sparseIntArray.put(R.layout.apps_card_item_land_layout, 2);
        sparseIntArray.put(R.layout.apps_card_item_layout, 3);
        sparseIntArray.put(R.layout.card_dummy, 4);
        sparseIntArray.put(R.layout.card_footer_layout, 5);
        sparseIntArray.put(R.layout.card_header_layout, 6);
        sparseIntArray.put(R.layout.card_layout, 7);
        sparseIntArray.put(R.layout.card_progress, 8);
        sparseIntArray.put(R.layout.card_see_more, 9);
        sparseIntArray.put(R.layout.chip_card_item_layout, 10);
        sparseIntArray.put(R.layout.contact_card_item_layout, 11);
        sparseIntArray.put(R.layout.content_layout, 12);
        sparseIntArray.put(R.layout.directory_card_item_layout, 13);
        sparseIntArray.put(R.layout.email_card_item_layout, 14);
        sparseIntArray.put(R.layout.gallery_card_item_layout, 15);
        sparseIntArray.put(R.layout.grid_movie_card_item_layout, 16);
        sparseIntArray.put(R.layout.hotwords_card_item_layout, 17);
        sparseIntArray.put(R.layout.input_layout, 18);
        sparseIntArray.put(R.layout.list_card_item_layout, 19);
        sparseIntArray.put(R.layout.list_large_card_item_layout, 20);
        sparseIntArray.put(R.layout.list_one_line_image_large_card_item_layout, 21);
        sparseIntArray.put(R.layout.list_small_card_item_layout, 22);
        sparseIntArray.put(R.layout.predict_movie_card_item_layout, 23);
        sparseIntArray.put(R.layout.predict_music_card_item_layout, 24);
        sparseIntArray.put(R.layout.privacy_layout, 25);
        sparseIntArray.put(R.layout.searchscreen_pot_view, 26);
        sparseIntArray.put(R.layout.store_card_item_layout, 27);
        sparseIntArray.put(R.layout.subheader_card_item_layout, 28);
        sparseIntArray.put(R.layout.terms_and_conditions_alert_layout, 29);
        sparseIntArray.put(R.layout.third_party_access_notice_alert_layout, 30);
        sparseIntArray.put(R.layout.tip_card_layout, 31);
        sparseIntArray.put(R.layout.tip_page_layout, 32);
        sparseIntArray.put(R.layout.web_search_result_card_item_layout, 33);
        sparseIntArray.put(R.layout.youtube_card_item_layout, 34);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final List collectDependencies() {
        ArrayList arrayList = new ArrayList(4);
        arrayList.add(new androidx.databinding.library.baseAdapters.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.search.data.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.search.datamodel.DataBinderMapperImpl());
        arrayList.add(new com.honeyspace.ui.common.DataBinderMapperImpl());
        return arrayList;
    }

    @Override // androidx.databinding.DataBinderMapper
    public final String convertBrIdToString(int i6) {
        return (String) a.f3643a.get(i6);
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View view, int i6) {
        int i10 = f6274a.get(i6);
        if (i10 <= 0) {
            return null;
        }
        Object tag = view.getTag();
        if (tag == null) {
            throw new RuntimeException("view must have a tag");
        }
        switch (i10) {
            case 1:
                if ("layout/activity_permissions_layout_0".equals(tag)) {
                    return new b(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for activity_permissions_layout is invalid. Received: ", tag));
            case 2:
                if ("layout/apps_card_item_land_layout_0".equals(tag)) {
                    return new d(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for apps_card_item_land_layout is invalid. Received: ", tag));
            case 3:
                if ("layout/apps_card_item_layout_0".equals(tag)) {
                    return new f(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for apps_card_item_layout is invalid. Received: ", tag));
            case 4:
                if ("layout/card_dummy_0".equals(tag)) {
                    return new h(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for card_dummy is invalid. Received: ", tag));
            case 5:
                if ("layout/card_footer_layout_0".equals(tag)) {
                    return new j(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for card_footer_layout is invalid. Received: ", tag));
            case 6:
                if ("layout/card_header_layout_0".equals(tag)) {
                    return new l(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for card_header_layout is invalid. Received: ", tag));
            case 7:
                if ("layout/card_layout_0".equals(tag)) {
                    return new n(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for card_layout is invalid. Received: ", tag));
            case 8:
                if ("layout/card_progress_0".equals(tag)) {
                    return new p(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for card_progress is invalid. Received: ", tag));
            case 9:
                if ("layout/card_see_more_0".equals(tag)) {
                    return new r(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for card_see_more is invalid. Received: ", tag));
            case 10:
                if ("layout/chip_card_item_layout_0".equals(tag)) {
                    return new t(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for chip_card_item_layout is invalid. Received: ", tag));
            case 11:
                if ("layout/contact_card_item_layout_0".equals(tag)) {
                    return new v(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for contact_card_item_layout is invalid. Received: ", tag));
            case 12:
                if ("layout/content_layout_0".equals(tag)) {
                    return new x(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for content_layout is invalid. Received: ", tag));
            case 13:
                if ("layout/directory_card_item_layout_0".equals(tag)) {
                    return new z(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for directory_card_item_layout is invalid. Received: ", tag));
            case 14:
                if ("layout/email_card_item_layout_0".equals(tag)) {
                    return new b0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for email_card_item_layout is invalid. Received: ", tag));
            case 15:
                if ("layout/gallery_card_item_layout_0".equals(tag)) {
                    return new d0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for gallery_card_item_layout is invalid. Received: ", tag));
            case 16:
                if ("layout/grid_movie_card_item_layout_0".equals(tag)) {
                    return new f0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for grid_movie_card_item_layout is invalid. Received: ", tag));
            case 17:
                if ("layout/hotwords_card_item_layout_0".equals(tag)) {
                    return new h0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for hotwords_card_item_layout is invalid. Received: ", tag));
            case 18:
                if ("layout/input_layout_0".equals(tag)) {
                    return new k0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for input_layout is invalid. Received: ", tag));
            case 19:
                if ("layout/list_card_item_layout_0".equals(tag)) {
                    return new m0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for list_card_item_layout is invalid. Received: ", tag));
            case 20:
                if ("layout/list_large_card_item_layout_0".equals(tag)) {
                    return new o0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for list_large_card_item_layout is invalid. Received: ", tag));
            case 21:
                if ("layout/list_one_line_image_large_card_item_layout_0".equals(tag)) {
                    return new q0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for list_one_line_image_large_card_item_layout is invalid. Received: ", tag));
            case 22:
                if ("layout/list_small_card_item_layout_0".equals(tag)) {
                    return new s0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for list_small_card_item_layout is invalid. Received: ", tag));
            case 23:
                if ("layout/predict_movie_card_item_layout_0".equals(tag)) {
                    return new u0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for predict_movie_card_item_layout is invalid. Received: ", tag));
            case 24:
                if ("layout/predict_music_card_item_layout_0".equals(tag)) {
                    return new w0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for predict_music_card_item_layout is invalid. Received: ", tag));
            case 25:
                if ("layout/privacy_layout_0".equals(tag)) {
                    return new y0(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for privacy_layout is invalid. Received: ", tag));
            case 26:
                if ("layout/searchscreen_pot_view_0".equals(tag)) {
                    return new a1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for searchscreen_pot_view is invalid. Received: ", tag));
            case 27:
                if ("layout/store_card_item_layout_0".equals(tag)) {
                    return new c1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for store_card_item_layout is invalid. Received: ", tag));
            case 28:
                if ("layout/subheader_card_item_layout_0".equals(tag)) {
                    return new e1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for subheader_card_item_layout is invalid. Received: ", tag));
            case 29:
                if ("layout/terms_and_conditions_alert_layout_0".equals(tag)) {
                    return new g1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for terms_and_conditions_alert_layout is invalid. Received: ", tag));
            case 30:
                if ("layout/third_party_access_notice_alert_layout_0".equals(tag)) {
                    return new i1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for third_party_access_notice_alert_layout is invalid. Received: ", tag));
            case 31:
                if ("layout/tip_card_layout_0".equals(tag)) {
                    return new k1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for tip_card_layout is invalid. Received: ", tag));
            case 32:
                if ("layout/tip_page_layout_0".equals(tag)) {
                    return new m1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for tip_page_layout is invalid. Received: ", tag));
            case 33:
                if ("layout/web_search_result_card_item_layout_0".equals(tag)) {
                    return new o1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for web_search_result_card_item_layout is invalid. Received: ", tag));
            case 34:
                if ("layout/youtube_card_item_layout_0".equals(tag)) {
                    return new q1(dataBindingComponent, view);
                }
                throw new IllegalArgumentException(e.p("The tag for youtube_card_item_layout is invalid. Received: ", tag));
            default:
                return null;
        }
    }

    @Override // androidx.databinding.DataBinderMapper
    public final int getLayoutId(String str) {
        Integer num;
        if (str == null || (num = (Integer) b9.b.f3644a.get(str)) == null) {
            return 0;
        }
        return num.intValue();
    }

    @Override // androidx.databinding.DataBinderMapper
    public final ViewDataBinding getDataBinder(DataBindingComponent dataBindingComponent, View[] viewArr, int i6) {
        if (viewArr == null || viewArr.length == 0 || f6274a.get(i6) <= 0 || viewArr[0].getTag() != null) {
            return null;
        }
        throw new RuntimeException("view must have a tag");
    }
}
