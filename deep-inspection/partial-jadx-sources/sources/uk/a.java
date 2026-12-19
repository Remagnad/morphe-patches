package uk;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.support.v4.media.e;
import android.util.Log;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SQLiteOpenHelper {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile a f24136e;

    public a(Context context) {
        super(context, "cocktail.db", (SQLiteDatabase.CursorFactory) null, 4);
    }

    public static String N(String str) {
        return e.r("CREATE TABLE IF NOT EXISTS ", str, " (_id INTEGER PRIMARY KEY AUTOINCREMENT,name TEXT, timestamp LONG )");
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onCreate(SQLiteDatabase sQLiteDatabase) {
        Log.i("Edge.CocktailDBHelper", "onCreate");
        sQLiteDatabase.execSQL(N("cocktail_history"));
        sQLiteDatabase.execSQL(N("panel_history"));
        sQLiteDatabase.execSQL(N("handler_size_history"));
        sQLiteDatabase.execSQL(N("ontrimmemory_history"));
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i6, int i10) {
        Log.i("Edge.CocktailDBHelper", "onUpgrade: " + i6 + " -> " + i10);
        if (i6 != 1) {
            if (i6 != 2) {
                if (i6 != 3) {
                    return;
                }
            }
            sQLiteDatabase.execSQL(N("ontrimmemory_history"));
        }
        sQLiteDatabase.execSQL(N("panel_history"));
        sQLiteDatabase.execSQL(N("handler_size_history"));
        sQLiteDatabase.execSQL(N("ontrimmemory_history"));
    }
}
