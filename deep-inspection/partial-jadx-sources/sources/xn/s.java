package xn;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.content.pm.ResolveInfo;
import android.content.pm.Signature;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.BadParcelableException;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import android.util.Size;
import android.util.SizeF;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import android.widget.FrameLayout;
import com.android.systemui.shared.system.QuickStepContract;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.textfield.TextInputLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.sec.android.app.launcher.R;
import dagger.MembersInjector;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.Serializable;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.WeakHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.function.Supplier;
import java.util.stream.Collectors;
import kotlin.coroutines.Continuation;
import q7.d0;
import y0.j0;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s implements MembersInjector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static r f25808e = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static long f25809h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String[] f25810i = {ParserConstants.ATTR_PACKAGE_NAME, "user", ExternalMethodEvent.COMPONENT_NAME};

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static String f25811j = "";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static com.google.gson.internal.d f25812k;

    public static void A(List list) {
        Iterator it = list.iterator();
        if (it.hasNext()) {
            android.support.v4.media.e.w(it.next());
            throw null;
        }
    }

    public static String B() {
        return F(ComponentConstants.SAMSUNG_APPS);
    }

    public static String C() {
        return F(ComponentConstants.PLAY_STORE);
    }

    public static String D() {
        return F("Y29tLmlsb2VuLm1lbG9u");
    }

    public static String E() {
        return F("Y29tLm5ldGZsaXgubWVkaWFjbGllbnQ=");
    }

    public static String F(String str) {
        byte[] bArrDecode = Base64.decode(str, 0);
        gi.k.l(bArrDecode, "decode(encoded, Base64.DEFAULT)");
        return new String(bArrDecode, dn.a.f9100a);
    }

    public static Intent G(Activity activity) {
        Intent intentA = n0.o.a(activity);
        if (intentA != null) {
            return intentA;
        }
        try {
            String strI = I(activity, activity.getComponentName());
            if (strI == null) {
                return null;
            }
            ComponentName componentName = new ComponentName(activity, strI);
            try {
                return I(activity, componentName) == null ? Intent.makeMainActivity(componentName) : new Intent().setComponent(componentName);
            } catch (PackageManager.NameNotFoundException unused) {
                Log.e("NavUtils", "getParentActivityIntent: bad parentActivityName '" + strI + "' in manifest");
                return null;
            }
        } catch (PackageManager.NameNotFoundException e3) {
            throw new IllegalArgumentException(e3);
        }
    }

    public static Intent H(Context context, ComponentName componentName) throws PackageManager.NameNotFoundException {
        String strI = I(context, componentName);
        if (strI == null) {
            return null;
        }
        ComponentName componentName2 = new ComponentName(componentName.getPackageName(), strI);
        return I(context, componentName2) == null ? Intent.makeMainActivity(componentName2) : new Intent().setComponent(componentName2);
    }

    public static String I(Context context, ComponentName componentName) throws PackageManager.NameNotFoundException {
        String string;
        ActivityInfo activityInfo = context.getPackageManager().getActivityInfo(componentName, 269222528);
        String str = activityInfo.parentActivityName;
        if (str != null) {
            return str;
        }
        Bundle bundle = activityInfo.metaData;
        if (bundle == null || (string = bundle.getString("android.support.PARENT_ACTIVITY")) == null) {
            return null;
        }
        if (string.charAt(0) != '.') {
            return string;
        }
        return context.getPackageName() + string;
    }

    public static String J() {
        return F("Y29tLnNwb3RpZnkubXVzaWM=");
    }

    public static CopyOnWriteArrayList K(String str, List list) {
        Object objCollect = list.stream().filter(new bf.c(3, new f3.a(str, 2))).collect(Collectors.toCollection(new Supplier() { // from class: pi.d
            @Override // java.util.function.Supplier
            public final Object get() {
                return new CopyOnWriteArrayList();
            }
        }));
        gi.k.l(objCollect, "word: String,\n        it…CopyOnWriteArrayList() })");
        return (CopyOnWriteArrayList) objCollect;
    }

    public static String L() {
        return F("Y29tLmdvb2dsZS5hbmRyb2lkLnlvdXR1YmU=");
    }

    public static void M(String str) {
        com.google.gson.internal.d dVar = f25812k;
        if (dVar == null) {
            Log.i("DIAGMON_SDK", str);
            return;
        }
        try {
            dVar.a(f25811j);
            Log.i("DIAGMON_SDK" + dVar.f5715e, str);
        } catch (Exception e3) {
            Log.e("DIAGMON_SDK", e3.getMessage());
        }
    }

    public static void N(Context context, String str) {
        try {
            if (f25812k != null || context == null || TextUtils.isEmpty(str)) {
                return;
            }
            f25811j = str;
            f25812k = new com.google.gson.internal.d();
        } catch (Exception e3) {
            Log.e("DIAGMON_SDK", e3.getMessage());
        }
    }

    public static int O(InputMethodManager inputMethodManager) {
        Method methodT = k9.c.T(InputMethodManager.class, "isAccessoryKeyboardState", new Class[0]);
        if (methodT != null) {
            Object objM0 = k9.c.m0(inputMethodManager, methodT, new Object[0]);
            if (objM0 instanceof Integer) {
                return ((Integer) objM0).intValue();
            }
        }
        return 0;
    }

    public static pi.f P(Cursor cursor) {
        pi.f fVar = new pi.f();
        String[] strArr = f25810i;
        String string = cursor.getString(cursor.getColumnIndex(strArr[0]));
        gi.k.l(string, "c.getString(c.getColumnI…ION_PROVIDER_COLUMNS[0]))");
        fVar.f20383a = string;
        String string2 = cursor.getString(cursor.getColumnIndex(strArr[1]));
        gi.k.l(string2, "c.getString(c.getColumnI…ION_PROVIDER_COLUMNS[1]))");
        fVar.f20384b = string2;
        String string3 = cursor.getString(cursor.getColumnIndex(strArr[2]));
        gi.k.l(string3, "c.getString(c.getColumnI…ION_PROVIDER_COLUMNS[2]))");
        fVar.f20385c = string3;
        return fVar;
    }

    public static MappedByteBuffer Q(Context context, Uri uri) {
        try {
            ParcelFileDescriptor parcelFileDescriptorA = r0.i.a(context.getContentResolver(), uri, "r", null);
            if (parcelFileDescriptorA == null) {
                if (parcelFileDescriptorA != null) {
                    parcelFileDescriptorA.close();
                }
                return null;
            }
            try {
                FileInputStream fileInputStream = new FileInputStream(parcelFileDescriptorA.getFileDescriptor());
                try {
                    FileChannel channel = fileInputStream.getChannel();
                    MappedByteBuffer map = channel.map(FileChannel.MapMode.READ_ONLY, 0L, channel.size());
                    fileInputStream.close();
                    parcelFileDescriptorA.close();
                    return map;
                } catch (Throwable th2) {
                    try {
                        fileInputStream.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            } catch (Throwable th4) {
                try {
                    parcelFileDescriptorA.close();
                } catch (Throwable th5) {
                    th4.addSuppressed(th5);
                }
                throw th4;
            }
        } catch (IOException unused) {
            return null;
        }
    }

    public static final Drawable R(Drawable drawable) {
        Drawable.ConstantState constantState;
        Drawable drawableNewDrawable;
        if (drawable == null || (constantState = drawable.getConstantState()) == null || (drawableNewDrawable = constantState.newDrawable()) == null) {
            return null;
        }
        return drawableNewDrawable.mutate();
    }

    public static void S(View view, EditorInfo editorInfo, InputConnection inputConnection) {
        if (inputConnection == null || editorInfo.hintText != null) {
            return;
        }
        for (ViewParent parent = view.getParent(); parent instanceof View; parent = parent.getParent()) {
        }
    }

    public static ArrayList V(Context context, String str) {
        Uri uriBuild = Uri.parse("content://com.samsung.android.app.galaxyfinder.applications/search/" + Uri.encode(str)).buildUpon().appendQueryParameter("include_hidden_app", ParserConstants.VALUE_TRUE).build();
        gi.k.l(uriBuild, "parse(APPLICATION_PROVID…den_app\", \"true\").build()");
        ArrayList arrayList = new ArrayList();
        try {
            Cursor cursorQuery = context.getContentResolver().query(uriBuild, null, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.getCount() > 0) {
                        while (cursorQuery.moveToNext()) {
                            arrayList.add(P(cursorQuery));
                        }
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(cursorQuery, th2);
                        throw th3;
                    }
                }
            }
            k9.c.l(cursorQuery, null);
            return arrayList;
        } catch (Exception unused) {
            throw new pi.e();
        }
    }

    public static k1.b W(MappedByteBuffer mappedByteBuffer) throws IOException {
        long j10;
        ByteBuffer byteBufferDuplicate = mappedByteBuffer.duplicate();
        j4.c cVar = new j4.c(byteBufferDuplicate);
        cVar.l(4);
        int i6 = ((ByteBuffer) cVar.f14778h).getShort() & 65535;
        if (i6 > 100) {
            throw new IOException("Cannot read metadata.");
        }
        cVar.l(6);
        int i10 = 0;
        while (true) {
            if (i10 >= i6) {
                j10 = -1;
                break;
            }
            int i11 = ((ByteBuffer) cVar.f14778h).getInt();
            cVar.l(4);
            j10 = cVar.j();
            cVar.l(4);
            if (1835365473 == i11) {
                break;
            }
            i10++;
        }
        if (j10 != -1) {
            cVar.l((int) (j10 - ((long) ((ByteBuffer) cVar.f14778h).position())));
            cVar.l(12);
            long j11 = cVar.j();
            for (int i12 = 0; i12 < j11; i12++) {
                int i13 = ((ByteBuffer) cVar.f14778h).getInt();
                long j12 = cVar.j();
                cVar.j();
                if (1164798569 == i13 || 1701669481 == i13) {
                    byteBufferDuplicate.position((int) (j12 + j10));
                    k1.b bVar = new k1.b();
                    byteBufferDuplicate.order(ByteOrder.LITTLE_ENDIAN);
                    bVar.b(byteBufferDuplicate.position() + byteBufferDuplicate.getInt(byteBufferDuplicate.position()), byteBufferDuplicate);
                    return bVar;
                }
            }
        }
        throw new IOException("Cannot read metadata.");
    }

    public static void X(r rVar) {
        if (rVar.f25806f != null || rVar.f25807g != null) {
            throw new IllegalArgumentException();
        }
        if (rVar.f25804d) {
            return;
        }
        synchronized (s.class) {
            long j10 = f25809h + QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
            if (j10 > QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE) {
                return;
            }
            f25809h = j10;
            rVar.f25806f = f25808e;
            rVar.f25803c = 0;
            rVar.f25802b = 0;
            f25808e = rVar;
        }
    }

    public static void Y(TextInputLayout textInputLayout, CheckableImageButton checkableImageButton, ColorStateList colorStateList) {
        Drawable drawable = checkableImageButton.getDrawable();
        if (checkableImageButton.getDrawable() == null || colorStateList == null || !colorStateList.isStateful()) {
            return;
        }
        int[] drawableState = textInputLayout.getDrawableState();
        int[] drawableState2 = checkableImageButton.getDrawableState();
        int length = drawableState.length;
        int[] iArrCopyOf = Arrays.copyOf(drawableState, drawableState.length + drawableState2.length);
        System.arraycopy(drawableState2, 0, iArrCopyOf, length, drawableState2.length);
        int colorForState = colorStateList.getColorForState(iArrCopyOf, colorStateList.getDefaultColor());
        Drawable drawableMutate = drawable.mutate();
        s0.b.h(drawableMutate, ColorStateList.valueOf(colorForState));
        checkableImageButton.setImageDrawable(drawableMutate);
    }

    public static m0.a a(ValueAnimator valueAnimator, um.c cVar, um.c cVar2, int i6) {
        if ((i6 & 1) != 0) {
            cVar = t.f.f22674h;
        }
        if ((i6 & 2) != 0) {
            cVar2 = t.f.f22675i;
        }
        gi.k.m(cVar, "onResume");
        gi.k.m(cVar2, "onPause");
        m0.a aVar = new m0.a(cVar2, cVar);
        m0.b.a(valueAnimator, aVar);
        return aVar;
    }

    public static TypedValue a0(Context context, int i6) {
        TypedValue typedValue = new TypedValue();
        if (context.getTheme().resolveAttribute(i6, typedValue, true)) {
            return typedValue;
        }
        return null;
    }

    public static void b(TextInputLayout textInputLayout, CheckableImageButton checkableImageButton, ColorStateList colorStateList, PorterDuff.Mode mode) {
        Drawable drawable = checkableImageButton.getDrawable();
        if (drawable != null) {
            drawable = drawable.mutate();
            if (colorStateList == null || !colorStateList.isStateful()) {
                s0.b.h(drawable, colorStateList);
            } else {
                int[] drawableState = textInputLayout.getDrawableState();
                int[] drawableState2 = checkableImageButton.getDrawableState();
                int length = drawableState.length;
                int[] iArrCopyOf = Arrays.copyOf(drawableState, drawableState.length + drawableState2.length);
                System.arraycopy(drawableState2, 0, iArrCopyOf, length, drawableState2.length);
                s0.b.h(drawable, ColorStateList.valueOf(colorStateList.getColorForState(iArrCopyOf, colorStateList.getDefaultColor())));
            }
            if (mode != null) {
                s0.b.i(drawable, mode);
            }
        }
        if (checkableImageButton.getDrawable() != drawable) {
            checkableImageButton.setImageDrawable(drawable);
        }
    }

    public static boolean b0(Context context, int i6, boolean z2) {
        TypedValue typedValueA0 = a0(context, i6);
        if (typedValueA0 == null || typedValueA0.type != 18) {
            return z2;
        }
        return typedValueA0.data != 0;
    }

    public static String c(int i6, int i10, String str) {
        if (i6 < 0) {
            return k9.a.d0("%s (%s) must not be negative", str, Integer.valueOf(i6));
        }
        if (i10 >= 0) {
            return k9.a.d0("%s (%s) must not be greater than size (%s)", str, Integer.valueOf(i6), Integer.valueOf(i10));
        }
        throw new IllegalArgumentException(android.support.v4.media.e.l("negative size: ", i10));
    }

    public static TypedValue c0(Context context, int i6, String str) {
        TypedValue typedValueA0 = a0(context, i6);
        if (typedValueA0 != null) {
            return typedValueA0;
        }
        throw new IllegalArgumentException(String.format("%1$s requires a value for the %2$s attribute to be set in your app theme. You can either set the attribute in your theme or update your theme to inherit from Theme.MaterialComponents (or a descendant).", str, context.getResources().getResourceName(i6)));
    }

    public static final Bundle d(mm.f... fVarArr) {
        Bundle bundle = new Bundle(fVarArr.length);
        for (mm.f fVar : fVarArr) {
            String str = (String) fVar.f17966e;
            Object obj = fVar.f17967h;
            if (obj == null) {
                bundle.putString(str, null);
            } else if (obj instanceof Boolean) {
                bundle.putBoolean(str, ((Boolean) obj).booleanValue());
            } else if (obj instanceof Byte) {
                bundle.putByte(str, ((Number) obj).byteValue());
            } else if (obj instanceof Character) {
                bundle.putChar(str, ((Character) obj).charValue());
            } else if (obj instanceof Double) {
                bundle.putDouble(str, ((Number) obj).doubleValue());
            } else if (obj instanceof Float) {
                bundle.putFloat(str, ((Number) obj).floatValue());
            } else if (obj instanceof Integer) {
                bundle.putInt(str, ((Number) obj).intValue());
            } else if (obj instanceof Long) {
                bundle.putLong(str, ((Number) obj).longValue());
            } else if (obj instanceof Short) {
                bundle.putShort(str, ((Number) obj).shortValue());
            } else if (obj instanceof Bundle) {
                bundle.putBundle(str, (Bundle) obj);
            } else if (obj instanceof CharSequence) {
                bundle.putCharSequence(str, (CharSequence) obj);
            } else if (obj instanceof Parcelable) {
                bundle.putParcelable(str, (Parcelable) obj);
            } else if (obj instanceof boolean[]) {
                bundle.putBooleanArray(str, (boolean[]) obj);
            } else if (obj instanceof byte[]) {
                bundle.putByteArray(str, (byte[]) obj);
            } else if (obj instanceof char[]) {
                bundle.putCharArray(str, (char[]) obj);
            } else if (obj instanceof double[]) {
                bundle.putDoubleArray(str, (double[]) obj);
            } else if (obj instanceof float[]) {
                bundle.putFloatArray(str, (float[]) obj);
            } else if (obj instanceof int[]) {
                bundle.putIntArray(str, (int[]) obj);
            } else if (obj instanceof long[]) {
                bundle.putLongArray(str, (long[]) obj);
            } else if (obj instanceof short[]) {
                bundle.putShortArray(str, (short[]) obj);
            } else if (obj instanceof Object[]) {
                Class<?> componentType = obj.getClass().getComponentType();
                gi.k.j(componentType);
                if (Parcelable.class.isAssignableFrom(componentType)) {
                    bundle.putParcelableArray(str, (Parcelable[]) obj);
                } else if (String.class.isAssignableFrom(componentType)) {
                    bundle.putStringArray(str, (String[]) obj);
                } else if (CharSequence.class.isAssignableFrom(componentType)) {
                    bundle.putCharSequenceArray(str, (CharSequence[]) obj);
                } else {
                    if (!Serializable.class.isAssignableFrom(componentType)) {
                        throw new IllegalArgumentException("Illegal value array type " + componentType.getCanonicalName() + " for key \"" + str + '\"');
                    }
                    bundle.putSerializable(str, (Serializable) obj);
                }
            } else if (obj instanceof Serializable) {
                bundle.putSerializable(str, (Serializable) obj);
            } else if (obj instanceof IBinder) {
                u0.a.a(bundle, str, (IBinder) obj);
            } else if (obj instanceof Size) {
                u0.b.a(bundle, str, (Size) obj);
            } else {
                if (!(obj instanceof SizeF)) {
                    throw new IllegalArgumentException("Illegal value type " + obj.getClass().getCanonicalName() + " for key \"" + str + '\"');
                }
                u0.b.b(bundle, str, (SizeF) obj);
            }
        }
        return bundle;
    }

    public static void d0(CheckableImageButton checkableImageButton, View.OnLongClickListener onLongClickListener) {
        WeakHashMap weakHashMap = y0.f25901a;
        boolean zA = j0.a(checkableImageButton);
        boolean z2 = onLongClickListener != null;
        boolean z3 = zA || z2;
        checkableImageButton.setFocusable(z3);
        checkableImageButton.setClickable(zA);
        checkableImageButton.setPressable(zA);
        checkableImageButton.setLongClickable(z2);
        k0.s(checkableImageButton, z3 ? 1 : 2);
    }

    public static void e(String str, boolean z2) {
        if (!z2) {
            throw new IllegalArgumentException(str);
        }
    }

    public static final void e0(View view, int i6) {
        gi.k.m(view, "view");
        if (view.getLayoutParams() instanceof FrameLayout.LayoutParams) {
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            ((FrameLayout.LayoutParams) layoutParams).bottomMargin = i6;
        }
    }

    public static void f(boolean z2) {
        if (!z2) {
            throw new IllegalArgumentException();
        }
    }

    public static final void f0(View view, Integer num) {
        int dimensionPixelSize;
        gi.k.m(view, "view");
        if (num != null) {
            num.intValue();
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            int iIntValue = num.intValue();
            if (iIntValue == 2) {
                dimensionPixelSize = view.getResources().getDimensionPixelSize(R.dimen.result_view_one_item_header_footer_height);
            } else if (iIntValue == 3) {
                dimensionPixelSize = view.getResources().getDimensionPixelSize(R.dimen.result_view_two_item_footer_height);
            } else if (iIntValue == 4) {
                dimensionPixelSize = view.getResources().getDimensionPixelSize(R.dimen.result_view_apps_padding);
            } else {
                dimensionPixelSize = iIntValue == 5 ? view.getResources().getDimensionPixelSize(R.dimen.result_view_with_content_footer_height) : view.getResources().getDimensionPixelSize(R.dimen.result_view_basic_header_footer_height);
            }
            layoutParams.height = dimensionPixelSize;
            view.setLayoutParams(layoutParams);
        }
    }

    public static void g(int i6, int i10) {
        String strD0;
        if (i6 < 0 || i6 >= i10) {
            if (i6 < 0) {
                strD0 = k9.a.d0("%s (%s) must not be negative", "index", Integer.valueOf(i6));
            } else {
                if (i10 < 0) {
                    throw new IllegalArgumentException(android.support.v4.media.e.l("negative size: ", i10));
                }
                strD0 = k9.a.d0("%s (%s) must be less than size (%s)", "index", Integer.valueOf(i6), Integer.valueOf(i10));
            }
            throw new IndexOutOfBoundsException(strD0);
        }
    }

    public static r g0() {
        synchronized (s.class) {
            r rVar = f25808e;
            if (rVar == null) {
                return new r();
            }
            f25808e = rVar.f25806f;
            rVar.f25806f = null;
            f25809h -= QuickStepContract.SYSUI_STATE_ASSIST_GESTURE_CONSTRAINED;
            return rVar;
        }
    }

    public static void h(Object obj, Object obj2) {
        if (obj == null) {
            throw new NullPointerException(String.valueOf(obj2));
        }
    }

    public static String h0(String str) {
        int length = str.length();
        int i6 = 0;
        while (i6 < length) {
            char cCharAt = str.charAt(i6);
            if (cCharAt >= 'A' && cCharAt <= 'Z') {
                char[] charArray = str.toCharArray();
                while (i6 < length) {
                    char c3 = charArray[i6];
                    if (c3 >= 'A' && c3 <= 'Z') {
                        charArray[i6] = (char) (c3 ^ ' ');
                    }
                    i6++;
                }
                return String.valueOf(charArray);
            }
            i6++;
        }
        return str;
    }

    public static void i(int i6, int i10) {
        if (i6 < 0 || i6 > i10) {
            throw new IndexOutOfBoundsException(c(i6, i10, "index"));
        }
    }

    public static Bundle i0(Bundle bundle) {
        if (bundle == null) {
            return null;
        }
        q(bundle);
        try {
            bundle.isEmpty();
            return bundle;
        } catch (BadParcelableException unused) {
            Log.e("MediaSessionCompat", "Could not unparcel the data.");
            return null;
        }
    }

    public static void j(int i6, int i10, int i11) {
        String strC;
        if (i6 < 0 || i10 < i6 || i10 > i11) {
            if (i6 < 0 || i6 > i11) {
                strC = c(i6, i11, "start index");
            } else {
                strC = (i10 < 0 || i10 > i11) ? c(i10, i11, "end index") : k9.a.d0("end index (%s) must not be less than start index (%s)", Integer.valueOf(i10), Integer.valueOf(i6));
            }
            throw new IndexOutOfBoundsException(strC);
        }
    }

    public static void j0(String str) {
        com.google.gson.internal.d dVar = f25812k;
        if (dVar == null) {
            Log.w("DIAGMON_SDK", str);
            return;
        }
        try {
            dVar.a(f25811j);
            Log.w("DIAGMON_SDK" + dVar.f5715e, str);
        } catch (Exception e3) {
            Log.e("DIAGMON_SDK", e3.getMessage());
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0035  */
    public static androidx.emoji2.text.k l(Context context) {
        ProviderInfo providerInfo;
        v0.c cVar;
        boolean z2;
        ApplicationInfo applicationInfo;
        PackageManager packageManager = context.getPackageManager();
        k9.a.l(packageManager, "Package manager required to locate emoji font provider");
        Iterator<ResolveInfo> it = packageManager.queryIntentContentProviders(new Intent("androidx.content.action.LOAD_EMOJI_FONT"), 0).iterator();
        do {
            if (!it.hasNext()) {
                providerInfo = null;
                break;
            }
            providerInfo = it.next().providerInfo;
            if (providerInfo == null || (applicationInfo = providerInfo.applicationInfo) == null) {
                z2 = false;
            } else {
                z2 = true;
                if ((applicationInfo.flags & 1) != 1) {
                    z2 = false;
                }
            }
        } while (!z2);
        if (providerInfo == null) {
            cVar = null;
        } else {
            try {
                String str = providerInfo.authority;
                String str2 = providerInfo.packageName;
                Signature[] signatureArr = packageManager.getPackageInfo(str2, 64).signatures;
                ArrayList arrayList = new ArrayList();
                for (Signature signature : signatureArr) {
                    arrayList.add(signature.toByteArray());
                }
                cVar = new v0.c(str, str2, "emojicompat-emoji-font", Collections.singletonList(arrayList));
            } catch (PackageManager.NameNotFoundException e3) {
                Log.wtf("emoji2.text.DefaultEmojiConfig", e3);
                cVar = null;
            }
        }
        if (cVar == null) {
            return null;
        }
        return new androidx.emoji2.text.k(context, cVar);
    }

    public static void m(String str) {
        com.google.gson.internal.d dVar = f25812k;
        if (dVar == null) {
            Log.d("DIAGMON_SDK", str);
            return;
        }
        try {
            dVar.a(f25811j);
            Log.d("DIAGMON_SDK" + dVar.f5715e, str);
        } catch (Exception e3) {
            Log.e("DIAGMON_SDK", e3.getMessage());
        }
    }

    public static int n(float f10, int i6) {
        if (Float.compare(f10, 0.0f) == 0) {
            return 0;
        }
        float f11 = i6;
        float f12 = f10 / f11;
        float fAbs = f12 / Math.abs(f12);
        float fAbs2 = Math.abs(f12) - 1.0f;
        float fAbs3 = ((fAbs2 * fAbs2 * fAbs2) + 1.0f) * fAbs;
        if (Math.abs(fAbs3) >= 1.0f) {
            fAbs3 /= Math.abs(fAbs3);
        }
        return Math.round(fAbs3 * 0.07f * f11);
    }

    public static void o(String str) {
        com.google.gson.internal.d dVar = f25812k;
        if (dVar == null) {
            Log.e("DIAGMON_SDK", str);
            return;
        }
        try {
            dVar.a(f25811j);
            Log.e("DIAGMON_SDK" + dVar.f5715e, str);
        } catch (Exception e3) {
            Log.e("DIAGMON_SDK", e3.getMessage());
        }
    }

    public static final Object p(g1.h hVar, um.e eVar, Continuation continuation) {
        return hVar.a(new j1.g(eVar, null), continuation);
    }

    public static void q(Bundle bundle) {
        if (bundle != null) {
            bundle.setClassLoader(s.class.getClassLoader());
        }
    }

    public static void r(String str) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            throw new IllegalStateException(str.concat(" must be called from the UI thread."));
        }
    }

    public static boolean s(pi.f fVar, ComponentKey componentKey) {
        if (gi.k.d(fVar.f20383a, componentKey.getPackageName()) && gi.k.d(fVar.f20385c, componentKey.getClassName()) && gi.k.d(fVar.f20384b, String.valueOf(componentKey.getUserId()))) {
            return true;
        }
        HashMap map = pi.i.f20387a;
        return pi.i.c(fVar.f20383a) && gi.k.d(fVar.f20383a, componentKey.getPackageName()) && gi.k.d(fVar.f20384b, String.valueOf(componentKey.getUserId()));
    }

    public static Activity t(Context context) {
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) {
                return (Activity) context;
            }
            context = ((ContextWrapper) context).getBaseContext();
        }
        return null;
    }

    public static final int u(Cursor cursor, String str) {
        String strJ1;
        gi.k.m(cursor, "c");
        int columnIndex = cursor.getColumnIndex(str);
        if (columnIndex < 0) {
            columnIndex = cursor.getColumnIndex("`" + str + '`');
            if (columnIndex < 0) {
                columnIndex = -1;
            }
        }
        if (columnIndex >= 0) {
            return columnIndex;
        }
        try {
            String[] columnNames = cursor.getColumnNames();
            gi.k.l(columnNames, "c.columnNames");
            strJ1 = nm.j.j1(columnNames, null, 0, 63);
        } catch (Exception e3) {
            Log.d("RoomCursorUtil", "Cannot collect column names for debug purposes", e3);
            strJ1 = "unknown";
        }
        throw new IllegalArgumentException("column '" + str + "' does not exist. Available columns: " + strJ1);
    }

    public static int v() {
        Method methodD = k9.c.D("android.view.PointerIcon", "hidden_SEM_TYPE_STYLUS_DEFAULT", new Class[0]);
        Object objM0 = methodD != null ? k9.c.m0(null, methodD, new Object[0]) : null;
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return 1;
    }

    public static int w() {
        Method methodD = k9.c.D("android.view.PointerIcon", "hidden_SEM_TYPE_STYLUS_PEN_SELECT", new Class[0]);
        Object objM0 = methodD != null ? k9.c.m0(null, methodD, new Object[0]) : null;
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return 21;
    }

    public static int x() {
        Method methodD = k9.c.D("android.view.PointerIcon", "hidden_SEM_TYPE_STYLUS_SCROLL_DOWN", new Class[0]);
        Object objM0 = methodD != null ? k9.c.m0(null, methodD, new Object[0]) : null;
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return 15;
    }

    public static int y() {
        Method methodD = k9.c.D("android.view.PointerIcon", "hidden_SEM_TYPE_STYLUS_SCROLL_UP", new Class[0]);
        Object objM0 = methodD != null ? k9.c.m0(null, methodD, new Object[0]) : null;
        if (objM0 instanceof Integer) {
            return ((Integer) objM0).intValue();
        }
        return 11;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0025  */
    public static float z(Resources resources) {
        Object objM0;
        Method methodT = k9.c.T(Resources.class, "getCompatibilityInfo", new Class[0]);
        Field field = null;
        if (methodT != null) {
            objM0 = k9.c.m0(resources, methodT, new Object[0]);
            if (!objM0.getClass().getName().equals("android.content.res.CompatibilityInfo")) {
                objM0 = null;
            }
        } else {
            objM0 = null;
        }
        if (objM0 == null) {
            return 1.0f;
        }
        Class clsW = k9.c.w("android.content.res.CompatibilityInfo");
        if (clsW != null) {
            try {
                field = clsW.getField("applicationScale");
            } catch (NoSuchFieldException unused) {
                Log.w("SeslBaseReflector", "Reflector did not find field = ".concat("applicationScale"));
            }
        }
        if (field == null) {
            return 1.0f;
        }
        Object objU = k9.c.u(objM0, field);
        if (objU instanceof Integer) {
            return ((Integer) objU).intValue();
        }
        return 1.0f;
    }

    public abstract void T(int i6);

    public abstract void U(Typeface typeface, boolean z2);

    public abstract void Z(d0 d0Var);

    public abstract List k(String str, List list);
}
