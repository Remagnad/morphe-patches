package cl;

import android.app.Activity;
import android.content.Context;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.samsung.android.cocktailbar.AbsCocktailLoadablePanel;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.android.cocktailbar.CocktailInfo;
import com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class i {
    public static void a(Activity activity, View view) {
        ViewGroup.LayoutParams layoutParams;
        float f10;
        gi.k.m(activity, "context");
        ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
        if (layoutParams2 instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
            gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            layoutParams = (LinearLayout.LayoutParams) layoutParams3;
        } else if (layoutParams2 instanceof FrameLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams4 = view.getLayoutParams();
            gi.k.k(layoutParams4, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            layoutParams = (FrameLayout.LayoutParams) layoutParams4;
        } else if (layoutParams2 instanceof RelativeLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams5 = view.getLayoutParams();
            gi.k.k(layoutParams5, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            layoutParams = (RelativeLayout.LayoutParams) layoutParams5;
        } else {
            layoutParams = view.getLayoutParams();
        }
        int i6 = activity.getApplicationContext().getResources().getDisplayMetrics().widthPixels;
        Context applicationContext = activity.getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        int i10 = applicationContext.getResources().getConfiguration().screenWidthDp;
        int i11 = applicationContext.getResources().getConfiguration().screenHeightDp;
        int i12 = applicationContext.getResources().getDisplayMetrics().widthPixels;
        int i13 = applicationContext.getResources().getDisplayMetrics().heightPixels;
        float f11 = i12 / applicationContext.getResources().getDisplayMetrics().xdpi;
        float f12 = i13 / applicationContext.getResources().getDisplayMetrics().ydpi;
        if (!((((float) Math.sqrt((double) ((f12 * f12) + (f11 * f11)))) >= 14.0f) && applicationContext.getResources().getConfiguration().semIsPopOver()) && (i11 <= 411 || i10 <= 588 || i10 > 959)) {
            f10 = 960 <= i10 && i10 < 1920 ? 840.0f / i10 : 1.0f;
        } else {
            f10 = 0.86f;
        }
        layoutParams.width = (int) (i6 * f10);
        view.setLayoutParams(layoutParams);
    }

    public static void b(String str) {
        Log.i("i", "clearInflaterConstructMap packageName=".concat(str));
        try {
            Field declaredField = Class.forName(LayoutInflater.class.getName()).getDeclaredField("sConstructorMap");
            declaredField.setAccessible(true);
            HashMap map = (HashMap) declaredField.get("");
            if (map == null) {
                return;
            }
            Set<String> setKeySet = map.keySet();
            ArrayList arrayList = new ArrayList();
            for (String str2 : setKeySet) {
                if (str2.contains(str)) {
                    arrayList.add(str2);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                map.remove((String) it.next());
            }
        } catch (ClassNotFoundException | IllegalAccessException | NoSuchFieldException e3) {
            Log.e("i", e3.toString());
        }
    }

    public static q c(Context context, Cocktail cocktail, String str) {
        HoneyFactory honeyFactory = new zk.j(context).f26439a;
        KeyEvent.Callback view = (honeyFactory == null ? null : honeyFactory.create(new HoneyInfo(null, str, HoneyType.APPSEDGE.getType()), new HoneyData(-1, new ArrayList(), null, null), context)).getView();
        if (view instanceof g) {
            return new q(context, cocktail, (g) view);
        }
        return null;
    }

    public static e d(Context context, Cocktail cocktail) {
        CocktailInfo cocktailInfo = cocktail.getCocktailInfo();
        if (cocktailInfo == null) {
            Log.i("i", "composeCocktailWithClassInfo: invalid cocktailInfo");
            return null;
        }
        Log.i("i", "composeCocktail ClassInfo : " + cocktailInfo.getClassInfo() + " Bundle: " + cocktailInfo.getContentInfo());
        String strI = hi.a.I(cocktailInfo);
        String strS = hi.a.s(cocktailInfo);
        if (strI != null && strS != null) {
            try {
                int iM0 = hi.a.M0(cocktail.getUid());
                if (!hk.b.a(context).b(iM0, strI)) {
                    return null;
                }
                if (strI.equals(WidgetSearchProvider.LAUNCHER_PACKAGE)) {
                    return c(context, cocktail, strI);
                }
                b(strI);
                Context contextA = tm.a.A().a(iM0, context, strI);
                if (contextA == null) {
                    return null;
                }
                Object objE = e(contextA, context, Class.forName(strS, true, contextA.getClassLoader()), cocktail);
                if (objE instanceof AbsCocktailLoadablePanel) {
                    Log.i("i", "AbsCocktailLoadablePanel");
                    return new c(context, cocktail, objE);
                }
                if (objE instanceof SemAbsCocktailLoadablePanel) {
                    Log.i("i", "SemAbsCocktailLoadablePanel");
                    return new q(context, cocktail, objE);
                }
            } catch (Exception e3) {
                Log.e("i", "Exception " + Log.getStackTraceString(e3));
            }
        }
        return null;
    }

    public static Object e(Context context, Context context2, Class cls, Cocktail cocktail) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Constructor constructor;
        Object objNewInstance;
        try {
            constructor = cls.getConstructor(Context.class, Context.class);
            try {
                objNewInstance = constructor.newInstance(context, context2);
            } catch (NoSuchMethodException unused) {
                Log.i("i", "composeCocktailWithBundle - panel has no cocktail context constructor" + cocktail.getCocktailId());
                objNewInstance = null;
            }
        } catch (NoSuchMethodException unused2) {
            constructor = null;
        }
        if (constructor != null) {
            return objNewInstance;
        }
        try {
            return cls.getConstructor(Context.class).newInstance(context);
        } catch (NoSuchMethodException e3) {
            Log.e("i", e3.getMessage());
            return null;
        }
    }
}
