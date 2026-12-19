package wi;

import android.content.Context;
import android.content.SharedPreferences;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class a {
    @Inject
    public a() {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void a(Context context, String str, Boolean bool) {
        k.m(context, "context");
        k.m(bool, "data");
        SharedPreferences sharedPreferences = context.getSharedPreferences("appsedge_pref", 0);
        k.l(sharedPreferences, "context.getSharedPrefere…EF, Context.MODE_PRIVATE)");
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        if (bool instanceof Long) {
            editorEdit.putLong(str, ((Number) bool).longValue());
        } else if (bool instanceof Integer) {
            editorEdit.putInt(str, ((Number) bool).intValue());
        } else if (bool instanceof String) {
            editorEdit.putString(str, (String) bool);
        } else {
            editorEdit.putBoolean(str, bool.booleanValue());
        }
        editorEdit.apply();
    }
}
