package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.Log;
import android.util.Xml;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f1532a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f1533b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f1534c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f1535d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f1536e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final o f1537f;

    public g(Context context, XmlResourceParser xmlResourceParser) {
        this.f1532a = Float.NaN;
        this.f1533b = Float.NaN;
        this.f1534c = Float.NaN;
        this.f1535d = Float.NaN;
        this.f1536e = -1;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xmlResourceParser), r.f1644j);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        for (int i6 = 0; i6 < indexCount; i6++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i6);
            if (index == 0) {
                int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, this.f1536e);
                this.f1536e = resourceId;
                String resourceTypeName = context.getResources().getResourceTypeName(resourceId);
                context.getResources().getResourceName(resourceId);
                if ("layout".equals(resourceTypeName)) {
                    o oVar = new o();
                    this.f1537f = oVar;
                    oVar.c(context, resourceId);
                }
            } else if (index == 1) {
                this.f1535d = typedArrayObtainStyledAttributes.getDimension(index, this.f1535d);
            } else if (index == 2) {
                this.f1533b = typedArrayObtainStyledAttributes.getDimension(index, this.f1533b);
            } else if (index == 3) {
                this.f1534c = typedArrayObtainStyledAttributes.getDimension(index, this.f1534c);
            } else if (index == 4) {
                this.f1532a = typedArrayObtainStyledAttributes.getDimension(index, this.f1532a);
            } else {
                Log.v("ConstraintLayoutStates", "Unknown tag");
            }
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public final boolean a(float f10, float f11) {
        float f12 = this.f1532a;
        if (!Float.isNaN(f12) && f10 < f12) {
            return false;
        }
        float f13 = this.f1533b;
        if (!Float.isNaN(f13) && f11 < f13) {
            return false;
        }
        float f14 = this.f1534c;
        if (!Float.isNaN(f14) && f10 > f14) {
            return false;
        }
        float f15 = this.f1535d;
        return Float.isNaN(f15) || f11 <= f15;
    }
}
