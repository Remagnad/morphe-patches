package v0;

import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.util.Base64;
import java.util.List;
import w6.k;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24161a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24162b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f24163c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f24164d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f24165e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f24166f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Object f24167g;

    public c(Intent intent) {
        this.f24161a = 2;
        this.f24167g = intent;
        this.f24163c = null;
        this.f24164d = null;
        this.f24165e = null;
        this.f24166f = null;
        this.f24162b = 0;
    }

    public static c a(Context context, int i6) {
        k9.a.i(i6 != 0, "Cannot create a CalendarItemStyle with a styleResId of 0");
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i6, d6.a.f8354t);
        Rect rect = new Rect(typedArrayObtainStyledAttributes.getDimensionPixelOffset(0, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(2, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(1, 0), typedArrayObtainStyledAttributes.getDimensionPixelOffset(3, 0));
        ColorStateList colorStateListE = k9.a.E(context, typedArrayObtainStyledAttributes, 4);
        ColorStateList colorStateListE2 = k9.a.E(context, typedArrayObtainStyledAttributes, 9);
        ColorStateList colorStateListE3 = k9.a.E(context, typedArrayObtainStyledAttributes, 7);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(8, 0);
        k kVar = new k(k.a(context, typedArrayObtainStyledAttributes.getResourceId(5, 0), typedArrayObtainStyledAttributes.getResourceId(6, 0), new w6.a(0)));
        typedArrayObtainStyledAttributes.recycle();
        return new c(colorStateListE, colorStateListE2, colorStateListE3, dimensionPixelSize, kVar, rect);
    }

    public final String toString() {
        switch (this.f24161a) {
            case 0:
                StringBuilder sb2 = new StringBuilder();
                sb2.append("FontRequest {mProviderAuthority: " + ((String) this.f24163c) + ", mProviderPackage: " + ((String) this.f24164d) + ", mQuery: " + ((String) this.f24165e) + ", mCertificates:");
                int i6 = 0;
                while (true) {
                    List list = (List) this.f24167g;
                    if (i6 >= list.size()) {
                        sb2.append("}");
                        sb2.append("mCertificatesArray: " + this.f24162b);
                        return sb2.toString();
                    }
                    sb2.append(" [");
                    List list2 = (List) list.get(i6);
                    for (int i10 = 0; i10 < list2.size(); i10++) {
                        sb2.append(" \"");
                        sb2.append(Base64.encodeToString((byte[]) list2.get(i10), 0));
                        sb2.append("\"");
                    }
                    sb2.append(" ]");
                    i6++;
                }
                break;
            default:
                return super.toString();
        }
    }

    public c(String str, String str2, String str3, List list) {
        this.f24161a = 0;
        str.getClass();
        this.f24163c = str;
        str2.getClass();
        this.f24164d = str2;
        this.f24165e = str3;
        list.getClass();
        this.f24167g = list;
        this.f24162b = 0;
        this.f24166f = str + "-" + str2 + "-" + str3;
    }

    public c(ColorStateList colorStateList, ColorStateList colorStateList2, ColorStateList colorStateList3, int i6, k kVar, Rect rect) {
        this.f24161a = 1;
        k9.a.j(rect.left);
        k9.a.j(rect.top);
        k9.a.j(rect.right);
        k9.a.j(rect.bottom);
        this.f24163c = rect;
        this.f24164d = colorStateList2;
        this.f24165e = colorStateList;
        this.f24166f = colorStateList3;
        this.f24162b = i6;
        this.f24167g = kVar;
    }
}
