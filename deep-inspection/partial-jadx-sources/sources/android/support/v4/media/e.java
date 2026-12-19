package android.support.v4.media;

import android.content.Context;
import android.graphics.Point;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.x0;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.ui.common.iconview.style.IconDisplayOption;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract /* synthetic */ class e {
    public static void A(StringBuilder sb2, String str, String str2, String str3, String str4) {
        sb2.append(str);
        sb2.append(str2);
        sb2.append(str3);
        sb2.append(str4);
    }

    public static /* synthetic */ String B(int i6) {
        if (i6 == 1) {
            return "NONE";
        }
        if (i6 == 2) {
            return "ADDING";
        }
        return i6 == 3 ? "REMOVING" : "null";
    }

    public static /* synthetic */ String C(int i6) {
        if (i6 == 1) {
            return "REMOVED";
        }
        if (i6 == 2) {
            return "VISIBLE";
        }
        if (i6 == 3) {
            return "GONE";
        }
        return i6 == 4 ? "INVISIBLE" : "null";
    }

    public static /* synthetic */ String D(int i6) {
        if (i6 == 1) {
            return "INVARIANT";
        }
        if (i6 == 2) {
            return "IN";
        }
        return i6 == 3 ? "OUT" : "null";
    }

    public static /* synthetic */ String E(int i6) {
        if (i6 == 1) {
            return "NONE";
        }
        if (i6 == 2) {
            return "SLIDE";
        }
        return i6 == 3 ? "FADE" : "null";
    }

    public static /* synthetic */ String F(int i6) {
        if (i6 == 1) {
            return "BEGIN_ARRAY";
        }
        if (i6 == 2) {
            return "END_ARRAY";
        }
        if (i6 == 3) {
            return "BEGIN_OBJECT";
        }
        if (i6 == 4) {
            return "END_OBJECT";
        }
        if (i6 == 5) {
            return "NAME";
        }
        if (i6 == 6) {
            return "STRING";
        }
        if (i6 == 7) {
            return "NUMBER";
        }
        if (i6 == 8) {
            return "BOOLEAN";
        }
        if (i6 == 9) {
            return "NULL";
        }
        return i6 == 10 ? "END_DOCUMENT" : "null";
    }

    public static final void a(int i6, View view) {
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        if (i10 == 0) {
            ViewGroup viewGroup = (ViewGroup) view.getParent();
            if (viewGroup != null) {
                if (x0.I(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: Removing view " + view + " from container " + viewGroup);
                }
                viewGroup.removeView(view);
                return;
            }
            return;
        }
        if (i10 == 1) {
            if (x0.I(2)) {
                Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to VISIBLE");
            }
            view.setVisibility(0);
            return;
        }
        if (i10 == 2) {
            if (x0.I(2)) {
                Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to GONE");
            }
            view.setVisibility(8);
            return;
        }
        if (i10 != 3) {
            return;
        }
        if (x0.I(2)) {
            Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to INVISIBLE");
        }
        view.setVisibility(4);
    }

    public static int b(int i6) {
        if (i6 == 0) {
            return 2;
        }
        if (i6 == 4) {
            return 4;
        }
        if (i6 == 8) {
            return 3;
        }
        throw new IllegalArgumentException(l("Unknown visibility ", i6));
    }

    public static int c(View view) {
        if (view.getAlpha() == 0.0f && view.getVisibility() == 0) {
            return 4;
        }
        return b(view.getVisibility());
    }

    public static /* synthetic */ int d(int i6) {
        if (i6 == 1) {
            return 0;
        }
        if (i6 == 2) {
            return 1;
        }
        if (i6 == 3) {
            return 3;
        }
        throw null;
    }

    public static /* synthetic */ int e(int i6) {
        if (i6 == 1) {
            return R.layout.picker_app_list_selectlayout_template_land;
        }
        if (i6 == 2) {
            return R.layout.picker_app_list_selectlayout_template_land_header_only;
        }
        if (i6 == 3) {
            return R.layout.picker_app_list_selectlayout_template_land_with_selected;
        }
        if (i6 == 4) {
            return R.layout.picker_app_list_selectlayout_template_portrait;
        }
        if (i6 == 5) {
            return R.layout.picker_app_list_selectlayout_template_portrait_with_selected;
        }
        throw null;
    }

    public static float f(float f10, float f11, float f12, float f13) {
        return (f10 * f11) + f12 + f13;
    }

    public static int g(float f10, int i6, int i10) {
        return (Float.hashCode(f10) + i6) * i10;
    }

    public static int h(long j10, int i6, int i10) {
        return (Long.hashCode(j10) + i6) * i10;
    }

    public static int i(Context context) {
        return context.getResources().getConfiguration().getLayoutDirection();
    }

    public static Point j(HashMap map, Point point, IconDisplayOption iconDisplayOption, int i6, int i10) {
        map.put(point, iconDisplayOption);
        return new Point(i6, i10);
    }

    public static String k(RecyclerView recyclerView, StringBuilder sb2) {
        sb2.append(recyclerView.exceptionLabel());
        return sb2.toString();
    }

    public static String l(String str, int i6) {
        return str + i6;
    }

    public static String m(String str, int i6, String str2, int i10) {
        return str + i6 + str2 + i10;
    }

    public static String n(String str, int i6, String str2, int i10, String str3) {
        return str + i6 + str2 + i10 + str3;
    }

    public static String o(String str, Fragment fragment, String str2) {
        return str + fragment + str2;
    }

    public static String p(String str, Object obj) {
        return str + obj;
    }

    public static String q(String str, String str2) {
        return str + str2;
    }

    public static String r(String str, String str2, String str3) {
        return str + str2 + str3;
    }

    public static StringBuilder s(String str, int i6, String str2, int i10, String str3) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(i6);
        sb2.append(str2);
        sb2.append(i10);
        sb2.append(str3);
        return sb2;
    }

    public static StringBuilder t(String str, String str2, String str3) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(str2);
        sb2.append(str3);
        return sb2;
    }

    public static StringBuilder u(String str, String str2, String str3, int i6, String str4) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(str2);
        sb2.append(str3);
        sb2.append(i6);
        sb2.append(str4);
        return sb2;
    }

    public static void v(int i6, HashMap map, String str, int i10, String str2, int i11, String str3, int i12, String str4) {
        map.put(str, Integer.valueOf(i6));
        map.put(str2, Integer.valueOf(i10));
        map.put(str3, Integer.valueOf(i11));
        map.put(str4, Integer.valueOf(i12));
    }

    public static /* synthetic */ void w(Object obj) {
        if (obj != null) {
            throw new ClassCastException();
        }
    }

    public static void x(String str, int i6, String str2) {
        Log.i(str2, str + i6);
    }

    public static void y(String str, String str2, String str3) {
        Log.i(str3, str + str2);
    }

    public static void z(StringBuilder sb2, float f10, String str, float f11, String str2) {
        sb2.append(f10);
        sb2.append(str);
        sb2.append(f11);
        sb2.append(str2);
    }
}
