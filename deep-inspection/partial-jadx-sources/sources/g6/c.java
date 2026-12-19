package g6;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Xml;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.io.IOException;
import java.util.Locale;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f11626a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f11627b = new b();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f11628c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f11629d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f11630e;

    public c(Context context) {
        AttributeSet attributeSet;
        int styleAttribute;
        int next;
        b bVar = new b();
        int i6 = bVar.f11609e;
        if (i6 != 0) {
            try {
                XmlResourceParser xml = context.getResources().getXml(i6);
                do {
                    next = xml.next();
                    if (next == 2) {
                        break;
                    }
                } while (next != 1);
                if (next != 2) {
                    throw new XmlPullParserException("No start tag found");
                }
                if (!TextUtils.equals(xml.getName(), "badge")) {
                    throw new XmlPullParserException("Must have a <" + ((Object) "badge") + "> start tag");
                }
                AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
                styleAttribute = attributeSetAsAttributeSet.getStyleAttribute();
                attributeSet = attributeSetAsAttributeSet;
            } catch (IOException | XmlPullParserException e3) {
                Resources.NotFoundException notFoundException = new Resources.NotFoundException("Can't load badge resource ID #0x" + Integer.toHexString(i6));
                notFoundException.initCause(e3);
                throw notFoundException;
            }
        } else {
            attributeSet = null;
            styleAttribute = 0;
        }
        TypedArray typedArrayC0 = tm.a.c0(context, attributeSet, d6.a.f8337c, R.attr.badgeStyle, styleAttribute == 0 ? 2132018593 : styleAttribute, new int[0]);
        Resources resources = context.getResources();
        this.f11628c = typedArrayC0.getDimensionPixelSize(2, resources.getDimensionPixelSize(R.dimen.mtrl_badge_radius));
        this.f11630e = typedArrayC0.getDimensionPixelSize(4, resources.getDimensionPixelSize(R.dimen.mtrl_badge_long_text_horizontal_padding));
        this.f11629d = typedArrayC0.getDimensionPixelSize(5, resources.getDimensionPixelSize(R.dimen.mtrl_badge_with_text_radius));
        b bVar2 = this.f11627b;
        int i10 = bVar.f11612j;
        bVar2.f11612j = i10 == -2 ? ScoverState.TYPE_NFC_SMART_COVER : i10;
        CharSequence charSequence = bVar.f11616n;
        bVar2.f11616n = charSequence == null ? context.getString(R.string.mtrl_badge_numberless_content_description) : charSequence;
        b bVar3 = this.f11627b;
        int i11 = bVar.f11617o;
        bVar3.f11617o = i11 == 0 ? R.plurals.mtrl_badge_content_description : i11;
        int i12 = bVar.f11618p;
        bVar3.f11618p = i12 == 0 ? R.string.mtrl_exceed_max_badge_number_content_description : i12;
        Boolean bool = bVar.f11620r;
        bVar3.f11620r = Boolean.valueOf(bool == null || bool.booleanValue());
        b bVar4 = this.f11627b;
        int i13 = bVar.f11614l;
        bVar4.f11614l = i13 == -2 ? typedArrayC0.getInt(8, 4) : i13;
        int i14 = bVar.f11613k;
        if (i14 != -2) {
            this.f11627b.f11613k = i14;
        } else if (typedArrayC0.hasValue(9)) {
            this.f11627b.f11613k = typedArrayC0.getInt(9, 0);
        } else {
            this.f11627b.f11613k = -1;
        }
        b bVar5 = this.f11627b;
        Integer num = bVar.f11610h;
        bVar5.f11610h = Integer.valueOf(num == null ? k9.a.E(context, typedArrayC0, 0).getDefaultColor() : num.intValue());
        Integer num2 = bVar.f11611i;
        if (num2 != null) {
            this.f11627b.f11611i = num2;
        } else if (typedArrayC0.hasValue(3)) {
            this.f11627b.f11611i = Integer.valueOf(k9.a.E(context, typedArrayC0, 3).getDefaultColor());
        } else {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(2132018020, d.a.f8229z);
            typedArrayObtainStyledAttributes.getDimension(0, 0.0f);
            ColorStateList colorStateListE = k9.a.E(context, typedArrayObtainStyledAttributes, 3);
            k9.a.E(context, typedArrayObtainStyledAttributes, 4);
            k9.a.E(context, typedArrayObtainStyledAttributes, 5);
            typedArrayObtainStyledAttributes.getInt(2, 0);
            typedArrayObtainStyledAttributes.getInt(1, 1);
            int i15 = typedArrayObtainStyledAttributes.hasValue(12) ? 12 : 10;
            typedArrayObtainStyledAttributes.getResourceId(i15, 0);
            typedArrayObtainStyledAttributes.getString(i15);
            typedArrayObtainStyledAttributes.getBoolean(14, false);
            k9.a.E(context, typedArrayObtainStyledAttributes, 6);
            typedArrayObtainStyledAttributes.getFloat(7, 0.0f);
            typedArrayObtainStyledAttributes.getFloat(8, 0.0f);
            typedArrayObtainStyledAttributes.getFloat(9, 0.0f);
            typedArrayObtainStyledAttributes.recycle();
            TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(2132018020, d6.a.f8357x);
            typedArrayObtainStyledAttributes2.hasValue(0);
            typedArrayObtainStyledAttributes2.getFloat(0, 0.0f);
            typedArrayObtainStyledAttributes2.recycle();
            this.f11627b.f11611i = Integer.valueOf(colorStateListE.getDefaultColor());
        }
        b bVar6 = this.f11627b;
        Integer num3 = bVar.f11619q;
        bVar6.f11619q = Integer.valueOf(num3 == null ? typedArrayC0.getInt(1, 8388661) : num3.intValue());
        b bVar7 = this.f11627b;
        Integer num4 = bVar.f11621s;
        bVar7.f11621s = Integer.valueOf(num4 == null ? typedArrayC0.getDimensionPixelOffset(6, 0) : num4.intValue());
        b bVar8 = this.f11627b;
        Integer num5 = bVar.f11622t;
        bVar8.f11622t = Integer.valueOf(num5 == null ? typedArrayC0.getDimensionPixelOffset(10, 0) : num5.intValue());
        b bVar9 = this.f11627b;
        Integer num6 = bVar.f11623u;
        bVar9.f11623u = Integer.valueOf(num6 == null ? typedArrayC0.getDimensionPixelOffset(7, bVar9.f11621s.intValue()) : num6.intValue());
        b bVar10 = this.f11627b;
        Integer num7 = bVar.f11624v;
        bVar10.f11624v = Integer.valueOf(num7 == null ? typedArrayC0.getDimensionPixelOffset(11, bVar10.f11622t.intValue()) : num7.intValue());
        b bVar11 = this.f11627b;
        Integer num8 = bVar.w;
        bVar11.w = Integer.valueOf(num8 == null ? 0 : num8.intValue());
        b bVar12 = this.f11627b;
        Integer num9 = bVar.f11625x;
        bVar12.f11625x = Integer.valueOf(num9 != null ? num9.intValue() : 0);
        typedArrayC0.recycle();
        Locale locale = bVar.f11615m;
        if (locale == null) {
            this.f11627b.f11615m = Locale.getDefault(Locale.Category.FORMAT);
        } else {
            this.f11627b.f11615m = locale;
        }
        this.f11626a = bVar;
    }
}
