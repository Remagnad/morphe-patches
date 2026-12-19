package q0;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import java.io.IOException;
import java.util.WeakHashMap;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public abstract class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ThreadLocal f20480a = new ThreadLocal();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final WeakHashMap f20481b = new WeakHashMap(0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f20482c = new Object();

    public static ColorStateList a(Resources resources, int i6, Resources.Theme theme) {
        ColorStateList colorStateListA;
        ColorStateList colorStateList;
        l lVar;
        m mVar = new m(resources, theme);
        synchronized (f20482c) {
            SparseArray sparseArray = (SparseArray) f20481b.get(mVar);
            colorStateListA = null;
            if (sparseArray == null || sparseArray.size() <= 0 || (lVar = (l) sparseArray.get(i6)) == null) {
                colorStateList = null;
            } else if (!lVar.f20473b.equals(resources.getConfiguration()) || (!(theme == null && lVar.f20474c == 0) && (theme == null || lVar.f20474c != theme.hashCode()))) {
                sparseArray.remove(i6);
                colorStateList = null;
            } else {
                colorStateList = lVar.f20472a;
            }
        }
        if (colorStateList != null) {
            return colorStateList;
        }
        ThreadLocal threadLocal = f20480a;
        TypedValue typedValue = (TypedValue) threadLocal.get();
        if (typedValue == null) {
            typedValue = new TypedValue();
            threadLocal.set(typedValue);
        }
        resources.getValue(i6, typedValue, true);
        int i10 = typedValue.type;
        if (!(i10 >= 28 && i10 <= 31)) {
            try {
                colorStateListA = b.a(resources, resources.getXml(i6), theme);
            } catch (Exception e3) {
                Log.w("ResourcesCompat", "Failed to inflate ColorStateList, leaving it to the framework", e3);
            }
        }
        if (colorStateListA == null) {
            return j.b(resources, i6, theme);
        }
        synchronized (f20482c) {
            WeakHashMap weakHashMap = f20481b;
            SparseArray sparseArray2 = (SparseArray) weakHashMap.get(mVar);
            if (sparseArray2 == null) {
                sparseArray2 = new SparseArray();
                weakHashMap.put(mVar, sparseArray2);
            }
            sparseArray2.append(i6, new l(colorStateListA, mVar.f20475a.getConfiguration(), theme));
        }
        return colorStateListA;
    }

    public static Typeface b(Context context, int i6) {
        if (context.isRestricted()) {
            return null;
        }
        return c(context, i6, new TypedValue(), 0, null, false, false);
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00ad  */
    public static Typeface c(Context context, int i6, TypedValue typedValue, int i10, gi.k kVar, boolean z2, boolean z3) {
        Typeface typefaceF;
        Resources resources = context.getResources();
        resources.getValue(i6, typedValue, true);
        CharSequence charSequence = typedValue.string;
        if (charSequence == null) {
            throw new Resources.NotFoundException("Resource \"" + resources.getResourceName(i6) + "\" (" + Integer.toHexString(i6) + ") is not a Font: " + typedValue);
        }
        String string = charSequence.toString();
        if (string.startsWith("res/")) {
            int i11 = typedValue.assetCookie;
            androidx.collection.e eVar = r0.g.f21089b;
            typefaceF = (Typeface) eVar.b(r0.g.b(resources, i6, string, i11, i10));
            if (typefaceF != null) {
                if (kVar != null) {
                    kVar.h(typefaceF);
                }
            } else if (!z3) {
                try {
                    if (string.toLowerCase().endsWith(".xml")) {
                        e eVarY0 = k9.c.y0(resources.getXml(i6), resources);
                        if (eVarY0 == null) {
                            Log.e("ResourcesCompat", "Failed to find font-family tag");
                            if (kVar != null) {
                                kVar.g(-3);
                            }
                        } else {
                            typefaceF = r0.g.a(context, eVarY0, resources, i6, string, typedValue.assetCookie, i10, kVar, z2);
                        }
                    } else {
                        int i12 = typedValue.assetCookie;
                        typefaceF = r0.g.f21088a.F(resources, i6);
                        if (typefaceF != null) {
                            eVar.c(r0.g.b(resources, i6, string, i12, i10), typefaceF);
                        }
                        if (kVar != null) {
                            if (typefaceF != null) {
                                kVar.h(typefaceF);
                            } else {
                                kVar.g(-3);
                            }
                        }
                    }
                } catch (IOException e3) {
                    Log.e("ResourcesCompat", "Failed to read xml resource ".concat(string), e3);
                    if (kVar != null) {
                        kVar.g(-3);
                    }
                } catch (XmlPullParserException e10) {
                    Log.e("ResourcesCompat", "Failed to parse xml resource ".concat(string), e10);
                    if (kVar != null) {
                        kVar.g(-3);
                    }
                }
            }
            if (typefaceF == null || kVar != null || z3) {
                return typefaceF;
            }
            throw new Resources.NotFoundException("Font resource ID #0x" + Integer.toHexString(i6) + " could not be retrieved.");
        }
        if (kVar != null) {
            kVar.g(-3);
        }
        typefaceF = null;
        if (typefaceF == null) {
        }
        return typefaceF;
    }
}
