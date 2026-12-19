package k0;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import java.lang.reflect.Constructor;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ViewGroup.MarginLayoutParams {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public c f15998a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f15999b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f16000c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f16001d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f16002e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f16003f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f16004g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f16005h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f16006i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f16007j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View f16008k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f16009l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f16010m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f16011n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f16012o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f16013p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Rect f16014q;

    public f() {
        super(-2, -2);
        this.f15999b = false;
        this.f16000c = 0;
        this.f16001d = 0;
        this.f16002e = -1;
        this.f16003f = -1;
        this.f16004g = 0;
        this.f16005h = 0;
        this.f16014q = new Rect();
    }

    public final boolean a(int i6) {
        if (i6 == 0) {
            return this.f16011n;
        }
        if (i6 != 1) {
            return false;
        }
        return this.f16012o;
    }

    public final void b(c cVar) {
        c cVar2 = this.f15998a;
        if (cVar2 != cVar) {
            if (cVar2 != null) {
                cVar2.g();
            }
            this.f15998a = cVar;
            this.f15999b = true;
            if (cVar != null) {
                cVar.d(this);
            }
        }
    }

    public f(Context context, AttributeSet attributeSet) {
        c cVar;
        super(context, attributeSet);
        this.f15999b = false;
        this.f16000c = 0;
        this.f16001d = 0;
        this.f16002e = -1;
        this.f16003f = -1;
        this.f16004g = 0;
        this.f16005h = 0;
        this.f16014q = new Rect();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, j0.a.f14705b);
        this.f16000c = typedArrayObtainStyledAttributes.getInteger(0, 0);
        this.f16003f = typedArrayObtainStyledAttributes.getResourceId(1, -1);
        this.f16001d = typedArrayObtainStyledAttributes.getInteger(2, 0);
        this.f16002e = typedArrayObtainStyledAttributes.getInteger(6, -1);
        this.f16004g = typedArrayObtainStyledAttributes.getInt(5, 0);
        this.f16005h = typedArrayObtainStyledAttributes.getInt(4, 0);
        boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(3);
        this.f15999b = zHasValue;
        if (zHasValue) {
            String string = typedArrayObtainStyledAttributes.getString(3);
            String str = CoordinatorLayout.B;
            if (TextUtils.isEmpty(string)) {
                cVar = null;
            } else {
                if (string.startsWith(".")) {
                    string = context.getPackageName() + string;
                } else if (string.indexOf(46) < 0) {
                    String str2 = CoordinatorLayout.B;
                    if (!TextUtils.isEmpty(str2)) {
                        string = str2 + '.' + string;
                    }
                }
                try {
                    ThreadLocal threadLocal = CoordinatorLayout.D;
                    Map map = (Map) threadLocal.get();
                    if (map == null) {
                        map = new HashMap();
                        threadLocal.set(map);
                    }
                    Constructor<?> constructor = (Constructor) map.get(string);
                    if (constructor == null) {
                        constructor = Class.forName(string, false, context.getClassLoader()).getConstructor(CoordinatorLayout.C);
                        constructor.setAccessible(true);
                        map.put(string, constructor);
                    }
                    cVar = (c) constructor.newInstance(context, attributeSet);
                } catch (Exception e3) {
                    throw new RuntimeException(android.support.v4.media.e.q("Could not inflate Behavior subclass ", string), e3);
                }
            }
            this.f15998a = cVar;
        }
        typedArrayObtainStyledAttributes.recycle();
        c cVar2 = this.f15998a;
        if (cVar2 != null) {
            cVar2.d(this);
        }
    }

    public f(f fVar) {
        super((ViewGroup.MarginLayoutParams) fVar);
        this.f15999b = false;
        this.f16000c = 0;
        this.f16001d = 0;
        this.f16002e = -1;
        this.f16003f = -1;
        this.f16004g = 0;
        this.f16005h = 0;
        this.f16014q = new Rect();
    }

    public f(ViewGroup.MarginLayoutParams marginLayoutParams) {
        super(marginLayoutParams);
        this.f15999b = false;
        this.f16000c = 0;
        this.f16001d = 0;
        this.f16002e = -1;
        this.f16003f = -1;
        this.f16004g = 0;
        this.f16005h = 0;
        this.f16014q = new Rect();
    }

    public f(ViewGroup.LayoutParams layoutParams) {
        super(layoutParams);
        this.f15999b = false;
        this.f16000c = 0;
        this.f16001d = 0;
        this.f16002e = -1;
        this.f16003f = -1;
        this.f16004g = 0;
        this.f16005h = 0;
        this.f16014q = new Rect();
    }
}
