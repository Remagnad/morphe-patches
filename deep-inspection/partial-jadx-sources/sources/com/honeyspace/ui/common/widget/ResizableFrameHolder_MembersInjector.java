package com.honeyspace.ui.common.widget;

import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import dagger.MembersInjector;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class ResizableFrameHolder_MembersInjector implements MembersInjector<ResizableFrameHolder> {
    private final Provider<QuickOptionUtil> quickOptionUtilProvider;
    private final Provider<WidgetSizeUtil> widgetSizeUtilProvider;

    public ResizableFrameHolder_MembersInjector(Provider<WidgetSizeUtil> provider, Provider<QuickOptionUtil> provider2) {
        this.widgetSizeUtilProvider = provider;
        this.quickOptionUtilProvider = provider2;
    }

    public static MembersInjector<ResizableFrameHolder> create(Provider<WidgetSizeUtil> provider, Provider<QuickOptionUtil> provider2) {
        return new ResizableFrameHolder_MembersInjector(provider, provider2);
    }

    public static void injectQuickOptionUtil(ResizableFrameHolder resizableFrameHolder, QuickOptionUtil quickOptionUtil) {
        resizableFrameHolder.quickOptionUtil = quickOptionUtil;
    }

    public static void injectWidgetSizeUtil(ResizableFrameHolder resizableFrameHolder, WidgetSizeUtil widgetSizeUtil) {
        resizableFrameHolder.widgetSizeUtil = widgetSizeUtil;
    }

    @Override // dagger.MembersInjector
    public void injectMembers(ResizableFrameHolder resizableFrameHolder) {
        injectWidgetSizeUtil(resizableFrameHolder, this.widgetSizeUtilProvider.get());
        injectQuickOptionUtil(resizableFrameHolder, this.quickOptionUtilProvider.get());
    }
}
