package com.samsung.app.honeyspace.edge.cocktailsettings.search;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.UriMatcher;
import android.database.ContentObserver;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import sj.d;
import sj.e;

/* JADX INFO: loaded from: classes2.dex */
public class HistoryProvider extends ContentProvider {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Uri f7949i = Uri.parse("content://com.samsung.app.honeyspace.edge.setting.search.history");

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final UriMatcher f7950j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public SQLiteDatabase f7951e = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public d f7952h = null;

    static {
        UriMatcher uriMatcher = new UriMatcher(-1);
        f7950j = uriMatcher;
        uriMatcher.addURI("com.samsung.app.honeyspace.edge.setting.search.history", "history", 1);
    }

    public static long a(ContentValues contentValues) {
        Long asLong = contentValues.containsKey("time") ? contentValues.getAsLong("time") : null;
        if (asLong == null) {
            asLong = Long.valueOf(System.currentTimeMillis());
        }
        return asLong.longValue();
    }

    public final void b() {
        Log.i("Edge.HistoryProvider", "it is first db, go on normal process");
        d dVar = new d(getContext());
        this.f7952h = dVar;
        try {
            this.f7951e = dVar.getWritableDatabase();
        } catch (SQLiteException e3) {
            Log.e("Edge.HistoryProvider", "initialize() - Exception thrown", e3);
        }
    }

    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        Log.i("Edge.HistoryProvider", "call() - Called, methodName: " + str + ", args: " + str2);
        if (str.equals("initialize")) {
            b();
        } else if (str.equals("close")) {
            d dVar = this.f7952h;
            if (dVar != null) {
                dVar.close();
                this.f7952h = null;
            }
            SQLiteDatabase sQLiteDatabase = this.f7951e;
            if (sQLiteDatabase != null) {
                sQLiteDatabase.close();
                this.f7951e = null;
            }
        } else {
            Log.e("Edge.HistoryProvider", "call() - Unsupported method: " + str + ", Return: null");
        }
        return null;
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        boolean z2;
        if (this.f7951e == null) {
            Log.e("Edge.HistoryProvider", "Provider is not initialized");
            z2 = true;
        } else {
            z2 = false;
        }
        if (z2) {
            return -1;
        }
        if (f7950j.match(uri) != 1) {
            throw new UnsupportedOperationException("don't allow query");
        }
        if (this.f7951e.delete("history_word_data", str, strArr) != -1) {
            getContext().getContentResolver().notifyChange(uri, null);
        }
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x005c  */
    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        boolean z2;
        int i6;
        long jInsert;
        if (this.f7951e == null) {
            Log.e("Edge.HistoryProvider", "Provider is not initialized");
            z2 = true;
        } else {
            z2 = false;
        }
        if (z2) {
            return null;
        }
        if (f7950j.match(uri) != 1) {
            throw new UnsupportedOperationException("don't allow query");
        }
        if (contentValues == null) {
            return null;
        }
        String asString = contentValues.getAsString("word");
        if (TextUtils.isEmpty(asString)) {
            return null;
        }
        Cursor cursorQuery = this.f7951e.query("history_word_data", null, "word = ? ", new String[]{asString}, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.moveToNext()) {
                    i6 = cursorQuery.getInt(cursorQuery.getColumnIndex("_id"));
                } else {
                    i6 = -1;
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } else {
            i6 = -1;
        }
        if (cursorQuery != null) {
            cursorQuery.close();
        }
        if (i6 == -1) {
            ContentValues contentValues2 = new ContentValues();
            contentValues2.put("word", asString);
            contentValues2.put("time", Long.valueOf(a(contentValues)));
            jInsert = this.f7951e.insert("history_word_data", null, contentValues2);
        } else {
            ContentValues contentValues3 = new ContentValues();
            contentValues3.put("time", Long.valueOf(a(contentValues)));
            jInsert = this.f7951e.update("history_word_data", contentValues3, "_id = ?", new String[]{String.valueOf(i6)}) > 0 ? i6 : -1L;
        }
        if (jInsert == -1) {
            return null;
        }
        Uri uriBuild = e.f22575a.buildUpon().appendPath(String.valueOf(jInsert)).build();
        getContext().getContentResolver().notifyChange(uriBuild, (ContentObserver) null, false);
        return uriBuild;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        b();
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        boolean z2;
        if (this.f7951e == null) {
            Log.e("Edge.HistoryProvider", "Provider is not initialized");
            z2 = true;
        } else {
            z2 = false;
        }
        if (z2) {
            return null;
        }
        if (f7950j.match(uri) == 1) {
            return this.f7951e.query("history_word_data", null, null, null, null, null, "time DESC", "9");
        }
        throw new UnsupportedOperationException("don't allow query");
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        throw new UnsupportedOperationException("don't allow query");
    }
}
