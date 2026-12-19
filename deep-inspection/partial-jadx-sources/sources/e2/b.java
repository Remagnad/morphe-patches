package e2;

import android.database.sqlite.SQLiteDatabase;
import android.graphics.Path;
import android.text.TextUtils;
import android.util.Log;
import androidx.preference.EditTextPreference;
import androidx.preference.ListPreference;
import androidx.preference.Preference;
import com.honeyspace.common.constants.ParserConstants;
import com.sec.android.app.launcher.R;
import dn.n;
import f3.a0;
import gi.k;
import s2.l;

/* JADX INFO: loaded from: classes.dex */
public final class b implements l, t2.d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static b f9184h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static b f9185i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9186e;

    public /* synthetic */ b(int i6) {
        this.f9186e = i6;
    }

    public static void a(a0 a0Var, Object[] objArr) {
        if (objArr == null) {
            return;
        }
        int length = objArr.length;
        int i6 = 0;
        while (i6 < length) {
            Object obj = objArr[i6];
            i6++;
            if (obj == null) {
                a0Var.L(i6);
            } else if (obj instanceof byte[]) {
                a0Var.B(i6, (byte[]) obj);
            } else if (obj instanceof Float) {
                a0Var.p(i6, ((Number) obj).floatValue());
            } else if (obj instanceof Double) {
                a0Var.p(i6, ((Number) obj).doubleValue());
            } else if (obj instanceof Long) {
                a0Var.x(i6, ((Number) obj).longValue());
            } else if (obj instanceof Integer) {
                a0Var.x(i6, ((Number) obj).intValue());
            } else if (obj instanceof Short) {
                a0Var.x(i6, ((Number) obj).shortValue());
            } else if (obj instanceof Byte) {
                a0Var.x(i6, ((Number) obj).byteValue());
            } else if (obj instanceof String) {
                a0Var.i(i6, (String) obj);
            } else {
                if (!(obj instanceof Boolean)) {
                    throw new IllegalArgumentException("Cannot bind " + obj + " at index " + i6 + " Supported types: Null, ByteArray, Float, Double, Long, Int, Short, Byte, String");
                }
                a0Var.x(i6, ((Boolean) obj).booleanValue() ? 1L : 0L);
            }
        }
    }

    public static boolean c(String str, String str2) {
        boolean z2;
        k.m(str, "current");
        if (k.d(str, str2)) {
            return true;
        }
        if (!(str.length() == 0)) {
            int i6 = 0;
            int i10 = 0;
            int i11 = 0;
            while (true) {
                if (i6 >= str.length()) {
                    if (i10 == 0) {
                        z2 = true;
                        break;
                    }
                } else {
                    char cCharAt = str.charAt(i6);
                    int i12 = i11 + 1;
                    if (i11 != 0 || cCharAt == '(') {
                        if (cCharAt == '(') {
                            i10++;
                        } else if (cCharAt != ')' || (i10 = i10 - 1) != 0 || i11 == str.length() - 1) {
                        }
                        i6++;
                        i11 = i12;
                    }
                }
                z2 = false;
                break;
            }
        }
        z2 = false;
        break;
        if (!z2) {
            return false;
        }
        String strSubstring = str.substring(1, str.length() - 1);
        k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return k.d(n.K0(strSubstring).toString(), str2);
    }

    public static Path d(float f10, float f11, float f12, float f13) {
        Path path = new Path();
        path.moveTo(f10, f11);
        path.lineTo(f12, f13);
        return path;
    }

    public static String e(String str, String str2) {
        k.m(str, "tableName");
        k.m(str2, "triggerType");
        return "`room_table_modification_trigger_" + str + '_' + str2 + '`';
    }

    public static l3.c f(j4.c cVar, SQLiteDatabase sQLiteDatabase) {
        k.m(cVar, "refHolder");
        k.m(sQLiteDatabase, "sqLiteDatabase");
        l3.c cVar2 = (l3.c) cVar.f14778h;
        if (cVar2 != null && k.d(cVar2.f16689e, sQLiteDatabase)) {
            return cVar2;
        }
        l3.c cVar3 = new l3.c(sQLiteDatabase);
        cVar.f14778h = cVar3;
        return cVar3;
    }

    public static n2.c g(String str, int i6, String str2) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        k.m(str2, "activityName");
        return new n2.c(str, i6, str2);
    }

    @Override // t2.d
    public final void b(int i6, Object obj) {
        String str;
        switch (this.f9186e) {
            case 5:
                break;
            default:
                switch (i6) {
                    case 1:
                        str = "RESULT_INSTALL_SUCCESS";
                        break;
                    case 2:
                        str = "RESULT_ALREADY_INSTALLED";
                        break;
                    case 3:
                        str = "RESULT_UNSUPPORTED_ART_VERSION";
                        break;
                    case 4:
                        str = "RESULT_NOT_WRITABLE";
                        break;
                    case 5:
                        str = "RESULT_DESIRED_FORMAT_UNSUPPORTED";
                        break;
                    case 6:
                        str = "RESULT_BASELINE_PROFILE_NOT_FOUND";
                        break;
                    case 7:
                        str = "RESULT_IO_EXCEPTION";
                        break;
                    case 8:
                        str = "RESULT_PARSE_EXCEPTION";
                        break;
                    default:
                        str = "";
                        break;
                }
                if (i6 == 6 || i6 == 7 || i6 == 8) {
                    Log.e("ProfileInstaller", str, (Throwable) obj);
                } else {
                    Log.d("ProfileInstaller", str);
                }
                break;
        }
    }

    public final CharSequence h(Preference preference) {
        switch (this.f9186e) {
            case 3:
                EditTextPreference editTextPreference = (EditTextPreference) preference;
                return TextUtils.isEmpty(editTextPreference.f2940j0) ? editTextPreference.f2972e.getString(R.string.not_set) : editTextPreference.f2940j0;
            default:
                ListPreference listPreference = (ListPreference) preference;
                return TextUtils.isEmpty(listPreference.Y()) ? listPreference.f2972e.getString(R.string.not_set) : listPreference.Y();
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(int i6, int i10) {
        this(0);
        this.f9186e = i6;
        int i11 = 1;
        if (i6 == 1) {
            this(i11);
            return;
        }
        int i12 = 2;
        if (i6 == 2) {
            this(i12);
            return;
        }
        switch (i6) {
            case 8:
                this(8);
                break;
            case 9:
                this(9);
                break;
            case 10:
                this(10);
                break;
            case 11:
                this(11);
                break;
            case 12:
                this(12);
                break;
            case 13:
                this(13);
                break;
            case 14:
                this(14);
                break;
            case 15:
                this(15);
                break;
            case 16:
                this(16);
                break;
            case 17:
                this(17);
                break;
            case 18:
                this(18);
                break;
            case 19:
                this(19);
                break;
            case 20:
                this(20);
                break;
            case 21:
                this(21);
                break;
            case 22:
                this(22);
                break;
            case 23:
                this(23);
                break;
            case 24:
                this(24);
                break;
            case 25:
                this(25);
                break;
            case 26:
                this(26);
                break;
            case 27:
                this(27);
                break;
            case 28:
                this(28);
                break;
            default:
                break;
        }
    }

    public b() {
        this.f9186e = 29;
    }
}
