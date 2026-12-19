package com.honeyspace.ui.common.widget;

import android.graphics.drawable.Drawable;
import android.icu.number.NumberFormatter;
import android.os.LocaleList;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Locale;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetListData {
    public static final Companion Companion = new Companion(null);
    public static final int EXPAND = 4;
    public static final int EXPAND_SEARCH = 3;
    public static final int HEADER = 0;
    public static final int HEADER_EXPAND_SEARCH = 2;
    public static final int HEADER_SEARCH = 1;
    private final ComponentKey componentKey;
    private final Drawable icon;
    private final CharSequence label;
    private final Locale locale;
    private ArrayList<ShortcutData> shortcutData;
    private int type;
    private ArrayList<WidgetData> widgetData;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public WidgetListData(ComponentKey componentKey, CharSequence charSequence, Drawable drawable, ArrayList<WidgetData> arrayList, ArrayList<ShortcutData> arrayList2, int i6) {
        k.m(componentKey, "componentKey");
        k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(arrayList, "widgetData");
        k.m(arrayList2, "shortcutData");
        this.componentKey = componentKey;
        this.label = charSequence;
        this.icon = drawable;
        this.widgetData = arrayList;
        this.shortcutData = arrayList2;
        this.type = i6;
        Locale locale = LocaleList.getDefault().get(0);
        k.l(locale, "getDefault().get(0)");
        this.locale = locale;
        ArrayList<WidgetData> arrayList3 = this.widgetData;
        if (arrayList3.size() > 1) {
            nm.k.w0(arrayList3, new Comparator() { // from class: com.honeyspace.ui.common.widget.WidgetListData$special$$inlined$sortBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t10, T t11) {
                    return k.q(((WidgetData) t10).getLabel().toString(), ((WidgetData) t11).getLabel().toString());
                }
            });
        }
        ArrayList<ShortcutData> arrayList4 = this.shortcutData;
        if (arrayList4.size() > 1) {
            nm.k.w0(arrayList4, new Comparator() { // from class: com.honeyspace.ui.common.widget.WidgetListData$special$$inlined$sortBy$2
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t10, T t11) {
                    return k.q(((ShortcutData) t10).getLabel().toString(), ((ShortcutData) t11).getLabel().toString());
                }
            });
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ WidgetListData copy$default(WidgetListData widgetListData, ComponentKey componentKey, CharSequence charSequence, Drawable drawable, ArrayList arrayList, ArrayList arrayList2, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            componentKey = widgetListData.componentKey;
        }
        if ((i10 & 2) != 0) {
            charSequence = widgetListData.label;
        }
        CharSequence charSequence2 = charSequence;
        if ((i10 & 4) != 0) {
            drawable = widgetListData.icon;
        }
        Drawable drawable2 = drawable;
        if ((i10 & 8) != 0) {
            arrayList = widgetListData.widgetData;
        }
        ArrayList arrayList3 = arrayList;
        if ((i10 & 16) != 0) {
            arrayList2 = widgetListData.shortcutData;
        }
        ArrayList arrayList4 = arrayList2;
        if ((i10 & 32) != 0) {
            i6 = widgetListData.type;
        }
        return widgetListData.copy(componentKey, charSequence2, drawable2, arrayList3, arrayList4, i6);
    }

    private final String toLocaleDigits(int i6) {
        String string = NumberFormatter.withLocale(this.locale).format(Integer.valueOf(i6)).toString();
        k.l(string, "withLocale(locale).format(number).toString()");
        return string;
    }

    public final ComponentKey component1() {
        return this.componentKey;
    }

    public final CharSequence component2() {
        return this.label;
    }

    public final Drawable component3() {
        return this.icon;
    }

    public final ArrayList<WidgetData> component4() {
        return this.widgetData;
    }

    public final ArrayList<ShortcutData> component5() {
        return this.shortcutData;
    }

    public final int component6() {
        return this.type;
    }

    public final WidgetListData copy(ComponentKey componentKey, CharSequence charSequence, Drawable drawable, ArrayList<WidgetData> arrayList, ArrayList<ShortcutData> arrayList2, int i6) {
        k.m(componentKey, "componentKey");
        k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(arrayList, "widgetData");
        k.m(arrayList2, "shortcutData");
        return new WidgetListData(componentKey, charSequence, drawable, arrayList, arrayList2, i6);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof WidgetListData)) {
            return false;
        }
        WidgetListData widgetListData = (WidgetListData) obj;
        return k.d(this.componentKey, widgetListData.componentKey) && k.d(this.label, widgetListData.label) && k.d(this.icon, widgetListData.icon) && k.d(this.widgetData, widgetListData.widgetData) && k.d(this.shortcutData, widgetListData.shortcutData) && this.type == widgetListData.type;
    }

    public final ComponentKey getComponentKey() {
        return this.componentKey;
    }

    public final Drawable getIcon() {
        return this.icon;
    }

    public final CharSequence getLabel() {
        return this.label;
    }

    public final ArrayList<ShortcutData> getShortcutData() {
        return this.shortcutData;
    }

    public final String getSubLabel() {
        Iterator<T> it = this.widgetData.iterator();
        String str = "";
        while (it.hasNext()) {
            str = ((Object) str) + ((Object) ((WidgetData) it.next()).getLabel()) + ", ";
        }
        Iterator<T> it2 = this.shortcutData.iterator();
        while (it2.hasNext()) {
            str = ((Object) str) + ((Object) ((ShortcutData) it2.next()).getLabel()) + ", ";
        }
        if (str.length() < 2) {
            return "";
        }
        String strSubstring = str.substring(0, str.length() - 2);
        k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return strSubstring;
    }

    public final String getTotalCount() {
        return toLocaleDigits(this.shortcutData.size() + this.widgetData.size());
    }

    public final int getType() {
        return this.type;
    }

    public final ArrayList<WidgetData> getWidgetData() {
        return this.widgetData;
    }

    public int hashCode() {
        int iHashCode = (this.label.hashCode() + (this.componentKey.hashCode() * 31)) * 31;
        Drawable drawable = this.icon;
        return Integer.hashCode(this.type) + ((this.shortcutData.hashCode() + ((this.widgetData.hashCode() + ((iHashCode + (drawable == null ? 0 : drawable.hashCode())) * 31)) * 31)) * 31);
    }

    public final void setShortcutData(ArrayList<ShortcutData> arrayList) {
        k.m(arrayList, "<set-?>");
        this.shortcutData = arrayList;
    }

    public final void setType(int i6) {
        this.type = i6;
    }

    public final void setWidgetData(ArrayList<WidgetData> arrayList) {
        k.m(arrayList, "<set-?>");
        this.widgetData = arrayList;
    }

    public String toString() {
        ComponentKey componentKey = this.componentKey;
        CharSequence charSequence = this.label;
        return "WidgetListData(componentKey=" + componentKey + ", label=" + ((Object) charSequence) + ", icon=" + this.icon + ", widgetData=" + this.widgetData + ", shortcutData=" + this.shortcutData + ", type=" + this.type + ")";
    }
}
