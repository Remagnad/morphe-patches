package l3;

import android.database.sqlite.SQLiteStatement;
import f3.a0;
import k3.j;

/* JADX INFO: loaded from: classes.dex */
public final class h extends a0 implements j {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SQLiteStatement f16710i;

    public h(SQLiteStatement sQLiteStatement) {
        super(sQLiteStatement);
        this.f16710i = sQLiteStatement;
    }

    @Override // k3.j
    public final long V() {
        return this.f16710i.executeInsert();
    }

    @Override // k3.j
    public final int l() {
        return this.f16710i.executeUpdateDelete();
    }
}
