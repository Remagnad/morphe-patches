package y0;

import android.os.Build;
import android.text.TextUtils;
import android.view.View;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25863a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Class f25864b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f25865c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f25866d;

    public i0(int i6, Class cls, int i10, int i11) {
        this.f25863a = i6;
        this.f25864b = cls;
        this.f25866d = i10;
        this.f25865c = i11;
    }

    public static boolean a(Boolean bool, Boolean bool2) {
        return (bool != null && bool.booleanValue()) == (bool2 != null && bool2.booleanValue());
    }

    public final Object b(View view) {
        if (!(Build.VERSION.SDK_INT >= this.f25865c)) {
            Object tag = view.getTag(this.f25863a);
            if (this.f25864b.isInstance(tag)) {
                return tag;
            }
            return null;
        }
        g0 g0Var = (g0) this;
        int i6 = g0Var.f25854e;
        switch (i6) {
            case 0:
                return g0Var.d(view);
            case 1:
                switch (i6) {
                    case 1:
                        return u0.b(view);
                    default:
                        return w0.a(view);
                }
            case 2:
                switch (i6) {
                    case 1:
                        return u0.b(view);
                    default:
                        return w0.a(view);
                }
            default:
                return g0Var.d(view);
        }
    }

    public final void c(View view, Object obj) {
        boolean zA;
        c cVar;
        if (Build.VERSION.SDK_INT >= this.f25865c) {
            int i6 = ((g0) this).f25854e;
            switch (i6) {
                case 0:
                    Boolean bool = (Boolean) obj;
                    switch (i6) {
                        case 0:
                            u0.i(view, bool.booleanValue());
                            break;
                        default:
                            u0.g(view, bool.booleanValue());
                            break;
                    }
                    break;
                case 1:
                    CharSequence charSequence = (CharSequence) obj;
                    switch (i6) {
                        case 1:
                            u0.h(view, charSequence);
                            break;
                        default:
                            w0.b(view, charSequence);
                            break;
                    }
                    break;
                case 2:
                    CharSequence charSequence2 = (CharSequence) obj;
                    switch (i6) {
                        case 1:
                            u0.h(view, charSequence2);
                            break;
                        default:
                            w0.b(view, charSequence2);
                            break;
                    }
                    break;
                default:
                    Boolean bool2 = (Boolean) obj;
                    switch (i6) {
                        case 0:
                            u0.i(view, bool2.booleanValue());
                            break;
                        default:
                            u0.g(view, bool2.booleanValue());
                            break;
                    }
                    break;
            }
        }
        Object objB = b(view);
        int i10 = ((g0) this).f25854e;
        switch (i10) {
            case 0:
                Boolean bool3 = (Boolean) objB;
                Boolean bool4 = (Boolean) obj;
                switch (i10) {
                    case 0:
                        zA = a(bool3, bool4);
                        break;
                    default:
                        zA = a(bool3, bool4);
                        break;
                }
                break;
            case 1:
                CharSequence charSequence3 = (CharSequence) objB;
                CharSequence charSequence4 = (CharSequence) obj;
                switch (i10) {
                    case 1:
                        zA = TextUtils.equals(charSequence3, charSequence4);
                        break;
                    default:
                        zA = TextUtils.equals(charSequence3, charSequence4);
                        break;
                }
                break;
            case 2:
                CharSequence charSequence5 = (CharSequence) objB;
                CharSequence charSequence6 = (CharSequence) obj;
                switch (i10) {
                    case 1:
                        zA = TextUtils.equals(charSequence5, charSequence6);
                        break;
                    default:
                        zA = TextUtils.equals(charSequence5, charSequence6);
                        break;
                }
                break;
            default:
                Boolean bool5 = (Boolean) objB;
                Boolean bool6 = (Boolean) obj;
                switch (i10) {
                    case 0:
                        zA = a(bool5, bool6);
                        break;
                    default:
                        zA = a(bool5, bool6);
                        break;
                }
                break;
        }
        if (!zA) {
            WeakHashMap weakHashMap = y0.f25901a;
            View.AccessibilityDelegate accessibilityDelegateA = v0.a(view);
            if (accessibilityDelegateA == null) {
                cVar = null;
            } else {
                cVar = accessibilityDelegateA instanceof a ? ((a) accessibilityDelegateA).f25820a : new c(accessibilityDelegateA);
            }
            if (cVar == null) {
                cVar = new c();
            }
            y0.j(view, cVar);
            view.setTag(this.f25863a, obj);
            y0.f(this.f25866d, view);
        }
    }
}
