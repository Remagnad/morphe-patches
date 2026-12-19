package com.honeyspace.ui.common.widget;

import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.os.UserHandle;
import cn.n;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.BixbySearchUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import com.honeyspace.ui.common.iconview.AppShortcutBadgeCreator;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.io.IOException;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.internal.f;
import nm.m;
import nm.o;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetProviderUtils implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String EASY_MODE_WIDGET_PACKAGE_NAME = "com.sec.android.app.launcher";
    private ArrayList<WidgetListData> allWidgetData;
    private final HoneyGeneratedComponentManager<HoneySpaceComponent> componentManager;
    private final Context context;
    private final ArrayList<WidgetListData> filteredEntries;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final mm.d honeyDataSource$delegate;
    private final HoneySystemSource honeySystemSource;
    private final String tag;
    private final ArrayList<ConvertWidgetListData> widgetSectionList;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static final class ConvertWidgetListData {
        private final String component;
        private final Drawable drawable;
        private final String label;

        public ConvertWidgetListData(Drawable drawable, String str, String str2) {
            k.m(drawable, "drawable");
            k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            k.m(str2, "component");
            this.drawable = drawable;
            this.label = str;
            this.component = str2;
        }

        public static /* synthetic */ ConvertWidgetListData copy$default(ConvertWidgetListData convertWidgetListData, Drawable drawable, String str, String str2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                drawable = convertWidgetListData.drawable;
            }
            if ((i6 & 2) != 0) {
                str = convertWidgetListData.label;
            }
            if ((i6 & 4) != 0) {
                str2 = convertWidgetListData.component;
            }
            return convertWidgetListData.copy(drawable, str, str2);
        }

        public final Drawable component1() {
            return this.drawable;
        }

        public final String component2() {
            return this.label;
        }

        public final String component3() {
            return this.component;
        }

        public final ConvertWidgetListData copy(Drawable drawable, String str, String str2) {
            k.m(drawable, "drawable");
            k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            k.m(str2, "component");
            return new ConvertWidgetListData(drawable, str, str2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof ConvertWidgetListData)) {
                return false;
            }
            ConvertWidgetListData convertWidgetListData = (ConvertWidgetListData) obj;
            return k.d(this.drawable, convertWidgetListData.drawable) && k.d(this.label, convertWidgetListData.label) && k.d(this.component, convertWidgetListData.component);
        }

        public final String getComponent() {
            return this.component;
        }

        public final Drawable getDrawable() {
            return this.drawable;
        }

        public final String getLabel() {
            return this.label;
        }

        public int hashCode() {
            return this.component.hashCode() + i4.e.f(this.label, this.drawable.hashCode() * 31, 31);
        }

        public String toString() {
            Drawable drawable = this.drawable;
            String str = this.label;
            String str2 = this.component;
            StringBuilder sb2 = new StringBuilder("ConvertWidgetListData(drawable=");
            sb2.append(drawable);
            sb2.append(", label=");
            sb2.append(str);
            sb2.append(", component=");
            return com.honeyspace.ui.common.parser.a.m(sb2, str2, ")");
        }
    }

    public static final class ParseConvertWidget {
        private final String drawable;
        private final String label;
        private final String packageName;

        public ParseConvertWidget(String str, String str2, String str3) {
            k.m(str, "drawable");
            k.m(str2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            k.m(str3, ParserConstants.ATTR_PACKAGE_NAME);
            this.drawable = str;
            this.label = str2;
            this.packageName = str3;
        }

        public static /* synthetic */ ParseConvertWidget copy$default(ParseConvertWidget parseConvertWidget, String str, String str2, String str3, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = parseConvertWidget.drawable;
            }
            if ((i6 & 2) != 0) {
                str2 = parseConvertWidget.label;
            }
            if ((i6 & 4) != 0) {
                str3 = parseConvertWidget.packageName;
            }
            return parseConvertWidget.copy(str, str2, str3);
        }

        public final String component1() {
            return this.drawable;
        }

        public final String component2() {
            return this.label;
        }

        public final String component3() {
            return this.packageName;
        }

        public final ParseConvertWidget copy(String str, String str2, String str3) {
            k.m(str, "drawable");
            k.m(str2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            k.m(str3, ParserConstants.ATTR_PACKAGE_NAME);
            return new ParseConvertWidget(str, str2, str3);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof ParseConvertWidget)) {
                return false;
            }
            ParseConvertWidget parseConvertWidget = (ParseConvertWidget) obj;
            return k.d(this.drawable, parseConvertWidget.drawable) && k.d(this.label, parseConvertWidget.label) && k.d(this.packageName, parseConvertWidget.packageName);
        }

        public final String getDrawable() {
            return this.drawable;
        }

        public final String getLabel() {
            return this.label;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        public int hashCode() {
            return this.packageName.hashCode() + i4.e.f(this.label, this.drawable.hashCode() * 31, 31);
        }

        public String toString() {
            String str = this.drawable;
            String str2 = this.label;
            return com.honeyspace.ui.common.parser.a.m(i4.e.m("ParseConvertWidget(drawable=", str, ", label=", str2, ", packageName="), this.packageName, ")");
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.WidgetProviderUtils$getAllWidgetsData$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.widget.WidgetProviderUtils", f = "WidgetProviderUtils.kt", i = {0, 0, 0, 1, 1, 1, 2, 2, 3, 3}, l = {219, 220, 234, 235}, m = "getAllWidgetsData", n = {"this", "shortcutMap", "map", "this", "shortcutMap", "map", "this", "map", "this", "map"}, s = {"L$0", "L$1", "L$3", "L$0", "L$1", "L$3", "L$0", "L$2", "L$0", "L$2"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WidgetProviderUtils.this.getAllWidgetsData(this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.WidgetProviderUtils$getSearchedWidgets$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.widget.WidgetProviderUtils", f = "WidgetProviderUtils.kt", i = {0, 0}, l = {69}, m = "getSearchedWidgets", n = {"this", "query"}, s = {"L$0", "L$1"})
    public static final class C03271 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C03271(Continuation<? super C03271> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WidgetProviderUtils.this.getSearchedWidgets(null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.WidgetProviderUtils$getSearchedWidgets$3, reason: invalid class name */
    public static final class AnonymousClass3 extends kotlin.jvm.internal.k implements um.e {
        public AnonymousClass3() {
            super(2);
        }

        @Override // um.e
        public final Integer invoke(WidgetListData widgetListData, WidgetListData widgetListData2) {
            WidgetProviderUtils widgetProviderUtils = WidgetProviderUtils.this;
            k.l(widgetListData, SALoggingUtils.SA_SOURCE);
            k.l(widgetListData2, "target");
            return Integer.valueOf(widgetProviderUtils.compareLabel(widgetListData, widgetListData2));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.WidgetProviderUtils$loadWidgetListIcon$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.widget.WidgetProviderUtils", f = "WidgetProviderUtils.kt", i = {0, 0, 0, 0}, l = {311}, m = "loadWidgetListIcon", n = {"this", "componentKey", "packageKey", "it"}, s = {"L$0", "L$1", "L$2", "L$3"})
    public static final class C03281 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        public C03281(Continuation<? super C03281> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WidgetProviderUtils.this.loadWidgetListIcon(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.WidgetProviderUtils$loadWidgetListLabel$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.widget.WidgetProviderUtils", f = "WidgetProviderUtils.kt", i = {}, l = {281}, m = "loadWidgetListLabel", n = {}, s = {})
    public static final class C03291 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        public C03291(Continuation<? super C03291> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WidgetProviderUtils.this.loadWidgetListLabel(null, this);
        }
    }

    @Inject
    public WidgetProviderUtils(HoneySystemSource honeySystemSource, @ApplicationContext Context context, GlobalSettingsDataSource globalSettingsDataSource) {
        k.m(honeySystemSource, "honeySystemSource");
        k.m(context, "context");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.honeySystemSource = honeySystemSource;
        this.context = context;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.tag = "WidgetProviderUtils";
        this.allWidgetData = new ArrayList<>();
        this.widgetSectionList = new ArrayList<>();
        this.filteredEntries = new ArrayList<>();
        this.componentManager = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        this.honeyDataSource$delegate = k.G(new WidgetProviderUtils$honeyDataSource$2(this));
    }

    private final boolean addConvertWidget(String str, String str2, String str3) {
        return this.widgetSectionList.add(getConvertWidgetData(str, str2, str3));
    }

    private final boolean checkWidgetWithFilteredComponent(WidgetListData widgetListData, List<ComponentKey> list) {
        if ((list instanceof Collection) && list.isEmpty()) {
            return false;
        }
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            if (k.d(((ComponentKey) it.next()).getPackageName(), widgetListData.getComponentKey().getPackageName())) {
                return true;
            }
        }
        return false;
    }

    private final ArrayList<ShortcutData> createShortcutData(List<? extends LauncherActivityInfo> list) {
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        for (LauncherActivityInfo launcherActivityInfo : list) {
            CharSequence label = launcherActivityInfo.getLabel();
            k.l(label, "it.label");
            arrayList.add(new ShortcutData(launcherActivityInfo, label, null, 4, null));
        }
        return new ArrayList<>(arrayList);
    }

    private final ArrayList<WidgetData> createWidgetData(List<? extends AppWidgetProviderInfo> list) {
        ArrayList arrayListG0 = m.G0(list);
        ArrayList arrayList = new ArrayList(n.u0(arrayListG0, 10));
        Iterator it = arrayListG0.iterator();
        while (it.hasNext()) {
            arrayList.add(new WidgetData((AppWidgetProviderInfo) it.next()));
        }
        return new ArrayList<>(arrayList);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:32:0x013c  */
    /* JADX WARN: Code duplicated, block: B:34:0x0166 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:35:0x0167  */
    /* JADX WARN: Code duplicated, block: B:38:0x0194 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:39:0x0195  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:39:0x0195 -> B:40:0x019f). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:61:0x0268 -> B:63:0x026b). Please report as a decompilation issue!!! */
    /*  JADX ERROR: StackOverflowError in pass: RegionMakerVisitor
        java.lang.StackOverflowError
        	at jadx.core.utils.BlockUtils.traverseSuccessorsUntil(BlockUtils.java:731)
        	at jadx.core.utils.BlockUtils.traverseSuccessorsUntil(BlockUtils.java:749)
        */
    public final java.lang.Object getAllWidgetsData(kotlin.coroutines.Continuation<? super mm.n> r22) {
        /*
            Method dump skipped, instruction units count: 657
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.widget.WidgetProviderUtils.getAllWidgetsData(kotlin.coroutines.Continuation):java.lang.Object");
    }

    private final List<WidgetListData> getFilteredWidgetsByContent(String str) {
        if (str == null) {
            return o.f18313e;
        }
        ArrayList<WidgetListData> arrayList = this.allWidgetData;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            WidgetListData widgetListData = (WidgetListData) obj;
            if (!isFiltered(widgetListData) && (isWidgetMatching(widgetListData, str) || isShortcutMatching(widgetListData, str))) {
                arrayList2.add(obj);
            }
        }
        return arrayList2;
    }

    private final List<WidgetListData> getFilteredWidgetsByTitle(String str) {
        if (str == null) {
            return o.f18313e;
        }
        ArrayList<WidgetListData> arrayList = this.allWidgetData;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            String string = ((WidgetListData) obj).getLabel().toString();
            Locale locale = Locale.ROOT;
            String lowerCase = string.toLowerCase(locale);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            String lowerCase2 = str.toLowerCase(locale);
            k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            if (dn.n.h0(lowerCase, lowerCase2, false)) {
                arrayList2.add(obj);
            }
        }
        return arrayList2;
    }

    private final HoneyDataSource getHoneyDataSource() {
        return (HoneyDataSource) this.honeyDataSource$delegate.getValue();
    }

    private final Drawable getLiveIcon(ComponentKey componentKey) {
        Drawable drawableLoadUnbadgedIcon = this.context.getPackageManager().getApplicationInfo(componentKey.getPackageName(), 128).loadUnbadgedIcon(this.context.getPackageManager());
        k.l(drawableLoadUnbadgedIcon, "appInfo.loadUnbadgedIcon(context.packageManager)");
        return drawableLoadUnbadgedIcon;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int getSearchedWidgets$lambda$1(um.e eVar, Object obj, Object obj2) {
        k.m(eVar, "$tmp0");
        return ((Number) eVar.invoke(obj, obj2)).intValue();
    }

    private final boolean isFiltered(WidgetListData widgetListData) {
        return this.filteredEntries.contains(widgetListData);
    }

    private final boolean isShortcutMatching(WidgetListData widgetListData, String str) {
        ArrayList<ShortcutData> shortcutData = widgetListData.getShortcutData();
        if ((shortcutData instanceof Collection) && shortcutData.isEmpty()) {
            return false;
        }
        Iterator<T> it = shortcutData.iterator();
        while (it.hasNext()) {
            String string = ((ShortcutData) it.next()).getLabel().toString();
            Locale locale = Locale.ROOT;
            String lowerCase = string.toLowerCase(locale);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            String lowerCase2 = String.valueOf(str).toLowerCase(locale);
            k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            if (dn.n.h0(lowerCase, lowerCase2, false)) {
                return true;
            }
        }
        return false;
    }

    private final boolean isWidgetMatching(WidgetListData widgetListData, String str) {
        ArrayList<WidgetData> widgetData = widgetListData.getWidgetData();
        if ((widgetData instanceof Collection) && widgetData.isEmpty()) {
            return false;
        }
        for (WidgetData widgetData2 : widgetData) {
            if (widgetData2.getLabel().length() == 0) {
                String strLoadLabel = widgetData2.getProviderInfo().loadLabel(this.context.getPackageManager());
                k.l(strLoadLabel, "it.providerInfo.loadLabel(context.packageManager)");
                widgetData2.setLabel(strLoadLabel);
            }
            String string = widgetData2.getLabel().toString();
            Locale locale = Locale.ROOT;
            String lowerCase = string.toLowerCase(locale);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            String lowerCase2 = String.valueOf(str).toLowerCase(locale);
            k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            if (dn.n.h0(lowerCase, lowerCase2, false)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object loadWidgetListLabel(ComponentKey componentKey, Continuation<? super CharSequence> continuation) {
        C03291 c03291;
        Object next;
        CharSequence label;
        if (continuation instanceof C03291) {
            c03291 = (C03291) continuation;
            int i6 = c03291.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03291.label = i6 - Integer.MIN_VALUE;
            } else {
                c03291 = new C03291(continuation);
            }
        } else {
            c03291 = new C03291(continuation);
        }
        Object appIconAndLabel = c03291.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03291.label;
        if (i10 == 0) {
            uh.a.l0(appIconAndLabel);
            Iterator<T> it = this.widgetSectionList.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!k.d(((ConvertWidgetListData) next).getComponent(), componentKey.getPackageName()));
            ConvertWidgetListData convertWidgetListData = (ConvertWidgetListData) next;
            if (convertWidgetListData != null) {
                return convertWidgetListData.getLabel();
            }
            ComponentKey packageKey = this.honeySystemSource.getIconSource().getPackageKey(componentKey.getPackageName(), componentKey.getUser());
            IconSource iconSource = this.honeySystemSource.getIconSource();
            c03291.label = 1;
            appIconAndLabel = iconSource.getAppIconAndLabel(packageKey, true, c03291);
            if (appIconAndLabel == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(appIconAndLabel);
        }
        IconAndLabel iconAndLabel = (IconAndLabel) appIconAndLabel;
        return (iconAndLabel == null || (label = iconAndLabel.getLabel()) == null) ? "" : label;
    }

    private final void removeEasyModeWidget(Map<ComponentKey, List<AppWidgetProviderInfo>> map) {
        ComponentName componentName = new ComponentName("com.sec.android.app.launcher", "com.sec.android.app.launcher.");
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        k.l(userHandleMyUserHandle, "myUserHandle()");
        map.remove(new ComponentKey(componentName, userHandleMyUserHandle));
    }

    private final void removeNonFilteredWidget(String str) {
        int i6;
        if (str == null) {
            return;
        }
        ArrayList<WidgetListData> arrayList = this.filteredEntries;
        ArrayList<WidgetListData> arrayList2 = new ArrayList();
        Iterator<T> it = arrayList.iterator();
        while (true) {
            i6 = 0;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            String string = ((WidgetListData) next).getLabel().toString();
            Locale locale = Locale.ROOT;
            String lowerCase = string.toLowerCase(locale);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            String lowerCase2 = str.toLowerCase(locale);
            k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            if (!dn.n.h0(lowerCase, lowerCase2, false)) {
                arrayList2.add(next);
            }
        }
        for (WidgetListData widgetListData : arrayList2) {
            widgetListData.getWidgetData().removeIf(new d(i6, new WidgetProviderUtils$removeNonFilteredWidget$2$1(this, str)));
            widgetListData.getShortcutData().removeIf(new d(1, new WidgetProviderUtils$removeNonFilteredWidget$2$2(str)));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeNonFilteredWidget$lambda$5$lambda$3(um.c cVar, Object obj) {
        k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeNonFilteredWidget$lambda$5$lambda$4(um.c cVar, Object obj) {
        k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    private final void removeWidgetIfAppIsHidden(Map<ComponentKey, List<AppWidgetProviderInfo>> map, Map<ComponentKey, List<LauncherActivityInfo>> map2) {
        Iterator<T> it = getHoneyDataSource().getHiddenAppList().iterator();
        while (it.hasNext()) {
            String str = (String) dn.n.D0(String.valueOf(((ItemData) it.next()).getComponent()), new String[]{"/"}).get(0);
            ComponentName componentName = new ComponentName(str, com.honeyspace.ui.common.parser.a.j(str, "."));
            UserHandle userHandleMyUserHandle = Process.myUserHandle();
            k.l(userHandleMyUserHandle, "myUserHandle()");
            ComponentKey componentKey = new ComponentKey(componentName, userHandleMyUserHandle);
            map.remove(componentKey);
            map2.remove(componentKey);
        }
    }

    public final int compareLabel(WidgetListData widgetListData, WidgetListData widgetListData2) {
        k.m(widgetListData, SALoggingUtils.SA_SOURCE);
        k.m(widgetListData2, "target");
        return Collator.getInstance().compare(widgetListData.getLabel().toString(), widgetListData2.getLabel().toString());
    }

    public final ConvertWidgetListData getConvertWidgetData(String str, String str2, String str3) {
        k.m(str, "drawable");
        k.m(str2, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(str3, ParserConstants.ATTR_PACKAGE_NAME);
        PackageManager packageManager = this.context.getPackageManager();
        Resources resources = this.context.getResources();
        String strSubstring = str.substring(1);
        k.l(strSubstring, "this as java.lang.String).substring(startIndex)");
        Drawable drawableSemGetDrawableForIconTray = packageManager.semGetDrawableForIconTray(resources.getDrawable(Integer.parseInt(strSubstring), null), 16);
        k.l(drawableSemGetDrawableForIconTray, "context.packageManager.s…SK_SQUIRCLE\n            )");
        Resources resources2 = this.context.getResources();
        String strSubstring2 = str2.substring(1);
        k.l(strSubstring2, "this as java.lang.String).substring(startIndex)");
        String string = resources2.getString(Integer.parseInt(strSubstring2), null);
        k.l(string, "context.resources.getStr…       null\n            )");
        return new ConvertWidgetListData(drawableSemGetDrawableForIconTray, string, str3);
    }

    public final List<WidgetListData> getSearchResultsByBixby(String str) {
        if (str != null) {
            try {
                List<ComponentKey> searchResult = BixbySearchUtils.INSTANCE.getSearchResult(this.context, str);
                if (searchResult != null) {
                    LogTagBuildersKt.info(this, "component searched by bixby : " + searchResult);
                    ArrayList<WidgetListData> arrayList = this.allWidgetData;
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj : arrayList) {
                        if (checkWidgetWithFilteredComponent((WidgetListData) obj, searchResult)) {
                            arrayList2.add(obj);
                        }
                    }
                    return arrayList2;
                }
            } catch (Exception unused) {
                throw new IllegalArgumentException(HoneySpaceConstants.MSG_NOT_SUPPORT_FINDER_SEARCH);
            }
        }
        return o.f18313e;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object getSearchedWidgets(String str, Continuation<? super List<WidgetListData>> continuation) {
        C03271 c03271;
        if (continuation instanceof C03271) {
            c03271 = (C03271) continuation;
            int i6 = c03271.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03271.label = i6 - Integer.MIN_VALUE;
            } else {
                c03271 = new C03271(continuation);
            }
        } else {
            c03271 = new C03271(continuation);
        }
        Object obj = c03271.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03271.label;
        int i11 = 1;
        if (i10 == 0) {
            uh.a.l0(obj);
            Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getMINIMAL_BATTERY_USE()).getValue();
            if (num != null && num.intValue() == 1) {
                LogTagBuildersKt.info(this, "widgets search disabled in Maximum Power Saving Mode");
                return new ArrayList();
            }
            for (ParseConvertWidget parseConvertWidget : parseConvertWidget()) {
                addConvertWidget(parseConvertWidget.getDrawable(), parseConvertWidget.getLabel(), parseConvertWidget.getPackageName());
            }
            c03271.L$0 = this;
            c03271.L$1 = str;
            c03271.label = 1;
            if (getAllWidgetsData(c03271) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str = (String) c03271.L$1;
            this = (WidgetProviderUtils) c03271.L$0;
            uh.a.l0(obj);
        }
        this.filteredEntries.addAll(this.getFilteredWidgetsByTitle(str));
        this.filteredEntries.addAll(this.getFilteredWidgetsByContent(str));
        this.removeNonFilteredWidget(str);
        LogTagBuildersKt.info(this, "total filtered search results : " + this.filteredEntries.size());
        return m.R0(this.filteredEntries, new c(i11, this.new AnonymousClass3()));
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    /* JADX WARN: Code duplicated, block: B:48:0x010f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:49:0x0110  */
    /* JADX WARN: Code duplicated, block: B:51:0x011a  */
    /* JADX WARN: Code duplicated, block: B:63:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object loadWidgetListIcon(ArrayList<ConvertWidgetListData> arrayList, ComponentKey componentKey, Continuation<? super Drawable> continuation) {
        C03281 c03281;
        Object next;
        ComponentKey packageKey;
        WidgetProviderUtils widgetProviderUtils;
        Context context;
        Drawable liveIcon;
        Drawable drawable;
        AppShortcutBadge appShortcutBadgeCreate;
        Drawable drawable2;
        Bitmap icon;
        if (continuation instanceof C03281) {
            c03281 = (C03281) continuation;
            int i6 = c03281.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c03281.label = i6 - Integer.MIN_VALUE;
            } else {
                c03281 = new C03281(continuation);
            }
        } else {
            c03281 = new C03281(continuation);
        }
        Object obj = c03281.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c03281.label;
        if (i10 == 0) {
            uh.a.l0(obj);
            Iterator<T> it = arrayList.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!k.d(((ConvertWidgetListData) next).getComponent(), componentKey.getPackageName()));
            ConvertWidgetListData convertWidgetListData = (ConvertWidgetListData) next;
            if (convertWidgetListData != null) {
                if (k.d(componentKey.getUser(), Process.myUserHandle())) {
                    return convertWidgetListData.getDrawable();
                }
                AppShortcutBadge appShortcutBadgeCreate2 = AppShortcutBadgeCreator.INSTANCE.create(this.context, componentKey);
                return (appShortcutBadgeCreate2 == null || (drawable = appShortcutBadgeCreate2.get(convertWidgetListData.getDrawable(), convertWidgetListData.getDrawable().getIntrinsicWidth())) == null) ? convertWidgetListData.getDrawable() : drawable;
            }
            packageKey = this.honeySystemSource.getIconSource().getPackageKey(componentKey.getPackageName(), componentKey.getUser());
            Context context2 = this.context;
            if (((Boolean) LiveIconSupplier.Companion.isAttachable().invoke(componentKey)).booleanValue()) {
                liveIcon = getLiveIcon(componentKey);
            } else {
                IconSource iconSource = this.honeySystemSource.getIconSource();
                c03281.L$0 = this;
                c03281.L$1 = componentKey;
                c03281.L$2 = packageKey;
                c03281.L$3 = context2;
                c03281.label = 1;
                Object appIconAndLabel = iconSource.getAppIconAndLabel(packageKey, true, c03281);
                if (appIconAndLabel == coroutine_suspended) {
                    return coroutine_suspended;
                }
                widgetProviderUtils = this;
                context = context2;
                obj = appIconAndLabel;
            }
            if (componentKey.getUser().semGetIdentifier() == UserHandle.semGetMyUserId()) {
                return liveIcon;
            }
            appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(this.context, packageKey);
            if (liveIcon != null) {
                return (appShortcutBadgeCreate != null || (drawable2 = appShortcutBadgeCreate.get(liveIcon, liveIcon.getIntrinsicWidth())) == null) ? liveIcon : drawable2;
            }
            return null;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        context = (Context) c03281.L$3;
        packageKey = (ComponentKey) c03281.L$2;
        componentKey = (ComponentKey) c03281.L$1;
        widgetProviderUtils = (WidgetProviderUtils) c03281.L$0;
        uh.a.l0(obj);
        IconAndLabel iconAndLabel = (IconAndLabel) obj;
        if (iconAndLabel == null || (icon = iconAndLabel.getIcon()) == null) {
            liveIcon = null;
        } else {
            Resources resources = context.getResources();
            k.l(resources, "it.resources");
            liveIcon = new BitmapDrawable(resources, icon);
        }
        this = widgetProviderUtils;
        if (componentKey.getUser().semGetIdentifier() == UserHandle.semGetMyUserId()) {
            return liveIcon;
        }
        appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(this.context, packageKey);
        if (liveIcon != null) {
            if (appShortcutBadgeCreate != null) {
            }
        }
        return null;
    }

    public final ArrayList<ParseConvertWidget> parseConvertWidget() throws XmlPullParserException, IOException {
        int next;
        ArrayList<ParseConvertWidget> arrayList = new ArrayList<>();
        XmlResourceParser xml = this.context.getResources().getXml(R.xml.widget_sections);
        int depth = xml.getDepth();
        do {
            next = xml.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        while (true) {
            int next2 = xml.next();
            if ((next2 == 3 && xml.getDepth() <= depth) || next2 == 1) {
                break;
            }
            if (next2 == 2) {
                String attributeValue = xml.getAttributeValue(0);
                k.l(attributeValue, "parser.getAttributeValue(0)");
                String attributeValue2 = xml.getAttributeValue(1);
                k.l(attributeValue2, "parser.getAttributeValue(1)");
                String attributeValue3 = xml.getAttributeValue(2);
                k.l(attributeValue3, "parser.getAttributeValue(2)");
                arrayList.add(new ParseConvertWidget(attributeValue, attributeValue2, attributeValue3));
            }
        }
        return arrayList;
    }
}
