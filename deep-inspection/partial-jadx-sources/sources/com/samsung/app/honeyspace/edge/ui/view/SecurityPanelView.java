package com.samsung.app.honeyspace.edge.ui.view;

import android.content.Context;
import android.util.AttributeSet;
import android.util.Pair;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.TextView;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.app.honeyspace.edge.ui.panel.RoundedPanelView;
import com.sec.android.app.launcher.R;
import el.e;
import hk.j;
import hk.k;
import java.util.Iterator;
import xj.a;

/* JADX INFO: loaded from: classes2.dex */
public class SecurityPanelView extends RoundedPanelView {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Cocktail f8099i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final e f8100j;

    public SecurityPanelView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        e eVar = new e(this, 0);
        this.f8100j = eVar;
        removeAllViews();
        LayoutInflater.from(getContext()).inflate(R.layout.panel_mode_layout, this);
        setOnClickListener(eVar);
        setCocktail(this.f8099i);
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:39:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:51:0x010b  */
    /* JADX WARN: Code duplicated, block: B:53:0x010e  */
    /* JADX WARN: Code duplicated, block: B:55:0x0120  */
    /* JADX WARN: Code duplicated, block: B:57:0x0132  */
    /* JADX WARN: Code duplicated, block: B:61:0x013f  */
    /* JADX WARN: Code duplicated, block: B:64:0x0143  */
    /* JADX WARN: Code duplicated, block: B:67:0x014a  */
    /* JADX WARN: Code duplicated, block: B:69:0x015e  */
    /* JADX WARN: Code duplicated, block: B:72:0x0169  */
    /* JADX WARN: Code duplicated, block: B:80:0x016a A[SYNTHETIC] */
    public void setCocktail(Cocktail cocktail) {
        String str;
        String str2;
        String str3;
        boolean z2;
        char cCharAt;
        Boolean boolValueOf;
        Pair pair;
        Boolean boolValueOf2;
        boolean zBooleanValue;
        if (cocktail != null) {
            this.f8099i = cocktail;
            View viewFindViewById = findViewById(R.id.panel_mode_root_view);
            int iC = (int) (j.c(getContext()) * 0.036f);
            boolean z3 = false;
            viewFindViewById.setPadding(iC, 0, iC, 0);
            TextView textView = (TextView) findViewById(R.id.panel_mode_text);
            if (!a.f25724j || a.f25729o) {
                textView.setText(getContext().getString(R.string.security_panel_desc, hi.a.v(getContext(), cocktail)));
                return;
            }
            i.a aVar = new i.a();
            String string = getContext().getString(R.string.security_panel_desc_for_tablet, hi.a.v(getContext(), cocktail));
            if (string.isEmpty()) {
                string = "";
            } else if (Boolean.valueOf(i.a.f13984c.matcher(string).matches()).booleanValue()) {
                StringBuilder sb2 = new StringBuilder(string.length());
                int length = 0;
                char c3 = 0;
                while (length < string.length()) {
                    String strSubstring = string.substring(length);
                    k kVar = aVar.f13985a;
                    Iterator it = kVar.keySet().iterator();
                    do {
                        if (!it.hasNext()) {
                            str = null;
                            break;
                        }
                        str = (String) it.next();
                    } while (!strSubstring.startsWith(str));
                    if (str == null || str.isEmpty()) {
                        str2 = "";
                        str3 = str2;
                        str = str3;
                    } else {
                        str2 = (String) ((Pair) kVar.get(str)).first;
                        str3 = (String) ((Pair) kVar.get(str)).second;
                        if (str.equals("(으)로")) {
                            z2 = true;
                        }
                        cCharAt = string.charAt(length);
                        if (str2.isEmpty() || !str3.isEmpty()) {
                            Boolean boolValueOf3 = Boolean.valueOf(z2);
                            if (44032 <= c3 || c3 > 55203) {
                                boolValueOf = null;
                            } else {
                                int i6 = (c3 - 44032) % 28;
                                if (boolValueOf3.booleanValue() && (i6 == 0 || i6 == 8)) {
                                    i6 = 0;
                                }
                                boolValueOf = Boolean.valueOf(i6 > 0);
                            }
                            if (boolValueOf == null) {
                                Boolean boolValueOf4 = Boolean.valueOf(z2);
                                pair = (Pair) aVar.f13986b.get(Character.valueOf(c3));
                                if (pair != null) {
                                    zBooleanValue = ((Boolean) pair.first).booleanValue();
                                    if (((Boolean) pair.second).booleanValue() && boolValueOf4.booleanValue()) {
                                        zBooleanValue = !zBooleanValue;
                                    }
                                    boolValueOf2 = Boolean.valueOf(zBooleanValue);
                                } else {
                                    boolValueOf2 = null;
                                }
                                boolValueOf = boolValueOf2;
                            }
                            if (boolValueOf != null) {
                                if (!boolValueOf.booleanValue()) {
                                    str2 = str3;
                                }
                                sb2.append(str2);
                                length += str.length() - 1;
                                cCharAt = str2.charAt(str2.length() - 1);
                            } else {
                                sb2.append(cCharAt);
                            }
                        } else {
                            sb2.append(cCharAt);
                        }
                        if ("()[]<>{};:|`'\"\\.=!?&。 ♡♥…«»‘’‚‛“”„‟‹›❛❜❝❞〝〞〟＂＇".indexOf(cCharAt) < 0) {
                            c3 = cCharAt;
                        }
                        length++;
                        z3 = false;
                    }
                    z2 = z3;
                    cCharAt = string.charAt(length);
                    if (str2.isEmpty()) {
                        Boolean boolValueOf5 = Boolean.valueOf(z2);
                        if (44032 <= c3) {
                            boolValueOf = null;
                        } else {
                            boolValueOf = null;
                        }
                        if (boolValueOf == null) {
                            Boolean boolValueOf6 = Boolean.valueOf(z2);
                            pair = (Pair) aVar.f13986b.get(Character.valueOf(c3));
                            if (pair != null) {
                                zBooleanValue = ((Boolean) pair.first).booleanValue();
                                if (((Boolean) pair.second).booleanValue()) {
                                    zBooleanValue = !zBooleanValue;
                                }
                                boolValueOf2 = Boolean.valueOf(zBooleanValue);
                            } else {
                                boolValueOf2 = null;
                            }
                            boolValueOf = boolValueOf2;
                        }
                        if (boolValueOf != null) {
                            if (!boolValueOf.booleanValue()) {
                                str2 = str3;
                            }
                            sb2.append(str2);
                            length += str.length() - 1;
                            cCharAt = str2.charAt(str2.length() - 1);
                        } else {
                            sb2.append(cCharAt);
                        }
                    } else {
                        Boolean boolValueOf7 = Boolean.valueOf(z2);
                        if (44032 <= c3) {
                            boolValueOf = null;
                        } else {
                            boolValueOf = null;
                        }
                        if (boolValueOf == null) {
                            Boolean boolValueOf8 = Boolean.valueOf(z2);
                            pair = (Pair) aVar.f13986b.get(Character.valueOf(c3));
                            if (pair != null) {
                                zBooleanValue = ((Boolean) pair.first).booleanValue();
                                if (((Boolean) pair.second).booleanValue()) {
                                    zBooleanValue = !zBooleanValue;
                                }
                                boolValueOf2 = Boolean.valueOf(zBooleanValue);
                            } else {
                                boolValueOf2 = null;
                            }
                            boolValueOf = boolValueOf2;
                        }
                        if (boolValueOf != null) {
                            if (!boolValueOf.booleanValue()) {
                                str2 = str3;
                            }
                            sb2.append(str2);
                            length += str.length() - 1;
                            cCharAt = str2.charAt(str2.length() - 1);
                        } else {
                            sb2.append(cCharAt);
                        }
                    }
                    if ("()[]<>{};:|`'\"\\.=!?&。 ♡♥…«»‘’‚‛“”„‟‹›❛❜❝❞〝〞〟＂＇".indexOf(cCharAt) < 0) {
                        c3 = cCharAt;
                    }
                    length++;
                    z3 = false;
                }
                string = sb2.toString();
            }
            textView.setText(string);
        }
    }
}
