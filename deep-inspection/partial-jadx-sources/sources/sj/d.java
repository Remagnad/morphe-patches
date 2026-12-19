package sj;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.database.sqlite.SQLiteOpenHelper;
import android.util.Log;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SQLiteOpenHelper {
    public d(Context context) {
        super(context, "History.db", (SQLiteDatabase.CursorFactory) null, 1);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onCreate(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.beginTransaction();
        try {
            sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS history_word_data ( _id INTEGER PRIMARY KEY AUTOINCREMENT, word TEXT, time LONG );");
            sQLiteDatabase.setTransactionSuccessful();
        } catch (SQLiteException e3) {
            Log.e("Edge.HistoryDbOpenHelper", "Error Creating Database: " + e3);
        } finally {
            if (sQLiteDatabase.inTransaction()) {
                sQLiteDatabase.endTransaction();
            }
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onDowngrade(SQLiteDatabase sQLiteDatabase, int i6, int i10) {
        Log.i("Edge.HistoryDbOpenHelper", android.support.v4.media.e.n("Downgrading indexing db from version ", i6, " to ", i10, "."));
        sQLiteDatabase.execSQL("DROP TABLE IF EXISTS history_word_data");
        sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS history_word_data ( _id INTEGER PRIMARY KEY AUTOINCREMENT, word TEXT, time LONG );");
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i6, int i10) {
        Log.i("Edge.HistoryDbOpenHelper", android.support.v4.media.e.n("Upgrading indexing db from version ", i6, " to ", i10, "."));
        if (i6 == 1) {
            if (i10 <= 1) {
                return;
            }
            sQLiteDatabase.beginTransaction();
            try {
                sQLiteDatabase.setTransactionSuccessful();
                if (sQLiteDatabase.inTransaction()) {
                    sQLiteDatabase.endTransaction();
                    return;
                }
                return;
            } catch (Throwable th2) {
                try {
                    Log.e("Edge.HistoryDbOpenHelper", th2.getMessage(), th2);
                    if (sQLiteDatabase.inTransaction()) {
                        sQLiteDatabase.endTransaction();
                    }
                } catch (Throwable th3) {
                    if (sQLiteDatabase.inTransaction()) {
                        sQLiteDatabase.endTransaction();
                    }
                    throw th3;
                }
            }
        }
        sQLiteDatabase.execSQL("DROP TABLE IF EXISTS history_word_data");
        sQLiteDatabase.execSQL("CREATE TABLE IF NOT EXISTS history_word_data ( _id INTEGER PRIMARY KEY AUTOINCREMENT, word TEXT, time LONG );");
    }
}
