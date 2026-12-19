package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.Xml;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f1528a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f1529b = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f1530c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final o f1531d;

    public f(Context context, XmlResourceParser xmlResourceParser) {
        this.f1530c = -1;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xmlResourceParser), r.f1642h);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        for (int i6 = 0; i6 < indexCount; i6++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i6);
            if (index == 0) {
                this.f1528a = typedArrayObtainStyledAttributes.getResourceId(index, this.f1528a);
            } else if (index == 1) {
                int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, this.f1530c);
                this.f1530c = resourceId;
                String resourceTypeName = context.getResources().getResourceTypeName(resourceId);
                context.getResources().getResourceName(resourceId);
                if ("layout".equals(resourceTypeName)) {
                    o oVar = new o();
                    this.f1531d = oVar;
                    oVar.c(context, resourceId);
                }
            }
        }
        typedArrayObtainStyledAttributes.recycle();
    }
}
