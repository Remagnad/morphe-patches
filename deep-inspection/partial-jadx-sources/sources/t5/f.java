package t5;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Typeface;
import android.os.Binder;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Property;
import android.util.Size;
import android.util.SizeF;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.widget.v4;
import com.android.systemui.flags.FlagManager;
import com.google.android.setupcompat.internal.TemplateLayout;
import com.google.android.setupdesign.GlifLayout;
import com.google.android.setupdesign.view.RichTextView;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderColorButton;
import com.sec.android.app.launcher.R;
import dagger.MembersInjector;
import hn.l;
import java.io.Serializable;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.regex.Pattern;
import kn.r;
import kn.v;
import kotlin.jvm.internal.a0;
import ln.p;
import q.m;

/* JADX INFO: loaded from: classes.dex */
public abstract class f implements MembersInjector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static Context f22763e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f22765i = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static Boolean f22766j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static Boolean f22767k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static Boolean f22768l;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Class[] f22764h = {Serializable.class, Parcelable.class, String.class, SparseArray.class, Binder.class, Size.class, SizeF.class};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final String[] f22769m = {"[\\uAC00-\\uAE4A]", "[\\uAE4C-\\uB091]", "", "[\\uB098-\\uB2E2]", "", "", "[\\uB2E4-\\uB52A]", "[\\uB530-\\uB775]", "[\\uB77C-\\uB9C1]", "", "", "", "", "", "", "", "[\\uB9C8-\\uBC11]", "[\\uBC14-\\uBE5B]", "[\\uBE60-\\uC0A5]", "", "[\\uC0AC-\\uC2F6]", "[\\uC2F8-\\uC53D]", "[\\uC544-\\uC78E]", "[\\uC790-\\uC9DA]", "[\\uC9DC-\\uCC27]", "[\\uCC28-\\uCE6D]", "[\\uCE74-\\uD0B9]", "[\\uD0C0-\\uD305]", "[\\uD30C-\\uD551]", "[\\uD558-\\uD79D]"};

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final r.d f22770n = new r.d(new long[0], new Object[0]);

    public static final void A() {
        gi.k.m(null, "arg0");
        throw null;
    }

    public static final void B(LinearLayout linearLayout, int i6) {
        gi.k.m(linearLayout, "view");
        ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams2 = linearLayout.getLayoutParams();
            gi.k.k(layoutParams2, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            ((RelativeLayout.LayoutParams) layoutParams2).setMarginEnd(i6);
        } else if (layoutParams instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = linearLayout.getLayoutParams();
            gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            ((LinearLayout.LayoutParams) layoutParams3).setMarginEnd(i6);
        }
    }

    public static final void C(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "view");
        ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams2 = viewGroup.getLayoutParams();
            gi.k.k(layoutParams2, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams");
            ((RelativeLayout.LayoutParams) layoutParams2).setMarginStart(i6);
        } else if (layoutParams instanceof LinearLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams3 = viewGroup.getLayoutParams();
            gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            ((LinearLayout.LayoutParams) layoutParams3).setMarginStart(i6);
        }
    }

    public static final void D(int i6, View view) {
        gi.k.m(view, "view");
        view.getLayoutParams().width = i6;
    }

    public static final p E(kn.b bVar, hn.g gVar) {
        gi.k.m(bVar, "$this$switchMode");
        gi.k.m(gVar, "desc");
        hn.k kVarE = gVar.e();
        if (kVarE instanceof hn.d) {
            return p.POLY_OBJ;
        }
        if (gi.k.d(kVarE, l.f13981b)) {
            return p.LIST;
        }
        if (!gi.k.d(kVarE, l.f13982c)) {
            return p.OBJ;
        }
        hn.g gVarH = gVar.h(0);
        hn.k kVarE2 = gVarH.e();
        if ((kVarE2 instanceof hn.f) || gi.k.d(kVarE2, hn.j.f13979a)) {
            return p.MAP;
        }
        if (bVar.f16571a.f17323d) {
            return p.LIST;
        }
        throw d(gVarH);
    }

    public static final void F(ln.f fVar, Number number) {
        gi.k.m(fVar, "$this$throwInvalidFloatingPointDecoded");
        gi.k.m(number, "result");
        fVar.c(fVar.f17331a, "Unexpected special floating-point value " + number + ". By default, non-finite floating point values are prohibited because they do not conform JSON specification. It is possible to deserialize them using 'JsonBuilder.allowSpecialFloatingPointValues = true'");
        throw null;
    }

    public static Pattern a(String str) {
        String string;
        if (str != null && !str.isEmpty()) {
            StringBuilder sb2 = new StringBuilder();
            int i6 = 0;
            while (i6 < str.length()) {
                int i10 = i6 + 1;
                char cCharAt = str.charAt(i6);
                if (!Character.isLetterOrDigit(cCharAt)) {
                    sb2.append("\\");
                }
                sb2.append(cCharAt);
                i6 = i10;
            }
            str = sb2.toString();
        }
        StringBuilder sb3 = new StringBuilder("(");
        if (TextUtils.isEmpty(str)) {
            string = "";
        } else {
            int length = str.length();
            StringBuilder sb4 = new StringBuilder();
            sb4.setLength(0);
            int i11 = 0;
            while (true) {
                int i12 = i11 + 1;
                int iCodePointAt = str.codePointAt(i11);
                if ((iCodePointAt >= 4352 && iCodePointAt <= 4370) || (iCodePointAt >= 12593 && iCodePointAt <= 12622) || (iCodePointAt >= 44032 && iCodePointAt <= 44032)) {
                    if (iCodePointAt >= 12593 && iCodePointAt <= 12622) {
                        sb4.append(f22769m[iCodePointAt - 12593]);
                    } else {
                        sb4.appendCodePoint(iCodePointAt);
                    }
                } else {
                    sb4.appendCodePoint(iCodePointAt);
                }
                if (i12 >= length) {
                    break;
                }
                i11 = i12;
            }
            string = sb4.toString();
        }
        sb3.append(string);
        sb3.append(")");
        return Pattern.compile(sb3.toString());
    }

    public static final ln.d b(Number number, String str, String str2) {
        gi.k.m(number, "value");
        gi.k.m(str, "key");
        gi.k.m(str2, "output");
        return e(-1, "Unexpected special floating-point value " + number + " with key " + str + ". By default, non-finite floating point values are prohibited because they do not conform JSON specification. It is possible to deserialize them using 'JsonBuilder.allowSpecialFloatingPointValues = true'\nCurrent output: " + y(-1, str2));
    }

    public static final ln.d c(Number number, String str) {
        gi.k.m(number, "value");
        return new ln.d("Unexpected special floating-point value " + number + ". By default, non-finite floating point values are prohibited because they do not conform JSON specification. It is possible to deserialize them using 'JsonBuilder.allowSpecialFloatingPointValues = true'\nCurrent output: " + y(-1, str), 1);
    }

    public static final ln.d d(hn.g gVar) {
        return new ln.d("Value of type '" + gVar.a() + "' can't be used in JSON as a key in the map. It should have either primitive or enum kind, but its kind is '" + gVar.e() + "'.\nUse 'allowStructuredMapKeys = true' in 'Json {}' builder to convert such maps to [key1, value1, key2, value2,...] arrays.", 1);
    }

    public static final ln.d e(int i6, String str) {
        gi.k.m(str, "message");
        if (i6 >= 0) {
            str = "Unexpected JSON token at offset " + i6 + ": " + str;
        }
        return new ln.d(str, 0);
    }

    public static final ln.d f(String str, int i6, String str2) {
        gi.k.m(str, "message");
        gi.k.m(str2, "input");
        return e(i6, str + "\nJSON input: " + y(i6, str2));
    }

    public static void g(TextView textView, v4 v4Var) {
        Typeface typefaceCreate;
        Typeface typefaceCreate2;
        boolean zH;
        int iC;
        View viewFindViewById;
        int iC2;
        Context context = textView.getContext();
        if (((h7.a) v4Var.f1338c) != null && h7.c.a(context).m((h7.a) v4Var.f1338c) && (iC2 = h7.c.a(context).c(context, (h7.a) v4Var.f1338c)) != 0) {
            textView.setTextColor(iC2);
        }
        if (((h7.a) v4Var.f1339d) != null && h7.c.a(context).m((h7.a) v4Var.f1339d)) {
            Context context2 = textView.getContext();
            try {
                Activity activityG = e7.e.g(context2);
                TemplateLayout templateLayout = null;
                if (activityG != null && (viewFindViewById = activityG.findViewById(R.id.suc_layout_status)) != null) {
                    templateLayout = (TemplateLayout) viewFindViewById.getParent();
                }
                if (templateLayout instanceof GlifLayout) {
                    zH = ((GlifLayout) templateLayout).h();
                } else {
                    TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(new int[]{R.attr.sucFullDynamicColor});
                    boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(0);
                    typedArrayObtainStyledAttributes.recycle();
                    zH = zHasValue;
                }
            } catch (ClassCastException | IllegalArgumentException unused) {
            }
            if (!zH && (iC = h7.c.a(context).c(context, (h7.a) v4Var.f1339d)) != 0) {
                textView.setLinkTextColor(iC);
            }
        }
        if (((h7.a) v4Var.f1340e) != null && h7.c.a(context).m((h7.a) v4Var.f1340e)) {
            float fE = h7.c.a(context).e(context, (h7.a) v4Var.f1340e, 0.0f);
            if (fE > 0.0f) {
                textView.setTextSize(0, fE);
            }
        }
        if (((h7.a) v4Var.f1341f) != null && h7.c.a(context).m((h7.a) v4Var.f1341f) && (typefaceCreate2 = Typeface.create(h7.c.a(context).j(context, (h7.a) v4Var.f1341f), 0)) != null) {
            textView.setTypeface(typefaceCreate2);
        }
        if ((textView instanceof RichTextView) && ((h7.a) v4Var.f1342g) != null && h7.c.a(context).m((h7.a) v4Var.f1342g) && (typefaceCreate = Typeface.create(h7.c.a(context).j(context, (h7.a) v4Var.f1342g), 0)) != null) {
            ((RichTextView) textView).setSpanTypeface(typefaceCreate);
        }
        h(textView, v4Var);
        textView.setGravity(v4Var.f1337b);
    }

    public static void h(TextView textView, v4 v4Var) {
        if (((h7.a) v4Var.f1343h) == null && ((h7.a) v4Var.f1344i) == null) {
            return;
        }
        Context context = textView.getContext();
        ViewGroup.LayoutParams layoutParams = textView.getLayoutParams();
        if (layoutParams instanceof LinearLayout.LayoutParams) {
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
            layoutParams2.setMargins(layoutParams2.leftMargin, (((h7.a) v4Var.f1343h) == null || !h7.c.a(context).m((h7.a) v4Var.f1343h)) ? layoutParams2.topMargin : (int) h7.c.a(context).e(context, (h7.a) v4Var.f1343h, 0.0f), layoutParams2.rightMargin, (((h7.a) v4Var.f1344i) == null || !h7.c.a(context).m((h7.a) v4Var.f1344i)) ? layoutParams2.bottomMargin : (int) h7.c.a(context).e(context, (h7.a) v4Var.f1344i, 0.0f));
            textView.setLayoutParams(layoutParams);
        }
    }

    public static final boolean i(Object obj) {
        if (!(obj instanceof t.h)) {
            Class[] clsArr = f22764h;
            int i6 = 0;
            while (i6 < 7) {
                Class cls = clsArr[i6];
                i6++;
                if (cls.isInstance(obj)) {
                    return true;
                }
            }
            return false;
        }
        q.j jVar = (q.j) ((t.h) obj);
        q.k kVar = jVar.f20447e;
        int i10 = q.l.f20449a;
        if (kVar != q.f.f20444a && kVar != m.f20450a && kVar != q.h.f20445a) {
            return false;
        }
        Object objA = jVar.a();
        if (objA == null) {
            return true;
        }
        return i(objA);
    }

    public static final Object j(kn.h hVar, gn.a aVar) {
        String str;
        gi.k.m(hVar, "$this$decodeSerializableValuePolymorphic");
        gi.k.m(aVar, "deserializer");
        if (!(aVar instanceof jn.b) || hVar.w().f16571a.f17327h) {
            return aVar.deserialize(hVar);
        }
        kn.j jVarJ = hVar.j();
        hn.g descriptor = aVar.getDescriptor();
        if (!(jVarJ instanceof r)) {
            throw e(-1, "Expected " + a0.a(r.class) + " as the serialized body of " + descriptor.a() + ", but had " + a0.a(jVarJ.getClass()));
        }
        r rVar = (r) jVarJ;
        String str2 = hVar.w().f16571a.f17328i;
        kn.j jVar = (kn.j) rVar.get(str2);
        String strS = null;
        if (jVar != null) {
            v vVar = (v) (jVar instanceof v ? jVar : null);
            if (vVar == null) {
                throw new IllegalArgumentException("Element " + a0.a(jVar.getClass()) + " is not a JsonPrimitive");
            }
            strS = vVar.s();
        }
        gn.a aVarA = ((jn.b) aVar).a(hVar, strS);
        if (aVarA != null) {
            kn.b bVarW = hVar.w();
            gi.k.m(bVarW, "$this$readPolymorphicJson");
            gi.k.m(str2, "discriminator");
            return j(new ln.g(bVarW, rVar, str2, aVarA.getDescriptor()), aVarA);
        }
        if (strS == null) {
            str = "missing class discriminator ('null')";
        } else {
            str = "class discriminator '" + strS + '\'';
        }
        throw f(android.support.v4.media.e.q("Polymorphic serializer was not found for ", str), -1, rVar.toString());
    }

    public static View k(int i6, View view) {
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View viewFindViewById = viewGroup.getChildAt(i10).findViewById(i6);
            if (viewFindViewById != null) {
                return viewFindViewById;
            }
        }
        return null;
    }

    public static final ComponentName l(ActivityInfo activityInfo) {
        return new ComponentName(activityInfo.packageName, activityInfo.name);
    }

    public static final int m(String str, hn.g gVar) {
        gi.k.m(gVar, "$this$getElementIndexOrThrow");
        gi.k.m(str, FlagManager.EXTRA_NAME);
        int iD = gVar.d(str);
        if (iD != -3) {
            return iD;
        }
        throw new gn.g(gVar.a() + " does not contain element with name '" + str + '\'');
    }

    public static float n(Paint paint) {
        Method methodT = k9.c.T(Paint.class, "getHCTStrokeWidth", new Class[0]);
        if (methodT == null) {
            return 0.0f;
        }
        Object objM0 = k9.c.m0(paint, methodT, new Object[0]);
        if (objM0 instanceof Float) {
            return ((Float) objM0).floatValue();
        }
        return 0.0f;
    }

    public static float o(String[] strArr, int i6) {
        float f10 = Float.parseFloat(strArr[i6]);
        if (f10 >= 0.0f && f10 <= 1.0f) {
            return f10;
        }
        throw new IllegalArgumentException("Motion easing control point value must be between 0 and 1; instead got: " + f10);
    }

    public static AnimatorSet p(ImageView imageView, OpenFolderColorButton openFolderColorButton, boolean z2, float f10) {
        AnimatorSet animatorSet = new AnimatorSet();
        float f11 = z2 ? 1.0f : 0.3f;
        animatorSet.play(ObjectAnimator.ofFloat(imageView, (Property<ImageView, Float>) View.SCALE_X, f11));
        animatorSet.play(ObjectAnimator.ofFloat(imageView, (Property<ImageView, Float>) View.SCALE_Y, f11));
        animatorSet.play(ObjectAnimator.ofFloat(openFolderColorButton, (Property<OpenFolderColorButton, Float>) View.SCALE_X, f11));
        animatorSet.play(ObjectAnimator.ofFloat(openFolderColorButton, (Property<OpenFolderColorButton, Float>) View.SCALE_Y, f11));
        animatorSet.setInterpolator(gb.a.f12110c);
        animatorSet.setDuration(200L);
        AnimatorSet animatorSet2 = new AnimatorSet();
        float f12 = z2 ? 1.0f : 0.0f;
        animatorSet2.play(ObjectAnimator.ofFloat(imageView, (Property<ImageView, Float>) View.ALPHA, f10));
        animatorSet2.play(ObjectAnimator.ofFloat(openFolderColorButton, (Property<OpenFolderColorButton, Float>) View.ALPHA, f12));
        animatorSet2.setInterpolator(gb.a.f12108a);
        animatorSet2.setDuration(150L);
        AnimatorSet animatorSet3 = new AnimatorSet();
        animatorSet3.playTogether(animatorSet, animatorSet2);
        if (z2) {
            animatorSet3.setStartDelay(300L);
        }
        return animatorSet3;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x001d  */
    /* JADX WARN: Code duplicated, block: B:16:0x0020 A[Catch: Exception -> 0x0059, TryCatch #1 {Exception -> 0x0059, blocks: (B:6:0x0007, B:16:0x0020, B:18:0x0039, B:19:0x0054, B:13:0x001a, B:10:0x0010), top: B:26:0x0007, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:18:0x0039 A[Catch: Exception -> 0x0059, LOOP:0: B:17:0x0037->B:18:0x0039, LOOP_END, TryCatch #1 {Exception -> 0x0059, blocks: (B:6:0x0007, B:16:0x0020, B:18:0x0039, B:19:0x0054, B:13:0x001a, B:10:0x0010), top: B:26:0x0007, inners: #0 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:16:0x0020, please report this as an issue */
    public static String q(Context context, String str) {
        Signature signature;
        StringBuffer stringBuffer;
        if (context == null || str == null) {
            signature = null;
            if (signature != null) {
                byte[] byteArray = signature.toByteArray();
                MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
                messageDigest.update(byteArray);
                byte[] bArrDigest = messageDigest.digest();
                stringBuffer = new StringBuffer();
                for (byte b3 : bArrDigest) {
                    stringBuffer.append(Integer.toString((b3 & 255) + 256, 16).substring(1).toUpperCase());
                }
                return stringBuffer.toString();
            }
        } else {
            try {
                PackageManager packageManager = context.getPackageManager();
                if (packageManager == null) {
                    signature = null;
                    if (signature != null) {
                        byte[] byteArray2 = signature.toByteArray();
                        MessageDigest messageDigest2 = MessageDigest.getInstance("SHA-256");
                        messageDigest2.update(byteArray2);
                        byte[] bArrDigest2 = messageDigest2.digest();
                        stringBuffer = new StringBuffer();
                        while (i < r2) {
                            stringBuffer.append(Integer.toString((b3 & 255) + 256, 16).substring(1).toUpperCase());
                        }
                        return stringBuffer.toString();
                    }
                } else {
                    try {
                        signature = packageManager.getPackageInfo(str, 64).signatures[0];
                    } catch (Exception e3) {
                        e3.printStackTrace();
                        signature = null;
                    }
                    if (signature != null) {
                        byte[] byteArray3 = signature.toByteArray();
                        MessageDigest messageDigest3 = MessageDigest.getInstance("SHA-256");
                        messageDigest3.update(byteArray3);
                        byte[] bArrDigest3 = messageDigest3.digest();
                        stringBuffer = new StringBuffer();
                        while (i < r2) {
                            stringBuffer.append(Integer.toString((b3 & 255) + 256, 16).substring(1).toUpperCase());
                        }
                        return stringBuffer.toString();
                    }
                }
            } catch (Exception e10) {
                e10.printStackTrace();
            }
        }
        return null;
    }

    public static final Bitmap t(Bitmap bitmap) {
        gi.k.m(bitmap, "<this>");
        Bitmap.Config config = bitmap.getConfig();
        Bitmap.Config config2 = Bitmap.Config.ARGB_8888;
        if (config == config2) {
            return bitmap;
        }
        Bitmap bitmapCopy = bitmap.copy(config2, false);
        gi.k.l(bitmapCopy, "{\n        copy(Bitmap.Co…g.ARGB_8888, false)\n    }");
        return bitmapCopy;
    }

    public static final int u(hn.g gVar, hn.g[] gVarArr) {
        gi.k.m(gVar, "$this$hashCodeImpl");
        gi.k.m(gVarArr, "typeParams");
        int iHashCode = (gVar.a().hashCode() * 31) + Arrays.hashCode(gVarArr);
        nm.i iVar = new nm.i(3, gVar);
        Iterator it = iVar.iterator();
        int iHashCode2 = 1;
        int i6 = 1;
        while (true) {
            int iHashCode3 = 0;
            if (!it.hasNext()) {
                break;
            }
            int i10 = i6 * 31;
            String strA = ((hn.g) it.next()).a();
            if (strA != null) {
                iHashCode3 = strA.hashCode();
            }
            i6 = i10 + iHashCode3;
        }
        Iterator it2 = iVar.iterator();
        while (it2.hasNext()) {
            int i11 = iHashCode2 * 31;
            hn.k kVarE = ((hn.g) it2.next()).e();
            iHashCode2 = i11 + (kVarE != null ? kVarE.hashCode() : 0);
        }
        return (((iHashCode * 31) + i6) * 31) + iHashCode2;
    }

    public static boolean v(int i6, Point point) {
        return point.x == i6 && point.y == 4;
    }

    public static boolean w(String str, String str2) {
        return str.startsWith(str2.concat("(")) && str.endsWith(")");
    }

    public static Typeface x(Configuration configuration, Typeface typeface) {
        int i6 = configuration.fontWeightAdjustment;
        if (i6 == Integer.MAX_VALUE || i6 == 0 || typeface == null) {
            return null;
        }
        return Typeface.create(typeface, k9.c.k(typeface.getWeight() + configuration.fontWeightAdjustment, 1, 1000), typeface.isItalic());
    }

    public static final String y(int i6, String str) {
        if (str.length() < 200) {
            return str;
        }
        if (i6 == -1) {
            int length = str.length() - 60;
            if (length <= 0) {
                return str;
            }
            String strSubstring = str.substring(length);
            gi.k.l(strSubstring, "(this as java.lang.String).substring(startIndex)");
            return ".....".concat(strSubstring);
        }
        int i10 = i6 - 30;
        int i11 = i6 + 30;
        String str2 = i10 <= 0 ? "" : ".....";
        String str3 = i11 >= str.length() ? "" : ".....";
        StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(str2);
        if (i10 < 0) {
            i10 = 0;
        }
        int length2 = str.length();
        if (i11 > length2) {
            i11 = length2;
        }
        String strSubstring2 = str.substring(i10, i11);
        gi.k.l(strSubstring2, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        sbO.append(strSubstring2);
        sbO.append(str3);
        return sbO.toString();
    }

    public static void z(ArrayList arrayList) {
        gi.k.m(arrayList, "<this>");
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            View view = ((cd.e) it.next()).f4533b;
            if (view != null) {
                arrayList2.add(view);
            }
        }
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            ViewExtensionKt.removeFromParent((View) it2.next());
        }
    }
}
