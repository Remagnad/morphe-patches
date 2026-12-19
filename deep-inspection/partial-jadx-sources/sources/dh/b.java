package dh;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.support.v4.media.e;
import gh.c;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SQLiteOpenHelper {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static b f8870e;

    public b(Context context) {
        super(context, "backup.db", (SQLiteDatabase.CursorFactory) null, 1);
    }

    public static synchronized b Y(Context context) {
        if (f8870e == null) {
            f8870e = new b(context);
        }
        return f8870e;
    }

    public final long N(String str, c cVar) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("sourcekey", str);
        contentValues.put("path", cVar.f12220a);
        contentValues.put("complete", Integer.valueOf(cVar.f12225f ? 1 : 0));
        String str2 = cVar.f12224e;
        if (!"".equals(str2)) {
            contentValues.put("checksum", str2);
        }
        String str3 = cVar.f12222c;
        if (!"".equals(str3)) {
            contentValues.put("start_key", str3);
        }
        String str4 = cVar.f12223d;
        if (!"".equals(str4)) {
            contentValues.put("next_key", str4);
        }
        long j10 = cVar.f12221b;
        if (j10 > 0) {
            contentValues.put("size", Long.valueOf(j10));
        }
        long j11 = cVar.f12221b;
        if (j11 > 0) {
            contentValues.put("offset", Long.valueOf(j11));
        }
        ch.c.c("ReuseDBHelper", "addReuseFile, CV : " + contentValues.toString());
        return getWritableDatabase().insertWithOnConflict("reuse_files", "path", contentValues, 5);
    }

    public final void U(String str) {
        ch.c.c("ReuseDBHelper", "clearRestoreFileDB() is called~!, " + str);
        getReadableDatabase().delete("reuse_files", e.r("sourcekey = '", str, "'"), null);
    }

    public final ArrayList Z(String str) {
        ArrayList arrayList = new ArrayList();
        Cursor cursorQuery = getWritableDatabase().query("reuse_files", new String[]{"path"}, e.r("sourcekey = '", str, "'"), null, null, null, "_id ASC");
        while (cursorQuery.moveToNext()) {
            arrayList.add(cursorQuery.getString(cursorQuery.getColumnIndex("path")));
        }
        ch.c.a("ReuseDBHelper", "getReusePathList, pathList : " + arrayList.toString());
        cursorQuery.close();
        return arrayList;
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onCreate(SQLiteDatabase sQLiteDatabase) {
        ch.c.c("ReuseDBHelper", "create TABLE if not exists~! ");
        sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS reuse_files(_id INTEGER PRIMARY KEY AUTOINCREMENT, sourcekey TEXT NOT NULL, path TEXT UNIQUE NOT NULL, checksum TEXT, offset INTEGER DEFAULT 0, start_key TEXT, next_key TEXT, size INTEGER DEFAULT 0, complete INTEGER DEFAULT 0 );");
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onOpen(SQLiteDatabase sQLiteDatabase) {
        super.onOpen(sQLiteDatabase);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i6, int i10) {
        if (i6 < i10) {
            sQLiteDatabase.execSQL("DROP TABLE IF EXISTS reuse_files");
            onCreate(sQLiteDatabase);
        }
    }
}
