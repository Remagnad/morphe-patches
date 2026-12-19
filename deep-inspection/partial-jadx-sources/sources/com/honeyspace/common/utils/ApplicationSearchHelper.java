package com.honeyspace.common.utils;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.samsung.android.gtscell.data.FieldName;
import dn.n;
import gi.k;
import ha.x;
import i4.e;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import k9.c;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ApplicationSearchHelper implements LogTag {
    private static final String APPLICATION_PROVIDER_URI = "content://com.samsung.android.app.galaxyfinder.applications/search/";
    public static final ApplicationSearchHelper INSTANCE = new ApplicationSearchHelper();
    private static final String tag = "ApplicationSearchHelper";
    private static final String[] APPLICATION_PROVIDER_COLUMNS = {ParserConstants.ATTR_PACKAGE_NAME, "user", ExternalMethodEvent.COMPONENT_NAME};

    public static final class QueryResult {
        private String componentName;
        private String packageName;
        private String user;

        public QueryResult() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ QueryResult copy$default(QueryResult queryResult, String str, String str2, String str3, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = queryResult.packageName;
            }
            if ((i6 & 2) != 0) {
                str2 = queryResult.user;
            }
            if ((i6 & 4) != 0) {
                str3 = queryResult.componentName;
            }
            return queryResult.copy(str, str2, str3);
        }

        public final String component1() {
            return this.packageName;
        }

        public final String component2() {
            return this.user;
        }

        public final String component3() {
            return this.componentName;
        }

        public final QueryResult copy(String str, String str2, String str3) {
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(str2, "user");
            k.m(str3, ExternalMethodEvent.COMPONENT_NAME);
            return new QueryResult(str, str2, str3);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof QueryResult)) {
                return false;
            }
            QueryResult queryResult = (QueryResult) obj;
            return k.d(this.packageName, queryResult.packageName) && k.d(this.user, queryResult.user) && k.d(this.componentName, queryResult.componentName);
        }

        public final String getComponentName() {
            return this.componentName;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        public final String getUser() {
            return this.user;
        }

        public int hashCode() {
            return this.componentName.hashCode() + e.f(this.user, this.packageName.hashCode() * 31, 31);
        }

        public final void setComponentName(String str) {
            k.m(str, "<set-?>");
            this.componentName = str;
        }

        public final void setPackageName(String str) {
            k.m(str, "<set-?>");
            this.packageName = str;
        }

        public final void setUser(String str) {
            k.m(str, "<set-?>");
            this.user = str;
        }

        public String toString() {
            String str = this.packageName;
            String str2 = this.user;
            return com.honeyspace.ui.common.parser.a.m(e.m("QueryResult(packageName=", str, ", user=", str2, ", componentName="), this.componentName, ")");
        }

        public QueryResult(String str, String str2, String str3) {
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(str2, "user");
            k.m(str3, ExternalMethodEvent.COMPONENT_NAME);
            this.packageName = str;
            this.user = str2;
            this.componentName = str3;
        }

        public /* synthetic */ QueryResult(String str, String str2, String str3, int i6, f fVar) {
            this((i6 & 1) != 0 ? "" : str, (i6 & 2) != 0 ? "" : str2, (i6 & 4) != 0 ? "" : str3);
        }
    }

    private ApplicationSearchHelper() {
    }

    private final boolean findSameItem(QueryResult queryResult, ComponentKey componentKey) {
        return k.d(queryResult.getPackageName(), componentKey.getPackageName()) && k.d(queryResult.getComponentName(), componentKey.getClassName()) && k.d(queryResult.getUser(), String.valueOf(componentKey.getUserId()));
    }

    private final QueryResult makeQueryResult(Cursor cursor) {
        QueryResult queryResult = new QueryResult(null, null, null, 7, null);
        String[] strArr = APPLICATION_PROVIDER_COLUMNS;
        String string = cursor.getString(cursor.getColumnIndex(strArr[0]));
        k.l(string, "c.getString(c.getColumnI…ION_PROVIDER_COLUMNS[0]))");
        queryResult.setPackageName(string);
        String string2 = cursor.getString(cursor.getColumnIndex(strArr[1]));
        k.l(string2, "c.getString(c.getColumnI…ION_PROVIDER_COLUMNS[1]))");
        queryResult.setUser(string2);
        String string3 = cursor.getString(cursor.getColumnIndex(strArr[2]));
        k.l(string3, "c.getString(c.getColumnI…ION_PROVIDER_COLUMNS[2]))");
        queryResult.setComponentName(string3);
        return queryResult;
    }

    private final ArrayList<QueryResult> query(Context context, String str) {
        Uri uri = Uri.parse(APPLICATION_PROVIDER_URI + Uri.encode(str));
        k.l(uri, "parse(APPLICATION_PROVID…RI + Uri.encode(keyword))");
        ArrayList<QueryResult> arrayList = new ArrayList<>();
        try {
            Cursor cursorQuery = context.getContentResolver().query(uri, null, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.getCount() > 0) {
                        while (cursorQuery.moveToNext()) {
                            arrayList.add(INSTANCE.makeQueryResult(cursorQuery));
                        }
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        c.l(cursorQuery, th2);
                        throw th3;
                    }
                }
            }
            c.l(cursorQuery, null);
        } catch (Exception e3) {
            LogTagBuildersKt.errorInfo(this, e3.toString());
        }
        return arrayList;
    }

    public final x getSearchResult(Context context, String str, List<? extends ha.e> list) {
        Object next;
        ApplicationSearchHelper applicationSearchHelper;
        IconItem iconItemC;
        k.m(context, "context");
        k.m(str, "word");
        k.m(list, FieldName.ITEMS);
        ArrayList arrayList = new ArrayList();
        if (n.s0(str)) {
            arrayList.addAll(list);
            return new x(arrayList);
        }
        for (QueryResult queryResult : query(context, str)) {
            Iterator<T> it = list.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                applicationSearchHelper = INSTANCE;
                iconItemC = ((ha.e) next).c();
                k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            } while (!applicationSearchHelper.findSameItem(queryResult, ((AppItem) iconItemC).getComponent()));
            ha.e eVar = (ha.e) next;
            if (eVar != null) {
                arrayList.add(eVar);
            }
        }
        return new x(arrayList);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }
}
