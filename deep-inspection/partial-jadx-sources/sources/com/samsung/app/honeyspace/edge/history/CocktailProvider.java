package com.samsung.app.honeyspace.edge.history;

import android.content.ContentProvider;
import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.UriMatcher;
import android.database.Cursor;
import android.database.SQLException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.database.sqlite.SQLiteQueryBuilder;
import android.net.Uri;
import android.os.Bundle;
import android.os.Trace;
import android.text.TextUtils;
import android.util.Log;
import com.android.systemui.flags.FlagManager;
import com.samsung.context.sdk.samsunganalytics.internal.sender.buffering.database.TableInfo;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import vk.a;
import vk.b;
import vk.c;
import vk.d;
import vk.e;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailProvider extends ContentProvider {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Uri f8040j = a.f24573a;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Uri f8041k = e.f24579a;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Uri f8042l = b.f24574a;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Uri f8043m = d.f24578a;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final UriMatcher f8044n;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile uk.a f8045e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public SQLiteDatabase f8046h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SQLiteDatabase f8047i = null;

    static {
        UriMatcher uriMatcher = new UriMatcher(-1);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.history.cocktailprovider", "cocktail_history", 2);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.history.cocktailprovider", "cocktail_history/#", 1);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.history.cocktailprovider", "panel_history", 5);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.history.cocktailprovider", "panel_history/#", 6);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.history.cocktailprovider", "handler_size_history", 7);
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.history.cocktailprovider", "ontrimmemory_history", 8);
        f8044n = uriMatcher;
    }

    public static String b(int i6, Uri uri) {
        if ((i6 == 1 || i6 == 5 || i6 == 7 || i6 == 8) && uri.getPathSegments().size() > 2) {
            return uri.getPathSegments().get(1);
        }
        return null;
    }

    public static String c(int i6) {
        if (i6 == 1 || i6 == 2) {
            return "cocktail_history";
        }
        if (i6 == 5 || i6 == 6) {
            return "panel_history";
        }
        if (i6 == 7) {
            return "handler_size_history";
        }
        if (i6 == 8) {
            return "ontrimmemory_history";
        }
        throw new IllegalArgumentException(android.support.v4.media.e.l("The type is not found. matchType =", i6));
    }

    public final uk.a a() {
        if (this.f8045e == null) {
            synchronized (uk.a.class) {
                if (this.f8045e == null) {
                    Context context = getContext();
                    if (uk.a.f24136e == null) {
                        synchronized (uk.a.class) {
                            if (uk.a.f24136e == null) {
                                Trace.beginSection("create CocktailDBHelper");
                                uk.a.f24136e = new uk.a(context);
                                Trace.endSection();
                            }
                        }
                    }
                    this.f8045e = uk.a.f24136e;
                }
            }
        }
        return this.f8045e;
    }

    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        g.b aVar;
        String str3;
        android.support.v4.media.e.y("call method=", str, "Edge.CocktailProvider");
        if (bundle == null) {
            return super.call(str, str2, bundle);
        }
        str.getClass();
        switch (str) {
            case "updateCocktailHistory":
                aVar = new a();
                break;
            case "updateOnTrimMemoryHistory":
                aVar = new d();
                break;
            case "updatePanelHistory":
                aVar = new e();
                break;
            case "updateHandlerSizeHistory":
                aVar = new b();
                break;
            default:
                aVar = null;
                break;
        }
        if (aVar == null) {
            return super.call(str, str2, bundle);
        }
        Uri uriF = aVar.f();
        String strJ = aVar.j();
        String string = bundle.getString(FlagManager.EXTRA_NAME, null);
        int iH = aVar.h();
        if (!TextUtils.isEmpty(string)) {
            ContentValues contentValues = new ContentValues();
            contentValues.put(FlagManager.EXTRA_NAME, string);
            contentValues.put(TableInfo.COLUMN_NAME_TIMESTAMP, Long.valueOf(System.currentTimeMillis()));
            insert(uriF, contentValues);
        }
        ContentResolver contentResolver = getContext().getContentResolver();
        if (iH < 0) {
            throw new IllegalArgumentException();
        }
        if (iH > 0) {
            try {
                str3 = "_id IN (SELECT _id FROM " + strJ + " ORDER BY timestamp DESC LIMIT -1 OFFSET " + iH + ")";
            } catch (RuntimeException e3) {
                Log.e("Edge.CocktailProvider", "truncateHistory", e3);
            }
        } else {
            str3 = null;
        }
        contentResolver.delete(uriF, str3, null);
        return super.call(str, str2, bundle);
    }

    public final SQLiteDatabase d() {
        if (this.f8046h == null) {
            this.f8046h = a().getWritableDatabase();
        }
        return this.f8046h;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        int iMatch = f8044n.match(uri);
        String strC = c(iMatch);
        String strB = b(iMatch, uri);
        int iDelete = 0;
        try {
            iDelete = strB != null ? d().delete(strC, str, new String[]{strB}) : d().delete(strC, str, strArr);
            return iDelete;
        } catch (Exception e3) {
            e3.printStackTrace();
            return iDelete;
        }
    }

    @Override // android.content.ContentProvider
    public final void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        e(printWriter, "[Cocktail History]", f8040j);
        e(printWriter, "[Panel History]", f8041k);
        e(printWriter, "[Handler Size History]", f8042l);
        e(printWriter, "[OnTrim Memory History]", f8043m);
    }

    public final void e(PrintWriter printWriter, String str, Uri uri) {
        printWriter.println(str);
        Cursor cursorQuery = query(uri, null, null, null, null, null);
        if (cursorQuery == null) {
            if (cursorQuery != null) {
                cursorQuery.close();
                return;
            }
            return;
        }
        while (cursorQuery.moveToNext()) {
            try {
                c cVar = new c();
                cVar.f24575a = cursorQuery.getInt(cursorQuery.getColumnIndex("_id"));
                cVar.f24576b = cursorQuery.getString(cursorQuery.getColumnIndex(FlagManager.EXTRA_NAME));
                cVar.f24577c = cursorQuery.getLong(cursorQuery.getColumnIndex(TableInfo.COLUMN_NAME_TIMESTAMP));
                printWriter.println(cVar);
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        cursorQuery.close();
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        int iMatch = f8044n.match(uri);
        if (iMatch == 1) {
            return "vnd.android.cursor.item/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.cocktail_history";
        }
        if (iMatch == 2) {
            return "vnd.android.cursor.dir/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.cocktail_history";
        }
        if (iMatch == 5) {
            return "vnd.android.cursor.item/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.panel_history";
        }
        if (iMatch == 6) {
            return "vnd.android.cursor.dir/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.panel_history";
        }
        if (iMatch != 7) {
            return iMatch != 8 ? "" : "vnd.android.cursor.item/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.ontrimmemory_history";
        }
        return "vnd.android.cursor.dir/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.handler_size_history";
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        Uri uri2;
        UriMatcher uriMatcher = f8044n;
        int iMatch = uriMatcher.match(uri);
        String strC = c(iMatch);
        try {
            if (iMatch == 1 || iMatch == 2) {
                uri2 = f8040j;
            } else if (iMatch == 5 || iMatch == 6) {
                uri2 = f8041k;
            } else if (iMatch == 7) {
                uri2 = f8042l;
            } else {
                if (iMatch != 8) {
                    Log.i("Edge.CocktailProvider", "insert illegal type: " + uriMatcher.match(uri));
                    return null;
                }
                uri2 = f8043m;
            }
            Uri uri3 = uri2;
            long jInsert = d().insert(strC, "", contentValues);
            if (jInsert >= 0) {
                return ContentUris.withAppendedId(uri3, jInsert);
            }
            throw new SQLException("Failed to add trigger tableName=".concat(strC));
        } catch (Exception e3) {
            e3.printStackTrace();
            return null;
        }
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        a();
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        try {
            int iMatch = f8044n.match(uri);
            String strC = c(iMatch);
            String strB = b(iMatch, uri);
            if (TextUtils.isEmpty(strC)) {
                throw new IllegalArgumentException("Table is empty. uri= " + uri);
            }
            SQLiteQueryBuilder sQLiteQueryBuilder = new SQLiteQueryBuilder();
            sQLiteQueryBuilder.setTables(strC);
            if (strB != null) {
                sQLiteQueryBuilder.appendWhere("_id = ".concat(strB));
            }
            if (this.f8047i == null) {
                this.f8047i = a().getReadableDatabase();
            }
            return sQLiteQueryBuilder.query(this.f8047i, strArr, str, strArr2, null, null, str2);
        } catch (SQLiteException e3) {
            e3.printStackTrace();
            return null;
        }
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        StringBuilder sb2 = new StringBuilder("update: ");
        UriMatcher uriMatcher = f8044n;
        sb2.append(uriMatcher.match(uri));
        sb2.append(uri);
        sb2.append(" ");
        sb2.append(str);
        int iUpdate = 0;
        if (strArr != null) {
            for (String str2 : strArr) {
                sb2.append(" ");
                sb2.append(str2);
            }
        }
        Log.i("Edge.CocktailProvider", sb2.toString());
        int iMatch = uriMatcher.match(uri);
        String strC = c(iMatch);
        String strB = b(iMatch, uri);
        try {
            iUpdate = strB != null ? d().update(strC, contentValues, "_id=?", new String[]{strB}) : d().update(strC, contentValues, str, strArr);
            return iUpdate;
        } catch (Exception e3) {
            e3.printStackTrace();
            return iUpdate;
        }
    }
}
