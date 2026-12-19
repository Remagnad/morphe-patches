package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import java.util.Arrays;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends View {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int[] f1472e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1473h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f1474i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public g0.a f1475j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f1476k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f1477l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HashMap f1478m;

    public b(Context context) {
        super(context);
        this.f1472e = new int[32];
        this.f1478m = new HashMap();
        this.f1474i = context;
        e(null);
    }

    public final void a(String str) {
        Context context;
        if (str == null || str.length() == 0 || (context = this.f1474i) == null) {
            return;
        }
        String strTrim = str.trim();
        if (getParent() instanceof ConstraintLayout) {
        }
        ConstraintLayout constraintLayout = getParent() instanceof ConstraintLayout ? (ConstraintLayout) getParent() : null;
        int identifier = 0;
        if (isInEditMode() && constraintLayout != null) {
            Object designInformation = constraintLayout.getDesignInformation(0, strTrim);
            if (designInformation instanceof Integer) {
                identifier = ((Integer) designInformation).intValue();
            }
        }
        if (identifier == 0 && constraintLayout != null) {
            identifier = d(constraintLayout, strTrim);
        }
        if (identifier == 0) {
            try {
                identifier = q.class.getField(strTrim).getInt(null);
            } catch (Exception unused) {
            }
        }
        if (identifier == 0) {
            identifier = context.getResources().getIdentifier(strTrim, "id", context.getPackageName());
        }
        if (identifier != 0) {
            this.f1478m.put(Integer.valueOf(identifier), strTrim);
            b(identifier);
        } else {
            Log.w("ConstraintHelper", "Could not find id of \"" + strTrim + "\"");
        }
    }

    public final void b(int i6) {
        if (i6 == getId()) {
            return;
        }
        int i10 = this.f1473h + 1;
        int[] iArr = this.f1472e;
        if (i10 > iArr.length) {
            this.f1472e = Arrays.copyOf(iArr, iArr.length * 2);
        }
        int[] iArr2 = this.f1472e;
        int i11 = this.f1473h;
        iArr2[i11] = i6;
        this.f1473h = i11 + 1;
    }

    public final void c(String str) {
        if (str == null || str.length() == 0 || this.f1474i == null) {
            return;
        }
        String strTrim = str.trim();
        ConstraintLayout constraintLayout = getParent() instanceof ConstraintLayout ? (ConstraintLayout) getParent() : null;
        if (constraintLayout == null) {
            Log.w("ConstraintHelper", "Parent not a ConstraintLayout");
            return;
        }
        int childCount = constraintLayout.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = constraintLayout.getChildAt(i6);
            ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
            if ((layoutParams instanceof d) && strTrim.equals(((d) layoutParams).Y)) {
                if (childAt.getId() == -1) {
                    Log.w("ConstraintHelper", "to use ConstraintTag view " + childAt.getClass().getSimpleName() + " must have an ID");
                } else {
                    b(childAt.getId());
                }
            }
        }
    }

    public final int d(ConstraintLayout constraintLayout, String str) {
        Resources resources;
        String resourceEntryName;
        if (str == null || constraintLayout == null || (resources = this.f1474i.getResources()) == null) {
            return 0;
        }
        int childCount = constraintLayout.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = constraintLayout.getChildAt(i6);
            if (childAt.getId() != -1) {
                try {
                    resourceEntryName = resources.getResourceEntryName(childAt.getId());
                } catch (Resources.NotFoundException unused) {
                    resourceEntryName = null;
                }
                if (str.equals(resourceEntryName)) {
                    return childAt.getId();
                }
            }
        }
        return 0;
    }

    public abstract void e(AttributeSet attributeSet);

    public final void f() {
        if (this.f1475j == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams instanceof d) {
            ((d) layoutParams).f1510p0 = this.f1475j;
        }
    }

    public int[] getReferencedIds() {
        return Arrays.copyOf(this.f1472e, this.f1473h);
    }

    @Override // android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        String str = this.f1476k;
        if (str != null) {
            setIds(str);
        }
        String str2 = this.f1477l;
        if (str2 != null) {
            setReferenceTags(str2);
        }
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        setMeasuredDimension(0, 0);
    }

    public void setIds(String str) {
        this.f1476k = str;
        if (str == null) {
            return;
        }
        int i6 = 0;
        this.f1473h = 0;
        while (true) {
            int iIndexOf = str.indexOf(44, i6);
            if (iIndexOf == -1) {
                a(str.substring(i6));
                return;
            } else {
                a(str.substring(i6, iIndexOf));
                i6 = iIndexOf + 1;
            }
        }
    }

    public void setReferenceTags(String str) {
        this.f1477l = str;
        if (str == null) {
            return;
        }
        int i6 = 0;
        this.f1473h = 0;
        while (true) {
            int iIndexOf = str.indexOf(44, i6);
            if (iIndexOf == -1) {
                c(str.substring(i6));
                return;
            } else {
                c(str.substring(i6, iIndexOf));
                i6 = iIndexOf + 1;
            }
        }
    }

    public void setReferencedIds(int[] iArr) {
        this.f1476k = null;
        this.f1473h = 0;
        for (int i6 : iArr) {
            b(i6);
        }
    }

    @Override // android.view.View
    public final void setTag(int i6, Object obj) {
        super.setTag(i6, obj);
        if (obj == null && this.f1476k == null) {
            b(i6);
        }
    }

    public b(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f1472e = new int[32];
        this.f1478m = new HashMap();
        this.f1474i = context;
        e(attributeSet);
    }
}
