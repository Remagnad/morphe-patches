package com.honeyspace.ui.common.pageindicator;

import android.support.v4.media.e;
import androidx.databinding.BindingAdapter;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.trace.TraceUtils;
import kotlin.jvm.internal.k;
import mm.f;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class PageIndicatorBindingAdapters implements LogTag {
    public static final PageIndicatorBindingAdapters INSTANCE = new PageIndicatorBindingAdapters();
    private static final String tag = "PageIndicatorView";

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pageindicator.PageIndicatorBindingAdapters$setHomeMarker$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        final /* synthetic */ PageIndicatorView $pageIndicatorView;
        final /* synthetic */ f $plusPage;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(f fVar, PageIndicatorView pageIndicatorView) {
            super(0);
            this.$plusPage = fVar;
            this.$pageIndicatorView = pageIndicatorView;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m164invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m164invoke() {
            LogTagBuildersKt.info(PageIndicatorBindingAdapters.INSTANCE, "change plusPage : " + this.$plusPage + ", " + this.$pageIndicatorView);
            if (((Boolean) this.$plusPage.f17966e).booleanValue()) {
                this.$pageIndicatorView.showCustomMarker(2);
                return;
            }
            this.$pageIndicatorView.hideCustomMarker(2);
            if (((Boolean) this.$plusPage.f17967h).booleanValue()) {
                this.$pageIndicatorView.updatePlusPageView();
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pageindicator.PageIndicatorBindingAdapters$setMarkersCount$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02831 extends k implements a {
        final /* synthetic */ int $count;
        final /* synthetic */ PageIndicatorView $pageIndicatorView;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02831(int i6, PageIndicatorView pageIndicatorView) {
            super(0);
            this.$count = i6;
            this.$pageIndicatorView = pageIndicatorView;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m165invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m165invoke() {
            LogTagBuildersKt.info(PageIndicatorBindingAdapters.INSTANCE, "change pageCount : " + this.$count + ", " + this.$pageIndicatorView);
            this.$pageIndicatorView.setMarkersCount(this.$count);
            this.$pageIndicatorView.updateActiveMarker(this.$count);
        }
    }

    private PageIndicatorBindingAdapters() {
    }

    @BindingAdapter({"loading"})
    public static final void loadComplete(PageIndicatorView pageIndicatorView, boolean z2) {
        gi.k.m(pageIndicatorView, "pageIndicatorView");
        LogTagBuildersKt.info(INSTANCE, "pageIndicatorView loading = " + z2 + ", " + pageIndicatorView);
        pageIndicatorView.setLoading(z2);
    }

    @BindingAdapter({"current_page"})
    public static final void setActiveMarker(PageIndicatorView pageIndicatorView, int i6) {
        gi.k.m(pageIndicatorView, "pageIndicatorView");
        LogTagBuildersKt.info(INSTANCE, "change current page : " + i6 + ", " + pageIndicatorView);
        pageIndicatorView.setActiveMarker(i6);
    }

    @BindingAdapter({"default_page"})
    public static final void setHomeMarker(PageIndicatorView pageIndicatorView, int i6) {
        gi.k.m(pageIndicatorView, "pageIndicatorView");
        LogTagBuildersKt.info(INSTANCE, "change defaultIndex : " + i6 + ", " + pageIndicatorView);
        pageIndicatorView.setHomeMarker(i6);
        pageIndicatorView.setActiveMarker(pageIndicatorView.getCurrentPageValue());
    }

    @BindingAdapter({"page_count"})
    public static final void setMarkersCount(PageIndicatorView pageIndicatorView, int i6) {
        gi.k.m(pageIndicatorView, "pageIndicatorView");
        TraceUtils.INSTANCE.setTag(e.l("PageIndicator setMarkersCount ", i6), new C02831(i6, pageIndicatorView));
    }

    @BindingAdapter({"change_state"})
    public static final void setState(PageIndicatorView pageIndicatorView, int i6) {
        gi.k.m(pageIndicatorView, "pageIndicatorView");
        LogTagBuildersKt.info(INSTANCE, "change state : " + i6 + ", " + pageIndicatorView);
        pageIndicatorView.updateState(i6);
        pageIndicatorView.setState(i6);
        pageIndicatorView.addPageIndicatorBorder();
    }

    @BindingAdapter({"show_minus_one_page"})
    public static final void showMinusOnePage(PageIndicatorView pageIndicatorView, boolean z2) {
        gi.k.m(pageIndicatorView, "pageIndicatorView");
        LogTagBuildersKt.info(INSTANCE, "change showMinusOnePage : " + z2 + ", " + pageIndicatorView);
        if (z2) {
            pageIndicatorView.showCustomMarker(3);
        } else {
            pageIndicatorView.hideCustomMarker(3);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    @BindingAdapter({"emptyPage"})
    public static final void setHomeMarker(PageIndicatorView pageIndicatorView, f fVar) {
        gi.k.m(pageIndicatorView, "pageIndicatorView");
        gi.k.m(fVar, "plusPage");
        TraceUtils.INSTANCE.setTag("PageIndicator setHomeMarker", new AnonymousClass1(fVar, pageIndicatorView));
    }
}
