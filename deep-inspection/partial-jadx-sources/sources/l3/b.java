package l3;

import android.database.sqlite.SQLiteCursor;
import android.database.sqlite.SQLiteCursorDriver;
import android.database.sqlite.SQLiteQuery;
import f3.a0;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k implements um.g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k3.h f16686e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(k3.h hVar) {
        super(4);
        this.f16686e = hVar;
    }

    @Override // um.g
    public final Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
        SQLiteQuery sQLiteQuery = (SQLiteQuery) obj4;
        gi.k.j(sQLiteQuery);
        this.f16686e.U(new a0(sQLiteQuery));
        return new SQLiteCursor((SQLiteCursorDriver) obj2, (String) obj3, sQLiteQuery);
    }
}
