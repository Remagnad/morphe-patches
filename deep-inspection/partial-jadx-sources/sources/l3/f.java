package l3;

import android.content.Context;
import android.database.DatabaseErrorHandler;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.database.sqlite.SQLiteOpenHelper;
import android.util.Log;
import android.util.Pair;
import androidx.appcompat.widget.b3;
import f3.i0;
import gi.k;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class f extends SQLiteOpenHelper {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f16695n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f16696e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j4.c f16697h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final i0 f16698i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f16699j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f16700k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final m3.a f16701l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f16702m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(Context context, String str, final j4.c cVar, final i0 i0Var, boolean z2) {
        super(context, str, null, i0Var.f10221a, new DatabaseErrorHandler() { // from class: l3.d
            @Override // android.database.DatabaseErrorHandler
            public final void onCorruption(SQLiteDatabase sQLiteDatabase) {
                k.m(i0Var, "$callback");
                j4.c cVar2 = cVar;
                k.m(cVar2, "$dbRef");
                int i6 = f.f16695n;
                k.l(sQLiteDatabase, "dbObj");
                c cVarF = e2.b.f(cVar2, sQLiteDatabase);
                Log.e("SupportSQLite", "Corruption reported by sqlite on database: " + cVarF + ".path");
                if (!cVarF.isOpen()) {
                    String strB = cVarF.b();
                    if (strB != null) {
                        i0.b(strB);
                        return;
                    }
                    return;
                }
                List list = null;
                try {
                    try {
                        list = cVarF.f16690h;
                    } catch (SQLiteException unused) {
                    }
                    try {
                        cVarF.close();
                    } catch (IOException unused2) {
                    }
                    if (list != null) {
                        return;
                    }
                } finally {
                    if (list != null) {
                        Iterator it = list.iterator();
                        while (it.hasNext()) {
                            Object obj = ((Pair) it.next()).second;
                            k.l(obj, "p.second");
                            i0.b((String) obj);
                        }
                    } else {
                        String strB2 = cVarF.b();
                        if (strB2 != null) {
                            i0.b(strB2);
                        }
                    }
                }
            }
        });
        k.m(context, "context");
        k.m(i0Var, "callback");
        this.f16696e = context;
        this.f16697h = cVar;
        this.f16698i = i0Var;
        this.f16699j = z2;
        if (str == null) {
            str = UUID.randomUUID().toString();
            k.l(str, "randomUUID().toString()");
        }
        File cacheDir = context.getCacheDir();
        k.l(cacheDir, "context.cacheDir");
        this.f16701l = new m3.a(str, cacheDir, false);
    }

    public final k3.b N(boolean z2) {
        m3.a aVar = this.f16701l;
        try {
            aVar.a((this.f16702m || getDatabaseName() == null) ? false : true);
            this.f16700k = false;
            SQLiteDatabase sQLiteDatabaseZ = Z(z2);
            if (!this.f16700k) {
                return U(sQLiteDatabaseZ);
            }
            close();
            return N(z2);
        } finally {
            aVar.b();
        }
    }

    public final c U(SQLiteDatabase sQLiteDatabase) {
        k.m(sQLiteDatabase, "sqLiteDatabase");
        return e2.b.f(this.f16697h, sQLiteDatabase);
    }

    public final SQLiteDatabase Y(boolean z2) {
        if (z2) {
            SQLiteDatabase writableDatabase = getWritableDatabase();
            k.l(writableDatabase, "{\n                super.…eDatabase()\n            }");
            return writableDatabase;
        }
        SQLiteDatabase readableDatabase = getReadableDatabase();
        k.l(readableDatabase, "{\n                super.…eDatabase()\n            }");
        return readableDatabase;
    }

    public final SQLiteDatabase Z(boolean z2) throws Throwable {
        File parentFile;
        String databaseName = getDatabaseName();
        Context context = this.f16696e;
        if (databaseName != null && (parentFile = context.getDatabasePath(databaseName).getParentFile()) != null) {
            parentFile.mkdirs();
            if (!parentFile.isDirectory()) {
                Log.w("SupportSQLite", "Invalid database parent file, not a directory: " + parentFile);
            }
        }
        try {
            return Y(z2);
        } catch (Throwable unused) {
            super.close();
            try {
                Thread.sleep(500L);
            } catch (InterruptedException unused2) {
            }
            try {
                return Y(z2);
            } catch (Throwable th2) {
                super.close();
                if (th2 instanceof e) {
                    e eVar = th2;
                    int iG = b3.g(eVar.f16693e);
                    Throwable th3 = eVar.f16694h;
                    if (iG == 0 || iG == 1 || iG == 2 || iG == 3 || !(th3 instanceof SQLiteException)) {
                        throw th3;
                    }
                } else if (!(th2 instanceof SQLiteException) || databaseName == null || !this.f16699j) {
                    throw th2;
                }
                context.deleteDatabase(databaseName);
                try {
                    return Y(z2);
                } catch (e e3) {
                    throw e3.f16694h;
                }
            }
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper, java.lang.AutoCloseable
    public final void close() {
        m3.a aVar = this.f16701l;
        try {
            aVar.a(aVar.f17410a);
            super.close();
            this.f16697h.f14778h = null;
            this.f16702m = false;
        } finally {
            aVar.b();
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onConfigure(SQLiteDatabase sQLiteDatabase) {
        k.m(sQLiteDatabase, "db");
        try {
            this.f16698i.c(U(sQLiteDatabase));
        } catch (Throwable th2) {
            throw new e(1, th2);
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onCreate(SQLiteDatabase sQLiteDatabase) {
        k.m(sQLiteDatabase, "sqLiteDatabase");
        try {
            this.f16698i.d(U(sQLiteDatabase));
        } catch (Throwable th2) {
            throw new e(2, th2);
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onDowngrade(SQLiteDatabase sQLiteDatabase, int i6, int i10) {
        k.m(sQLiteDatabase, "db");
        this.f16700k = true;
        try {
            this.f16698i.e(U(sQLiteDatabase), i6, i10);
        } catch (Throwable th2) {
            throw new e(4, th2);
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onOpen(SQLiteDatabase sQLiteDatabase) {
        k.m(sQLiteDatabase, "db");
        if (!this.f16700k) {
            try {
                this.f16698i.f(U(sQLiteDatabase));
            } catch (Throwable th2) {
                throw new e(5, th2);
            }
        }
        this.f16702m = true;
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i6, int i10) {
        k.m(sQLiteDatabase, "sqLiteDatabase");
        this.f16700k = true;
        try {
            this.f16698i.g(U(sQLiteDatabase), i6, i10);
        } catch (Throwable th2) {
            throw new e(3, th2);
        }
    }
}
