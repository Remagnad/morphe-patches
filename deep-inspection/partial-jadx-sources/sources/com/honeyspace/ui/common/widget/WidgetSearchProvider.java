package com.honeyspace.ui.common.widget;

import android.content.ComponentName;
import android.content.ContentProvider;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.R;
import com.samsung.android.lib.galaxyfinder.search.api.SamsungSearchProvider;
import dagger.hilt.android.EntryPointAccessors;
import gi.k;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.v;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;
import mm.n;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetSearchProvider extends SamsungSearchProvider implements LogTag {
    public static final String APP_ID = "appID";
    public static final Companion Companion = new Companion(null);
    public static final String INTENT_EXTRA_KEY_SEARCH_WIDGET_ITEM = "search_widget_item";
    public static final String KEY_SFINDER_SEARCH_WIDGET_ITEM = "sfinder_search_widget_item";
    public static final String KEY_SFINDER_SEARCH_WIDGET_USER = "sfinder_search_widget_user";
    public static final String LAUNCHER_CLASS = "com.sec.android.app.launcher.activities.LauncherActivity";
    public static final String LAUNCHER_PACKAGE = "com.sec.android.app.launcher";
    public static final String MIME_TYPE_PNG = "image/png";
    public static final String WIDGET_SEARCH_PROVIDER_AUTHORITIES = "com.honeyspace.ui.common.widget.WidgetSearchProvider";
    private final String tag = "WidgetSearchProvider";
    private ArrayList<WidgetListData> searchedWidgets = new ArrayList<>();
    private final ContentProvider.PipeDataWriter<Bitmap> bitmapWriter = new e(0);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public interface WidgetSearchProviderEntryPoint {
        WidgetProviderUtils widgetProviderUtils();
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.WidgetSearchProvider$getSearchResult$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.widget.WidgetSearchProvider$getSearchResult$1", f = "WidgetSearchProvider.kt", i = {}, l = {109}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        final /* synthetic */ v $isBixbySearch;
        final /* synthetic */ int $limit;
        final /* synthetic */ String $query;
        final /* synthetic */ WidgetProviderUtils $widgetProviderUtils;
        int label;
        final /* synthetic */ WidgetSearchProvider this$0;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.WidgetSearchProvider$getSearchResult$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.widget.WidgetSearchProvider$getSearchResult$1$1", f = "WidgetSearchProvider.kt", i = {}, l = {110}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00931 extends SuspendLambda implements um.e {
            final /* synthetic */ v $isBixbySearch;
            final /* synthetic */ int $limit;
            final /* synthetic */ String $query;
            final /* synthetic */ WidgetProviderUtils $widgetProviderUtils;
            int label;
            final /* synthetic */ WidgetSearchProvider this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00931(WidgetProviderUtils widgetProviderUtils, String str, v vVar, WidgetSearchProvider widgetSearchProvider, int i6, Continuation<? super C00931> continuation) {
                super(2, continuation);
                this.$widgetProviderUtils = widgetProviderUtils;
                this.$query = str;
                this.$isBixbySearch = vVar;
                this.this$0 = widgetSearchProvider;
                this.$limit = i6;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00931(this.$widgetProviderUtils, this.$query, this.$isBixbySearch, this.this$0, this.$limit, continuation);
            }

            /* JADX WARN: Code duplicated, block: B:21:0x003a  */
            /* JADX WARN: Code duplicated, block: B:23:0x003e  */
            /* JADX WARN: Code duplicated, block: B:24:0x0045  */
            /* JADX WARN: Code duplicated, block: B:27:0x004c  */
            /* JADX WARN: Code duplicated, block: B:30:0x0068  */
            /* JADX WARN: Code duplicated, block: B:36:0x0079 A[SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:38:0x0062 A[SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:40:? A[RETURN, SYNTHETIC] */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                List<WidgetListData> searchResultsByBixby;
                boolean z2;
                HashSet hashSet;
                ArrayList arrayList;
                WidgetProviderUtils widgetProviderUtils;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    uh.a.l0(obj);
                    WidgetProviderUtils widgetProviderUtils2 = this.$widgetProviderUtils;
                    if (widgetProviderUtils2 != null) {
                        String str = this.$query;
                        this.label = 1;
                        obj = widgetProviderUtils2.getSearchedWidgets(str, this);
                        if (obj == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        searchResultsByBixby = null;
                    }
                    z2 = false;
                    if (searchResultsByBixby != null && searchResultsByBixby.isEmpty()) {
                        z2 = true;
                    }
                    if (z2) {
                        widgetProviderUtils = this.$widgetProviderUtils;
                        if (widgetProviderUtils != null) {
                            searchResultsByBixby = widgetProviderUtils.getSearchResultsByBixby(this.$query);
                        } else {
                            searchResultsByBixby = null;
                        }
                        this.$isBixbySearch.f16615e = true;
                    }
                    if (searchResultsByBixby != null) {
                        return null;
                    }
                    WidgetSearchProvider widgetSearchProvider = this.this$0;
                    int i10 = this.$limit;
                    ArrayList<WidgetListData> searchedWidgets = widgetSearchProvider.getSearchedWidgets();
                    hashSet = new HashSet();
                    arrayList = new ArrayList();
                    for (Object obj2 : searchResultsByBixby) {
                        if (hashSet.add(((WidgetListData) obj2).getComponentKey())) {
                            arrayList.add(obj2);
                        }
                    }
                    return Boxing.boxBoolean(searchedWidgets.addAll(m.S0(arrayList, i10)));
                }
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                searchResultsByBixby = (List) obj;
                z2 = false;
                if (searchResultsByBixby != null) {
                    z2 = true;
                }
                if (z2) {
                    widgetProviderUtils = this.$widgetProviderUtils;
                    if (widgetProviderUtils != null) {
                        searchResultsByBixby = widgetProviderUtils.getSearchResultsByBixby(this.$query);
                    } else {
                        searchResultsByBixby = null;
                    }
                    this.$isBixbySearch.f16615e = true;
                }
                if (searchResultsByBixby != null) {
                    return null;
                }
                WidgetSearchProvider widgetSearchProvider2 = this.this$0;
                int i11 = this.$limit;
                ArrayList<WidgetListData> searchedWidgets2 = widgetSearchProvider2.getSearchedWidgets();
                hashSet = new HashSet();
                arrayList = new ArrayList();
                while (r6.hasNext()) {
                    if (hashSet.add(((WidgetListData) obj2).getComponentKey())) {
                        arrayList.add(obj2);
                    }
                }
                return Boxing.boxBoolean(searchedWidgets2.addAll(m.S0(arrayList, i11)));
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
                return ((C00931) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(WidgetProviderUtils widgetProviderUtils, String str, v vVar, WidgetSearchProvider widgetSearchProvider, int i6, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$widgetProviderUtils = widgetProviderUtils;
            this.$query = str;
            this.$isBixbySearch = vVar;
            this.this$0 = widgetSearchProvider;
            this.$limit = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$widgetProviderUtils, this.$query, this.$isBixbySearch, this.this$0, this.$limit, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MainCoroutineDispatcher main = Dispatchers.getMain();
                C00931 c00931 = new C00931(this.$widgetProviderUtils, this.$query, this.$isBixbySearch, this.this$0, this.$limit, null);
                this.label = 1;
                obj = BuildersKt.withContext(main, c00931, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return obj;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void bitmapWriter$lambda$1(ParcelFileDescriptor parcelFileDescriptor, Uri uri, String str, Bundle bundle, Bitmap bitmap) {
        ParcelFileDescriptor.AutoCloseOutputStream autoCloseOutputStream = new ParcelFileDescriptor.AutoCloseOutputStream(parcelFileDescriptor);
        if (bitmap != null) {
            try {
                bitmap.compress(Bitmap.CompressFormat.PNG, 100, autoCloseOutputStream);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(autoCloseOutputStream, th2);
                    throw th3;
                }
            }
        }
        k9.c.l(autoCloseOutputStream, null);
    }

    private final Bitmap getIconBitmap(WidgetListData widgetListData) {
        Drawable icon = widgetListData.getIcon();
        if (icon instanceof BitmapDrawable) {
            BitmapDrawable bitmapDrawable = (BitmapDrawable) icon;
            if (bitmapDrawable.getBitmap() != null) {
                return bitmapDrawable.getBitmap();
            }
        }
        if (icon == null) {
            return null;
        }
        int intrinsicWidth = icon.getIntrinsicWidth();
        if (1 >= intrinsicWidth) {
            intrinsicWidth = 1;
        }
        int intrinsicHeight = icon.getIntrinsicHeight();
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(intrinsicWidth, 1 < intrinsicHeight ? intrinsicHeight : 1, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        icon.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        icon.draw(canvas);
        return bitmapCreateBitmap;
    }

    private final lg.a getSearchResultItem(int i6, String str, boolean z2) {
        WidgetListData widgetListData = this.searchedWidgets.get(i6);
        k.l(widgetListData, "searchedWidgets[index]");
        WidgetListData widgetListData2 = widgetListData;
        String string = widgetListData2.getComponentKey().toString();
        String strFlattenToString = widgetListData2.getComponentKey().getComponentName().flattenToString();
        LogTagBuildersKt.info(this, "searched widget component info : " + strFlattenToString);
        CharSequence label = widgetListData2.getLabel();
        String totalCount = widgetListData2.getTotalCount();
        Uri uri = Uri.parse("content://com.honeyspace.ui.common.widget.WidgetSearchProvider/" + string);
        Intent intentMakeAppLaunchIntent = makeAppLaunchIntent();
        intentMakeAppLaunchIntent.putExtra(KEY_SFINDER_SEARCH_WIDGET_ITEM, strFlattenToString);
        intentMakeAppLaunchIntent.putExtra(KEY_SFINDER_SEARCH_WIDGET_USER, widgetListData2.getComponentKey().getUser());
        return new lg.c(uri, label.toString(), z2 ? "" : getSublabel(widgetListData2, str), totalCount, new v0.c(intentMakeAppLaunchIntent));
    }

    private final String getSublabel(WidgetListData widgetListData, String str) {
        if (str == null) {
            return "";
        }
        String string = widgetListData.getLabel().toString();
        Locale locale = Locale.ROOT;
        String lowerCase = string.toLowerCase(locale);
        k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        String lowerCase2 = str.toLowerCase(locale);
        k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        if (!dn.n.h0(lowerCase, lowerCase2, false)) {
            return widgetListData.getSubLabel();
        }
        LogTagBuildersKt.info(this, "skip subtitle if title matches with query");
        return "";
    }

    @Override // com.samsung.android.lib.galaxyfinder.search.api.SamsungSearchProvider
    public Icon getModuleIcon() {
        Icon iconCreateWithResource = Icon.createWithResource(getContext(), R.drawable.sfinder_module_widget_icon);
        k.l(iconCreateWithResource, "createWithResource(conte…inder_module_widget_icon)");
        return iconCreateWithResource;
    }

    @Override // com.samsung.android.lib.galaxyfinder.search.api.SamsungSearchProvider
    public String getModuleLabel() {
        Resources resources;
        Context context = getContext();
        if (context == null || (resources = context.getResources()) == null) {
            return null;
        }
        return resources.getString(R.string.widgets);
    }

    @Override // com.samsung.android.lib.galaxyfinder.search.api.SamsungSearchProvider
    public kg.a getSearchResult(String str, int i6, CancellationSignal cancellationSignal) {
        Context context = getContext();
        WidgetSearchProviderEntryPoint widgetSearchProviderEntryPoint = context != null ? (WidgetSearchProviderEntryPoint) EntryPointAccessors.fromApplication(context, WidgetSearchProviderEntryPoint.class) : null;
        WidgetProviderUtils widgetProviderUtils = widgetSearchProviderEntryPoint != null ? widgetSearchProviderEntryPoint.widgetProviderUtils() : null;
        kg.c cVar = new kg.c(str);
        LogTagBuildersKt.info(this, "start widget search for finder");
        this.searchedWidgets.clear();
        v vVar = new v();
        BuildersKt__BuildersKt.runBlocking$default(null, new AnonymousClass1(widgetProviderUtils, str, vVar, this, i6, null), 1, null);
        LogTagBuildersKt.info(this, "total searched results : " + this.searchedWidgets.size());
        int size = this.searchedWidgets.size();
        for (int i10 = 0; i10 < size; i10++) {
            if (cancellationSignal != null && cancellationSignal.isCanceled()) {
                return cVar;
            }
            lg.a searchResultItem = getSearchResultItem(i10, str, vVar.f16615e);
            k.k(searchResultItem, "null cannot be cast to non-null type com.samsung.android.lib.galaxyfinder.search.api.search.item.WidgetSearchResultItem");
            lg.c cVar2 = (lg.c) searchResultItem;
            Class cls = cVar.f16536b;
            if (!cls.isAssignableFrom(lg.c.class)) {
                throw new ClassCastException("Class '" + lg.c.class.getSimpleName() + "' cannot be converted to '" + cls.getSimpleName() + "'.");
            }
            cVar.f16537c.add(cVar2);
        }
        return cVar;
    }

    public final ArrayList<WidgetListData> getSearchedWidgets() {
        return this.searchedWidgets;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.samsung.android.lib.galaxyfinder.search.api.SamsungSearchProvider
    public Intent makeAppLaunchIntent() {
        Intent intent = new Intent();
        intent.setComponent(new ComponentName(LAUNCHER_PACKAGE, LAUNCHER_CLASS));
        return intent;
    }

    @Override // com.samsung.android.lib.galaxyfinder.search.api.SamsungSearchProvider
    public Intent makeInAppSearchIntent() {
        Intent intent = new Intent();
        intent.setComponent(new ComponentName(LAUNCHER_PACKAGE, LAUNCHER_CLASS));
        intent.putExtra(INTENT_EXTRA_KEY_SEARCH_WIDGET_ITEM, ParserConstants.VALUE_TRUE);
        return intent;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String str) {
        k.m(uri, "uri");
        k.m(str, "mode");
        try {
            String string = uri.toString();
            k.l(string, "uri.toString()");
            Bitmap iconBitmap = getIconBitmap(string);
            ParcelFileDescriptor parcelFileDescriptorOpenPipeHelper = iconBitmap != null ? openPipeHelper(uri, MIME_TYPE_PNG, null, iconBitmap, this.bitmapWriter) : null;
            if (parcelFileDescriptorOpenPipeHelper == null) {
                return null;
            }
            return parcelFileDescriptorOpenPipeHelper;
        } catch (Exception e3) {
            e3.printStackTrace();
            return null;
        }
    }

    public final void setSearchedWidgets(ArrayList<WidgetListData> arrayList) {
        k.m(arrayList, "<set-?>");
        this.searchedWidgets = arrayList;
    }

    private final Bitmap getIconBitmap(String str) {
        Object next;
        Iterator<T> it = this.searchedWidgets.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!dn.n.h0(str, ((WidgetListData) next).getComponentKey().toString(), false));
        WidgetListData widgetListData = (WidgetListData) next;
        if (widgetListData != null) {
            return getIconBitmap(widgetListData);
        }
        return null;
    }
}
