package com.honeyspace.ui.common.util;

import android.content.Context;
import android.icu.lang.UCharacter;
import android.text.InputFilter;
import android.text.Spanned;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.FrameLayout;
import android.widget.Toast;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.R;
import dn.n;
import gi.k;
import java.lang.reflect.InvocationTargetException;
import java.util.Collection;
import java.util.Iterator;
import nm.t;
import x6.l;
import x6.o;

/* JADX INFO: loaded from: classes2.dex */
public final class EditTitleFilter implements LogTag {
    private static final int ALPHANUMERIC_SUPPLEMENT_END = 127487;
    private static final int ALPHANUMERIC_SUPPLEMENT_START = 127232;
    private static final int HIGH_SURROGATE_END = 56319;
    private static final int HIGH_SURROGATE_START = 55296;
    public static final EditTitleFilter INSTANCE = new EditTitleFilter();
    private static final String tag = "EditTitleFilter";

    private EditTitleFilter() {
    }

    public static /* synthetic */ InputFilter[] getFilter$default(EditTitleFilter editTitleFilter, Context context, View view, int i6, boolean z2, int i10, Object obj) {
        if ((i10 & 8) != 0) {
            z2 = false;
        }
        return editTitleFilter.getFilter(context, view, i6, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence getFilter$lambda$1(int i6, Context context, View view, boolean z2, CharSequence charSequence, int i10, int i11, Spanned spanned, int i12, int i13) {
        k.m(context, "$context");
        k.m(view, "$view");
        if (i10 == 0 && i11 == 0) {
            return null;
        }
        int length = i6 - (spanned.length() - (i13 - i12));
        if (length <= 0) {
            INSTANCE.showTextFilterMessage(context, view, i6, z2);
            return "";
        }
        boolean z3 = true;
        if (length == 1 && i11 - i10 == 2) {
            INSTANCE.showTextFilterMessage(context, view, i6, z2);
            return (charSequence.length() == 2 && i12 == i6 + (-1) && i13 == i6) ? charSequence.subSequence(i10, length + i10) : "";
        }
        int i14 = i11 - i10;
        if (length >= i14 || length >= i14) {
            return null;
        }
        INSTANCE.showTextFilterMessage(context, view, i6, z2);
        int i15 = length + i10;
        if (UCharacter.hasBinaryProperty(charSequence.toString().codePointAt(i15 - 1), 57)) {
            i15--;
        }
        Iterable iterableM0 = n.m0(charSequence);
        if ((iterableM0 instanceof Collection) && ((Collection) iterableM0).isEmpty()) {
            z3 = false;
        } else {
            Iterator it = iterableM0.iterator();
            while (it.hasNext()) {
                if (INSTANCE.isEnclosedAlphanumeric(charSequence.toString().codePointAt(((t) it).a()))) {
                }
            }
            z3 = false;
        }
        return z3 ? "" : INSTANCE.subSequenceSafely(charSequence, i6, i10, i15);
    }

    private final int getSIPHeight(Context context) {
        Object systemService = context.getSystemService("input_method");
        k.k(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        InputMethodManager inputMethodManager = (InputMethodManager) systemService;
        try {
            Object objInvoke = inputMethodManager.getClass().getMethod("getInputMethodWindowVisibleHeight", new Class[0]).invoke(inputMethodManager, new Object[0]);
            k.k(objInvoke, "null cannot be cast to non-null type kotlin.Int");
            return ((Integer) objInvoke).intValue();
        } catch (IllegalAccessException e3) {
            LogTagBuildersKt.errorInfo(this, "Failed to invoke : " + e3.getMessage());
            return 0;
        } catch (NoSuchMethodException e10) {
            LogTagBuildersKt.errorInfo(this, "Failed to invoke : " + e10.getMessage());
            return 0;
        } catch (InvocationTargetException e11) {
            LogTagBuildersKt.errorInfo(this, "Failed to invoke : " + e11.getMessage());
            return 0;
        }
    }

    private final boolean isEnclosedAlphanumeric(int i6) {
        return ALPHANUMERIC_SUPPLEMENT_START <= i6 && i6 < 127488;
    }

    private final boolean isHighSurrogate(int i6) {
        return HIGH_SURROGATE_START <= i6 && i6 < 56320;
    }

    private final boolean isLandscape(Context context) {
        return context.getResources().getConfiguration().orientation == 2;
    }

    private final void showTextFilterMessage(Context context, View view, int i6, boolean z2) {
        if (z2) {
            Toast.makeText(context, context.getString(R.string.max_characters_available, Integer.valueOf(i6)), 0).show();
            return;
        }
        o oVarG = o.g(null, view, context.getString(R.string.max_characters_available, Integer.valueOf(i6)));
        l lVar = oVarG.f25201c;
        ViewGroup.LayoutParams layoutParams = lVar.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        ((FrameLayout.LayoutParams) layoutParams).gravity = 17;
        EditTitleFilter editTitleFilter = INSTANCE;
        int sIPHeight = editTitleFilter.getSIPHeight(context);
        if (editTitleFilter.isLandscape(context) && sIPHeight > 0) {
            lVar.setPadding(0, 0, 0, sIPHeight / 2);
        }
        oVarG.h();
    }

    private final CharSequence subSequenceSafely(CharSequence charSequence, int i6, int i10, int i11) {
        CharSequence charSequenceSubSequence = charSequence.subSequence(i10, i11);
        return (i6 == i11 && INSTANCE.isHighSurrogate(dn.o.O0(charSequenceSubSequence))) ? charSequence.subSequence(i10, i6 - 1) : charSequenceSubSequence;
    }

    public final InputFilter[] getFilter(final Context context, final View view, final int i6, final boolean z2) {
        k.m(context, "context");
        k.m(view, "view");
        return new InputFilter[]{new InputFilter() { // from class: com.honeyspace.ui.common.util.c
            @Override // android.text.InputFilter
            public final CharSequence filter(CharSequence charSequence, int i10, int i11, Spanned spanned, int i12, int i13) {
                return EditTitleFilter.getFilter$lambda$1(i6, context, view, z2, charSequence, i10, i11, spanned, i12, i13);
            }
        }};
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }
}
