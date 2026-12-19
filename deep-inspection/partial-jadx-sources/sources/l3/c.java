package l3;

import android.content.ContentValues;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteStatement;
import android.os.CancellationSignal;
import android.text.TextUtils;
import f3.a0;
import gi.k;
import java.util.List;
import k3.j;

/* JADX INFO: loaded from: classes.dex */
public final class c implements k3.b {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String[] f16687i = {"", " OR ROLLBACK ", " OR ABORT ", " OR FAIL ", " OR IGNORE ", " OR REPLACE "};

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final String[] f16688j = new String[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SQLiteDatabase f16689e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List f16690h;

    public c(SQLiteDatabase sQLiteDatabase) {
        k.m(sQLiteDatabase, "delegate");
        this.f16689e = sQLiteDatabase;
        this.f16690h = sQLiteDatabase.getAttachedDbs();
    }

    @Override // k3.b
    public final int A(String str, int i6, ContentValues contentValues, String str2, Object[] objArr) {
        k.m(str, "table");
        k.m(contentValues, "values");
        int i10 = 0;
        if (!(contentValues.size() != 0)) {
            throw new IllegalArgumentException("Empty values".toString());
        }
        int size = contentValues.size();
        int length = objArr == null ? size : objArr.length + size;
        Object[] objArr2 = new Object[length];
        StringBuilder sb2 = new StringBuilder("UPDATE ");
        sb2.append(f16687i[i6]);
        sb2.append(str);
        sb2.append(" SET ");
        for (String str3 : contentValues.keySet()) {
            sb2.append(i10 > 0 ? "," : "");
            sb2.append(str3);
            objArr2[i10] = contentValues.get(str3);
            sb2.append("=?");
            i10++;
        }
        if (objArr != null) {
            for (int i11 = size; i11 < length; i11++) {
                objArr2[i11] = objArr[i11 - size];
            }
        }
        if (!TextUtils.isEmpty(str2)) {
            sb2.append(" WHERE ");
            sb2.append(str2);
        }
        String string = sb2.toString();
        k.l(string, "StringBuilder().apply(builderAction).toString()");
        k3.g gVarM = m(string);
        e2.b.a((a0) gVarM, objArr2);
        return ((h) gVarM).l();
    }

    @Override // k3.b
    public final long F(String str, int i6, ContentValues contentValues) {
        k.m(contentValues, "values");
        return this.f16689e.insertWithOnConflict(str, null, contentValues, i6);
    }

    @Override // k3.b
    public final void H() {
        this.f16689e.endTransaction();
    }

    public final Cursor N(String str) {
        k.m(str, "query");
        return v(new k3.a(str));
    }

    @Override // k3.b
    public final boolean O() {
        return this.f16689e.inTransaction();
    }

    @Override // k3.b
    public final boolean Q() {
        SQLiteDatabase sQLiteDatabase = this.f16689e;
        k.m(sQLiteDatabase, "sQLiteDatabase");
        return sQLiteDatabase.isWriteAheadLoggingEnabled();
    }

    @Override // k3.b
    public final String b() {
        return this.f16689e.getPath();
    }

    @Override // k3.b
    public final int c(String str, String str2, Object[] objArr) {
        k.m(str, "table");
        StringBuilder sb2 = new StringBuilder("DELETE FROM ");
        sb2.append(str);
        if (!(str2 == null || str2.length() == 0)) {
            sb2.append(" WHERE ");
            sb2.append(str2);
        }
        String string = sb2.toString();
        k.l(string, "StringBuilder().apply(builderAction).toString()");
        k3.g gVarM = m(string);
        e2.b.a((a0) gVarM, objArr);
        return ((h) gVarM).l();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        this.f16689e.close();
    }

    @Override // k3.b
    public final void d() {
        this.f16689e.beginTransaction();
    }

    @Override // k3.b
    public final List e() {
        return this.f16690h;
    }

    @Override // k3.b
    public final void h(String str) {
        k.m(str, "sql");
        this.f16689e.execSQL(str);
    }

    @Override // k3.b
    public final boolean isOpen() {
        return this.f16689e.isOpen();
    }

    @Override // k3.b
    public final j m(String str) {
        k.m(str, "sql");
        SQLiteStatement sQLiteStatementCompileStatement = this.f16689e.compileStatement(str);
        k.l(sQLiteStatementCompileStatement, "delegate.compileStatement(sql)");
        return new h(sQLiteStatementCompileStatement);
    }

    @Override // k3.b
    public final Cursor u(k3.h hVar, CancellationSignal cancellationSignal) {
        k.m(hVar, "query");
        String strN = hVar.N();
        String[] strArr = f16688j;
        k.j(cancellationSignal);
        a aVar = new a(0, hVar);
        SQLiteDatabase sQLiteDatabase = this.f16689e;
        k.m(sQLiteDatabase, "sQLiteDatabase");
        k.m(strN, "sql");
        Cursor cursorRawQueryWithFactory = sQLiteDatabase.rawQueryWithFactory(aVar, strN, strArr, null, cancellationSignal);
        k.l(cursorRawQueryWithFactory, "sQLiteDatabase.rawQueryW…ationSignal\n            )");
        return cursorRawQueryWithFactory;
    }

    @Override // k3.b
    public final Cursor v(k3.h hVar) {
        k.m(hVar, "query");
        Cursor cursorRawQueryWithFactory = this.f16689e.rawQueryWithFactory(new a(1, new b(hVar)), hVar.N(), f16688j, null);
        k.l(cursorRawQueryWithFactory, "delegate.rawQueryWithFac…EMPTY_STRING_ARRAY, null)");
        return cursorRawQueryWithFactory;
    }

    @Override // k3.b
    public final void y() {
        this.f16689e.setTransactionSuccessful();
    }

    @Override // k3.b
    public final void z() {
        this.f16689e.beginTransactionNonExclusive();
    }
}
