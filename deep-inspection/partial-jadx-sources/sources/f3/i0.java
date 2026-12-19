package f3;

import android.database.sqlite.SQLiteDatabase;
import android.util.Log;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public abstract class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10221a;

    public static void b(String str) {
        if (dn.n.k0(str, ":memory:", true)) {
            return;
        }
        int length = str.length() - 1;
        int i6 = 0;
        boolean z2 = false;
        while (i6 <= length) {
            boolean z3 = gi.k.o(str.charAt(!z2 ? i6 : length), 32) <= 0;
            if (z2) {
                if (!z3) {
                    break;
                } else {
                    length--;
                }
            } else if (z3) {
                i6++;
            } else {
                z2 = true;
            }
        }
        if (str.subSequence(i6, length + 1).toString().length() == 0) {
            return;
        }
        Log.w("SupportSQLite", "deleting the database file: ".concat(str));
        try {
            SQLiteDatabase.deleteDatabase(new File(str));
        } catch (Exception e3) {
            Log.w("SupportSQLite", "delete failed: ", e3);
        }
    }

    public abstract void a(l3.c cVar);

    public abstract void c(l3.c cVar);

    public abstract void d(l3.c cVar);

    public abstract void e(l3.c cVar, int i6, int i10);

    public abstract void f(l3.c cVar);

    public abstract void g(l3.c cVar, int i6, int i10);

    public abstract j0 h(l3.c cVar);
}
