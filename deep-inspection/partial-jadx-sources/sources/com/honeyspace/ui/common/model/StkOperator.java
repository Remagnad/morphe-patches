package com.honeyspace.ui.common.model;

import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemData;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Collection;
import java.util.List;
import java.util.ListIterator;
import javax.inject.Inject;
import kotlin.jvm.internal.f;
import nm.m;
import nm.o;

/* JADX INFO: loaded from: classes2.dex */
public final class StkOperator implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String[] STK_PKG_LIST = {"com.android.stk", "com.android.stk2"};
    public static final String STK_SPLIT = ";";
    private final Context context;
    private final SharedPreferences prefs;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final String[] getSTK_PKG_LIST() {
            return StkOperator.STK_PKG_LIST;
        }
    }

    @Inject
    public StkOperator(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "StkOperator";
        SharedPreferences sharedPreferences = context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
        k.l(sharedPreferences, "context.getSharedPrefere…xt.MODE_PRIVATE\n        )");
        this.prefs = sharedPreferences;
    }

    public final void backupStkPosition(HoneyType honeyType, String str, ItemData itemData) {
        k.m(honeyType, "honeyType");
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(itemData, "itemData");
        LogTagBuildersKt.info(this, "backupStkPosition, ".concat(str));
        this.prefs.edit().putString(str, honeyType + ";" + itemData.getContainerId() + ";" + itemData.getPositionX() + ";" + itemData.getPositionY() + ";" + itemData.getRank()).apply();
    }

    public final void clearStkPref(String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        this.prefs.edit().remove(str).apply();
    }

    public final SharedPreferences getPrefs() {
        return this.prefs;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:12:0x001d A[RETURN] */
    public final boolean isStk(String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        for (String str2 : STK_PKG_LIST) {
            if (k.d(str2, str)) {
                if (str2 != null) {
                    return true;
                }
                return false;
            }
        }
        str2 = null;
        if (str2 != null) {
            return true;
        }
        return false;
    }

    public final String[] restoreStkPosition(String str) {
        Collection collectionS0;
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        String string = this.prefs.getString(str, null);
        if (string == null || string.length() == 0) {
            LogTagBuildersKt.info(this, "restoreStkPosition fail, no saved sharedpref info");
            return new String[0];
        }
        LogTagBuildersKt.info(this, "restoreStkPosition, ".concat(str));
        k.l(string, "savedInfo");
        List listA = new dn.f(";").a(string);
        if (listA.isEmpty()) {
            collectionS0 = o.f18313e;
        } else {
            ListIterator listIterator = listA.listIterator(listA.size());
            while (listIterator.hasPrevious()) {
                if (!(((String) listIterator.previous()).length() == 0)) {
                    collectionS0 = m.S0(listA, listIterator.nextIndex() + 1);
                }
            }
            collectionS0 = o.f18313e;
        }
        return (String[]) collectionS0.toArray(new String[0]);
    }
}
